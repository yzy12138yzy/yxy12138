<script setup>
import { RouterView } from "vue-router";
import router from "@/router";
import { useUserStore } from "@/stores/user";
import request from "@/utils/request";
import { ElMessage } from "element-plus";
import { nextTick, ref, computed } from "vue";
import config from "../../config";
import { Search } from "@element-plus/icons-vue";

const userStore = useUserStore();
let user = userStore.getUser;
const activePath = router.currentRoute.value.path;
const name = ref("");
name.value = router.currentRoute.value.query.name || "";
const childRef = ref();

// 计算当前路由是否激活
const isActive = (path) => {
  return activePath === path;
};

const logout = () => {
  request.get("/logout/" + user.uid).then((res) => {
    if (res.code === "200") {
      userStore.logout();
      window.location.href = "/front";
    } else {
      ElMessage.error(res.msg);
    }
  });
};

const getAvatarHandler = (avatar) => {
  user.avatar = avatar;
};

const search = () => {
  router.push("/front/vedio?name=" + name.value);
};
</script>

<template>
  <div class="layout-container">
    <!-- 顶部导航 -->
    <header class="header">
      <div class="header-content">
        <div class="logo">
          <router-link to="/front/home">{{ config.projectName }}</router-link>
        </div>

        <div class="search-container">
          <el-input
              class="search-input"
              placeholder="搜索你想看的视频"
              v-model="name"
              clearable
              size="large"
          >
            <template #suffix>
              <el-icon class="search-icon" @click="search"><Search /></el-icon>
            </template>
          </el-input>
          <el-button class="search-btn" @click="search" size="large"
          >搜索</el-button
          >
        </div>

        <div class="user-actions" v-if="user.id">
          <el-avatar :size="36" :src="user.avatar" class="user-avatar" />
          <span class="welcome-text">你好，{{ user.name }}</span>
          <div class="user-links">
            <a
                href="javascript:void(0)"
                @click="router.push('/person')"
                class="action-link"
            >修改信息</a
            >
            <a
                href="javascript:void(0)"
                @click="router.push('/password')"
                class="action-link"
            >更改密码</a
            >
            <a href="javascript:void(0)" @click="logout" class="action-link"
            >退出登录</a
            >
          </div>
        </div>
        <div class="auth-actions" v-else>
          <a
              href="javascript:void(0)"
              @click="router.push('/login')"
              class="auth-link"
          >登录</a
          >
          <a
              href="javascript:void(0)"
              @click="router.push('/register-member')"
              class="auth-link"
          >用户注册</a
          >
        </div>
      </div>
    </header>

    <!-- 主导航 -->
    <nav class="main-nav">
      <div class="nav-content">
        <ul class="nav-menu">
          <li :class="['nav-item', isActive('/front/home') ? 'active' : '']">
            <router-link to="/front/home">首页</router-link>
          </li>
          <li :class="['nav-item', isActive('/front/notice') ? 'active' : '']">
            <router-link to="/front/notice">平台公告</router-link>
          </li>
          <li :class="['nav-item', isActive('/front/vedio') ? 'active' : '']">
            <router-link to="/front/vedio">视频列表</router-link>
          </li>
          <li
              :class="['nav-item', isActive('/front/feedback') ? 'active' : '']"
          >
            <router-link to="/front/feedback">用户反馈</router-link>
          </li>

          <!-- 学习计划 -->
          <li
              :class="['nav-item', isActive('/front/plan') ? 'active' : '']"
          >
            <router-link to="/front/plan">学习计划</router-link>
          </li>

          <!-- ✅ 学习数据分析（我已帮你加上） -->
          <li
              :class="['nav-item', isActive('/front/analysis') ? 'active' : '']"
              v-if="user.role == 'member'"
          >
            <router-link to="/front/analysis">学习数据分析</router-link>
          </li>

          <!-- 个人中心下拉 -->
          <li
              class="nav-item dropdown"
              v-if="user.id != null && user.role == 'member'"
          >
            <a href="javascript:void(0)" class="dropdown-toggle">个人中心</a>
            <ul class="dropdown-menu">
              <li><a @click="router.push('/vedio')">上传视频</a></li>
              <li>
                <a @click="router.push('/front/collect')">我的视频收藏</a>
              </li>
              <li><a @click="router.push('/front/follow')">我的关注用户</a></li>
              <li><a @click="router.push('/feedback')">添加用户反馈</a></li>
            </ul>
          </li>

          <!-- 管理员入口 -->
          <li
              :class="['nav-item', isActive('/home') ? 'active' : '']"
              v-if="user.id != null && user.role == 'ADMIN'"
          >
            <router-link to="/home">进入后台管理</router-link>
          </li>
        </ul>
      </div>
    </nav>

    <!-- 主内容区 -->
    <main class="main-content">
      <router-view v-slot="{ Component }">
        <component
            @getAvatar="getAvatarHandler"
            ref="childRef"
            :is="Component"
        />
      </router-view>
    </main>

    <!-- 页脚 -->
    <footer class="footer">
      <div class="footer-content">
        <div class="copyright">
          <span
          >{{ config.projectName }} &copy;
            {{ new Date().getFullYear() }}</span
          >
        </div>
      </div>
    </footer>
  </div>
</template>

<style scoped>
/* 全局样式 */
.layout-container {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
  background-color: #f8fafc;
}

/* 顶部导航样式 */
.header {
  background-color: #ffffff;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  padding: 0;
  position: sticky;
  top: 0;
  z-index: 100;
  width: 100%;
}

.header-content {
  max-width: 1200px;
  margin: 0 auto;
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 15px 20px;
  width: 100%;
}

.logo {
  font-size: 24px;
  font-weight: bold;
  flex-shrink: 0;
  min-width: 180px;
}

.logo a {
  color: #1e3a8a;
  text-decoration: none;
  transition: color 0.3s;
}

.logo a:hover {
  color: #3b82f6;
}

.search-container {
  display: flex;
  align-items: center;
  max-width: 400px;
  width: 100%;
  margin: 0 20px;
  flex-grow: 1;
}

.search-input {
  width: 100%;
}

:deep(.el-input__wrapper) {
  border-radius: 4px 0 0 4px !important;
  box-shadow: 0 0 0 1px #e2e8f0 inset !important;
}

.search-icon {
  cursor: pointer;
  color: #64748b;
}

.search-btn {
  background-color: #1e3a8a;
  color: white;
  border: none;
  border-radius: 0 4px 4px 0;
  margin-left: -1px !important;
  transition: background-color 0.3s;
}

.search-btn:hover {
  background-color: #3b82f6;
}

.user-actions {
  display: flex;
  align-items: center;
  flex-shrink: 0;
  min-width: 250px;
  justify-content: flex-end;
}

.user-avatar {
  margin-right: 10px;
  border: 2px solid #3b82f6;
}

.welcome-text {
  color: #1e3a8a;
  font-weight: 500;
  margin-right: 15px;
  white-space: nowrap;
}

.user-links {
  display: flex;
  gap: 15px;
}

.action-link,
.auth-link {
  color: #1e3a8a;
  text-decoration: none;
  font-size: 14px;
  font-weight: 500;
  transition: color 0.3s;
  position: relative;
  white-space: nowrap;
}

.action-link:hover,
.auth-link:hover {
  color: #3b82f6;
}

.action-link::after,
.auth-link::after {
  content: "";
  position: absolute;
  width: 0;
  height: 2px;
  bottom: -4px;
  left: 0;
  background-color: #3b82f6;
  transition: width 0.3s;
}

.action-link:hover::after,
.auth-link:hover::after {
  width: 100%;
}

.auth-actions {
  display: flex;
  gap: 20px;
  flex-shrink: 0;
  min-width: 150px;
  justify-content: flex-end;
}

/* 主导航样式 */
.main-nav {
  background-color: #1e3a8a;
  padding: 0;
  width: 100%;
}

.nav-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
  width: 100%;
}

.nav-menu {
  display: flex;
  list-style: none;
  margin: 0;
  padding: 0;
  flex-wrap: wrap;
}

.nav-item {
  position: relative;
}

.nav-item a {
  display: block;
  color: white;
  text-decoration: none;
  padding: 15px 20px;
  transition: background-color 0.3s;
}

.nav-item:hover > a {
  background-color: rgba(255, 255, 255, 0.1);
}

.nav-item.active > a {
  background-color: rgba(255, 255, 255, 0.2);
  font-weight: 500;
  position: relative;
}

.nav-item.active > a::after {
  content: "";
  position: absolute;
  bottom: 0;
  left: 0;
  width: 100%;
  height: 3px;
  background-color: #3b82f6;
}

/* 下拉菜单样式 */
.dropdown {
  position: relative;
}

.dropdown-toggle {
  display: flex;
  align-items: center;
}

.dropdown-toggle::after {
  content: "▼";
  font-size: 10px;
  margin-left: 5px;
}

.dropdown-menu {
  position: absolute;
  top: 100%;
  left: 0;
  background-color: white;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
  border-radius: 4px;
  min-width: 180px;
  display: none;
  list-style: none;
  padding: 5px 0;
  margin: 0;
  z-index: 10;
}

.dropdown:hover .dropdown-menu {
  display: block;
}

.dropdown-menu li a {
  color: #1e3a8a;
  padding: 10px 15px;
  display: block;
  transition: background-color 0.3s;
  cursor: pointer;
}

.dropdown-menu li a:hover {
  background-color: #f1f5f9;
}

/* 主内容区样式 */
.main-content {
  flex: 1;
  padding: 20px 0;
  min-height: 600px;
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
}

/* 页脚样式 */
.footer {
  background-color: #1e3a8a;
  color: white;
  padding: 20px 0;
  margin-top: auto;
  width: 100%;
}

.footer-content {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
  text-align: center;
  width: 100%;
}

.copyright {
  font-size: 14px;
  opacity: 0.9;
}

/* 响应式设计 */
@media (max-width: 1200px) {
  .header-content,
  .nav-content,
  .main-content,
  .footer-content {
    max-width: 100%;
    padding: 15px 20px;
  }
}

@media (max-width: 992px) {
  .header-content {
    flex-direction: column;
    gap: 15px;
    align-items: stretch;
  }

  .logo {
    text-align: center;
    min-width: auto;
  }

  .search-container {
    max-width: 100%;
    margin: 10px 0;
  }

  .user-actions,
  .auth-actions {
    margin-top: 10px;
    justify-content: center;
    min-width: auto;
    width: 100%;
  }
}

@media (max-width: 768px) {
  .nav-menu {
    flex-direction: column;
  }

  .dropdown-menu {
    position: static;
    box-shadow: none;
    background-color: rgba(255, 255, 255, 0.1);
  }

  .dropdown-menu li a {
    color: white;
    padding-left: 40px;
  }

  .user-actions {
    flex-direction: column;
    align-items: center;
    gap: 10px;
  }

  .user-links {
    flex-direction: column;
    gap: 10px;
    align-items: center;
  }
}

@media (max-width: 576px) {
  .welcome-text {
    display: none;
  }
}
</style>