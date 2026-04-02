<script setup>
import { RouterView } from "vue-router";
import router from "@/router";
import { useUserStore } from "@/stores/user";
import request from "@/utils/request";
import { ElMessage } from "element-plus";
import config from "../../config";
import { ref } from "vue";

const userStore = useUserStore();
let user = userStore.getUser;
const activePath = router.currentRoute.value.path.replace("/", "");
const isCollapse = ref(false);

const logout = () => {
  request.get("/logout/" + user.uid).then((res) => {
    if (res.code === "200") {
      userStore.logout();
      ElMessage.success("退出登录成功");
    } else {
      ElMessage.error(res.msg);
    }
  });
};
const menus = userStore.getMenus;

const getAvatarHandler = (avatar) => {
  user.avatar = avatar;
};

const toggleSidebar = () => {
  isCollapse.value = !isCollapse.value;
};

const goToFront = () => {
  // 使用replace而不是push，避免导航堆栈问题
  router.replace("/front/home");
};
</script>

<template>
  <div class="layout-container">
    <!-- 顶部导航栏 -->
    <header class="header">
      <div class="header-left">
        <div class="logo">{{ config.projectName }}</div>
        <el-icon size="30" class="toggle-icon" @click="toggleSidebar">
          <component :is="isCollapse ? 'Expand' : 'Fold'" />
        </el-icon>
      </div>

      <div class="header-right">
        <div class="welcome-text">欢迎回来，{{ user.name }}</div>
        <div class="nav-links">
          <a href="javascript:void(0)" @click="goToFront" class="nav-link">
            <el-icon><House /></el-icon>
            <span>进入前台</span>
          </a>
          <a
            href="javascript:void(0)"
            @click="router.push('/person')"
            class="nav-link"
          >
            <el-icon><User /></el-icon>
            <span>个人信息</span>
          </a>
          <a
            href="javascript:void(0)"
            @click="router.push('/password')"
            class="nav-link"
          >
            <el-icon><Lock /></el-icon>
            <span>修改密码</span>
          </a>
          <a href="javascript:void(0)" @click="logout" class="nav-link">
            <el-icon><SwitchButton /></el-icon>
            <span>注销</span>
          </a>
        </div>
      </div>
    </header>

    <div class="main-container">
      <!-- 侧边栏 -->
      <aside class="sidebar" :class="{ 'is-collapsed': isCollapse }">
        <el-menu
          :default-active="activePath"
          :default-openeds="menus.map((v) => v.id + '')"
          :collapse="isCollapse"
          class="sidebar-menu"
          router
          :collapse-transition="false"
        >
          <div v-for="item in menus" :key="item.id">
            <div v-if="item.type === 2">
              <el-menu-item :index="item.path" v-if="!item.hide">
                <el-icon v-if="item.icon">
                  <component :is="item.icon"></component>
                </el-icon>
                <template #title>
                  <span>{{ item.name }}</span>
                </template>
              </el-menu-item>
            </div>
            <div v-else>
              <el-sub-menu :index="item.id + ''" v-if="!item.hide">
                <template #title>
                  <el-icon v-if="item.icon">
                    <component :is="item.icon"></component>
                  </el-icon>
                  <span>{{ item.name }}</span>
                </template>
                <div v-for="subItem in item.children" :key="subItem.id">
                  <el-menu-item :index="subItem.path" v-if="!subItem.hide">
                    <el-icon v-if="subItem.icon">
                      <component :is="subItem.icon"></component>
                    </el-icon>
                    <template #title>
                      <span>{{ subItem.name }}</span>
                    </template>
                  </el-menu-item>
                </div>
              </el-sub-menu>
            </div>
          </div>
        </el-menu>
      </aside>

      <!-- 主内容区域 -->
      <main class="content">
        <router-view v-slot="{ Component }">
          <component
            @getAvatar="getAvatarHandler"
            ref="childRef"
            :is="Component"
          />
        </router-view>
      </main>
    </div>
  </div>
</template>

<style>
body {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}

.layout-container {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
  background-color: #f8fafc;
  width: 100%;
}

/* 顶部导航栏样式 */
.header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  height: 60px;
  padding: 0 20px;
  background-color: #1e3a8a;
  color: #ffffff;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  position: relative;
  z-index: 10;
  width: 100%;
}

.header-left {
  display: flex;
  align-items: center;
}

.logo {
  font-size: 20px;
  font-weight: bold;
  margin-right: 20px;
  letter-spacing: 1px;
}

.toggle-icon {
  font-size: 20px;
  cursor: pointer;
  padding: 5px;
  border-radius: 4px;
  transition: background-color 0.3s;
}

.toggle-icon:hover {
  background-color: rgba(255, 255, 255, 0.1);
}

.header-right {
  display: flex;
  align-items: center;
}

.welcome-text {
  margin-right: 20px;
  font-size: 14px;
}

.nav-links {
  display: flex;
  gap: 15px;
}

.nav-link {
  display: flex;
  align-items: center;
  gap: 5px;
  color: #ffffff;
  text-decoration: none;
  font-size: 14px;
  padding: 5px 8px;
  border-radius: 4px;
  transition: all 0.3s;
}

.nav-link:hover {
  background-color: rgba(255, 255, 255, 0.1);
  color: #3b82f6;
}

/* 主容器样式 */
.main-container {
  display: flex;
  flex: 1;
  width: 100%;
}

/* 侧边栏样式 */
.sidebar {
  width: 230px;
  background-color: #ffffff;
  border-right: 1px solid #e2e8f0;
  transition: width 0.3s;
  box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
  z-index: 5;
  height: calc(100vh - 60px);
}

.sidebar.is-collapsed {
  width: 64px;
}

.sidebar-menu {
  height: 100%;
  border-right: none;
}

/* 修复菜单收缩时文字显示问题 */
.is-collapsed .el-menu--collapse .el-sub-menu__title span {
  display: none;
}

.is-collapsed .el-menu--collapse .el-sub-menu__title .el-sub-menu__icon-arrow {
  display: none;
}

/* 内容区域样式 */
.content {
  flex: 1;
  padding: 20px;
  overflow-y: auto;
  max-width: calc(100% - 230px);
}

.is-collapsed + .content {
  max-width: calc(100% - 64px);
}

/* 菜单样式覆盖 */
.el-menu {
  border-right: none !important;
}

.el-menu-item {
  color: #334155 !important;
}

.el-menu-item.is-active {
  background-color: #eef2ff !important;
  color: #1e3a8a !important;
  font-weight: bold;
}

.el-menu-item:hover {
  background-color: #f1f5f9 !important;
  color: #3b82f6 !important;
}

.el-sub-menu__title {
  color: #334155 !important;
}

.el-sub-menu__title:hover {
  background-color: #f1f5f9 !important;
  color: #3b82f6 !important;
}

.el-sub-menu.is-active .el-sub-menu__title {
  color: #1e3a8a !important;
}

/* 响应式设计 */
@media (max-width: 992px) {
  .sidebar {
    width: 200px;
  }

  .content {
    max-width: calc(100% - 200px);
  }
}

@media (max-width: 768px) {
  .header {
    flex-direction: column;
    height: auto;
    padding: 10px;
  }

  .header-left {
    width: 100%;
    justify-content: space-between;
    margin-bottom: 10px;
  }

  .header-right {
    width: 100%;
    flex-direction: column;
    align-items: flex-start;
  }

  .welcome-text {
    margin-bottom: 10px;
    margin-right: 0;
  }

  .nav-links {
    width: 100%;
    justify-content: space-between;
  }

  .sidebar {
    position: fixed;
    height: calc(100vh - 60px);
    transform: translateX(-100%);
    transition: transform 0.3s;
  }

  .sidebar.is-open {
    transform: translateX(0);
  }

  .is-collapsed {
    transform: translateX(-100%);
  }

  .is-collapsed.is-open {
    transform: translateX(0);
    width: 200px;
  }

  .content {
    max-width: 100%;
    padding: 15px;
  }

  .is-collapsed + .content {
    max-width: 100%;
  }
}

@media (max-width: 576px) {
  .nav-links {
    flex-wrap: wrap;
    gap: 10px;
  }

  .nav-link span {
    display: none;
  }

  .welcome-text {
    display: none;
  }
}
</style>
