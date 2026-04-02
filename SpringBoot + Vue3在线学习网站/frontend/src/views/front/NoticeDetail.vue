<script setup>
import router from "@/router";
import request from "@/utils/request";
import { onMounted, reactive, ref } from "vue";
import { ElMessage } from "element-plus";
import { useUserStore } from "@/stores/user";
import "@wangeditor/editor/dist/css/style.css"; // 引入 css
import { Editor, Toolbar } from "@wangeditor/editor-for-vue";

const userStore = useUserStore();
const user = userStore.getUser;

const id = router.currentRoute.value.query.id; // 参数id
const state = reactive({
  data: {},
});

const load = () => {
  request.get("/front/notice/" + id).then((res) => {
    state.data = res.data;
  });
};
onMounted(() => {
  load();
});
</script>

<template>
  <div class="page-container">
    <div class="content-container">
      <!-- 面包屑导航 -->
      <div class="breadcrumb">
        <span
          >当前位置：<router-link to="/front/home" class="breadcrumb-link"
            >首页</router-link
          >
          > {{ state.data.name }}</span
        >
      </div>

      <!-- 公告标题 -->
      <div class="notice-header">
        <h1 class="notice-title">{{ state.data.name }}</h1>
      </div>

      <!-- 公告信息 -->
      <div class="notice-meta">
        <span class="notice-time">创建时间：{{ state.data.createTime }}</span>
      </div>

      <!-- 公告内容 -->
      <div
        class="notice-content editor-content-view"
        v-html="state.data.content"
      ></div>
    </div>
  </div>
</template>

<style scoped>
.page-container {
  width: 100%;
  background-color: #f8fafc;
}

.content-container {
  width: 85%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 20px;
  background-color: #ffffff;
  border-radius: 8px;
  box-shadow: 0 2px 12px rgba(0, 0, 0, 0.08);
  margin-bottom: 50px;
}

.breadcrumb {
  padding-bottom: 15px;
  margin-bottom: 20px;
  text-align: left;
  font-size: 14px;
  color: #64748b;
}

.breadcrumb-link {
  color: #1e3a8a;
  text-decoration: none;
  transition: color 0.3s;
}

.breadcrumb-link:hover {
  color: #3b82f6;
}

.notice-header {
  padding-bottom: 15px;
  border-bottom: 3px solid #1e3a8a;
  margin-bottom: 20px;
  text-align: center;
}

.notice-title {
  font-weight: bold;
  font-size: 28px;
  color: #1e3a8a;
  margin: 0;
}

.notice-meta {
  padding: 15px 0;
  border-bottom: 1px solid #e2e8f0;
  margin-bottom: 20px;
  text-align: center;
  color: #64748b;
  font-size: 14px;
}

.notice-time {
  display: inline-block;
  padding: 0 10px;
}

.notice-content {
  min-height: 300px;
  line-height: 1.8;
  color: #334155;
}

.notice-content img {
  max-width: 100%;
  height: auto;
  margin: 15px 0;
  border-radius: 4px;
}

.notice-content h1,
.notice-content h2,
.notice-content h3,
.notice-content h4,
.notice-content h5,
.notice-content h6 {
  color: #1e3a8a;
  margin-top: 24px;
  margin-bottom: 16px;
}

.notice-content p {
  margin-bottom: 16px;
}

.notice-content a {
  color: #3b82f6;
  text-decoration: none;
}

.notice-content a:hover {
  text-decoration: underline;
}

@media (max-width: 768px) {
  .content-container {
    width: 95%;
    padding: 15px;
  }

  .notice-title {
    font-size: 22px;
  }
}
</style>
