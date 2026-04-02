<script setup>
import { reactive, ref } from "vue";
import request from "@/utils/request";
import dayjs from "dayjs";
import config from "../../config";
import { Bell, Calendar, Document } from "@element-plus/icons-vue";

const state = reactive({
  notice: [],
});

const load = () => {
  request.get("/notice").then((res) => {
    state.notice = res.data;
  });
};

const dateFilter = (val, format = "YYYY-MM-DD HH:mm:ss") => {
  if (!isNaN(val)) {
    val = parseInt(val);
  }
  return dayjs(val).format(format);
};

const formatTime = (time) => {
  return dayjs(time).format("MM-DD HH:mm");
};

load();
</script>

<template>
  <div class="home-container">
    <!-- 欢迎横幅 -->
    <div class="welcome-banner">
      <div class="banner-content">
        <h1>欢迎使用 {{ config.projectName }}</h1>
        <p>管理您的在线学习资源，创造更好的学习体验</p>
        <div class="banner-time">
          {{ dayjs().format("YYYY年MM月DD日 dddd") }}
        </div>
      </div>
      <div class="banner-decoration">
        <div class="decoration-circle"></div>
        <div class="decoration-circle small"></div>
        <div class="decoration-circle tiny"></div>
      </div>
    </div>

    <!-- 就在轮播图上面 / 下面 都可以 -->
    <div style="text-align:center; margin: 10px 0;">
      <router-link to="/front/plan">
        <el-button type="primary" plain>学习计划</el-button>
      </router-link>
    </div>

    <!-- 最新公告 -->
    <div class="notice-section">
      <el-card class="notice-card" shadow="hover">
        <template #header>
          <div class="card-header">
            <div class="header-left">
              <el-icon class="header-icon"><Bell /></el-icon>
              <span class="header-title">最新公告</span>
            </div>
            <div class="header-right">
              <el-tag size="small" type="info"
                >{{ state.notice.length }} 条</el-tag
              >
            </div>
          </div>
        </template>

        <div class="notice-content">
          <el-empty v-if="!state.notice.length" description="暂无公告">
            <el-button type="primary">发布公告</el-button>
          </el-empty>

          <div v-else class="notice-list">
            <el-collapse accordion>
              <el-collapse-item
                v-for="(item, index) in state.notice.slice(0, 5)"
                :key="item.id"
                :name="'' + index"
                class="notice-item"
              >
                <template #title>
                  <div class="notice-title-wrapper">
                    <div class="notice-main-info">
                      <el-icon class="notice-icon"><Document /></el-icon>
                      <span class="notice-title">{{ item.name }}</span>
                      <el-tag
                        v-if="index === 0"
                        size="small"
                        type="danger"
                        effect="plain"
                        >最新</el-tag
                      >
                    </div>
                    <div class="notice-time">
                      <el-icon><Calendar /></el-icon>
                      {{ formatTime(item.createTime) }}
                    </div>
                  </div>
                </template>
                <div class="notice-body">
                  <div v-html="item.content" class="notice-html-content"></div>
                </div>
              </el-collapse-item>
            </el-collapse>

            <div v-if="state.notice.length > 5" class="more-notices">
              <el-button type="primary" link
                >查看更多公告 ({{ state.notice.length - 5 }}+)</el-button
              >
            </div>
          </div>
        </div>
      </el-card>
    </div>
  </div>
</template>

<style scoped>
.home-container {
  padding: 20px;
  min-height: calc(100vh - 60px);
}

/* 欢迎横幅 */
.welcome-banner {
  background: linear-gradient(135deg, #1e3a8a 0%, #3b82f6 100%);
  color: white;
  border-radius: 12px;
  padding: 30px;
  margin-bottom: 20px;
  position: relative;
  overflow: hidden;
  box-shadow: 0 4px 12px rgba(30, 58, 138, 0.15);
}

.banner-content h1 {
  font-size: 28px;
  font-weight: 600;
  margin: 0 0 8px 0;
}

.banner-content p {
  font-size: 16px;
  opacity: 0.9;
  margin: 0 0 12px 0;
}

.banner-time {
  font-size: 14px;
  opacity: 0.8;
}

.banner-decoration {
  position: absolute;
  right: 20px;
  top: 20px;
  bottom: 20px;
  display: flex;
  align-items: center;
  gap: 15px;
}

.decoration-circle {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(10px);
}

.decoration-circle.small {
  width: 60px;
  height: 60px;
}

.decoration-circle.tiny {
  width: 40px;
  height: 40px;
}

/* 公告卡片 */
.notice-section {
  margin-bottom: 20px;
}

.notice-card {
  border-radius: 12px;
  border: none;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
}

.card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.header-left {
  display: flex;
  align-items: center;
  gap: 8px;
}

.header-icon {
  color: #1e3a8a;
  font-size: 18px;
}

.header-title {
  font-size: 18px;
  font-weight: 600;
  color: #1f2937;
}

.notice-content {
  max-height: 600px;
  overflow-y: auto;
}

.notice-list {
  margin-top: 10px;
}

.notice-item {
  margin-bottom: 8px;
}

.notice-title-wrapper {
  display: flex;
  justify-content: space-between;
  align-items: center;
  width: 100%;
  padding-right: 20px;
}

.notice-main-info {
  display: flex;
  align-items: center;
  gap: 8px;
  flex: 1;
}

.notice-icon {
  color: #6b7280;
  font-size: 16px;
}

.notice-title {
  font-size: 15px;
  color: #374151;
  font-weight: 500;
}

.notice-time {
  display: flex;
  align-items: center;
  gap: 4px;
  font-size: 13px;
  color: #9ca3af;
  flex-shrink: 0;
}

.notice-body {
  padding: 15px 0;
  border-top: 1px solid #f3f4f6;
  margin-top: 10px;
}

.notice-html-content {
  color: #4b5563;
  line-height: 1.6;
}

.notice-html-content :deep(p) {
  margin: 0 0 10px 0;
}

.notice-html-content :deep(img) {
  max-width: 100%;
  height: auto;
  border-radius: 4px;
}

.more-notices {
  text-align: center;
  margin-top: 15px;
  padding-top: 15px;
  border-top: 1px solid #f3f4f6;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .home-container {
    padding: 15px;
  }

  .welcome-banner {
    padding: 20px;
  }

  .banner-content h1 {
    font-size: 24px;
  }

  .banner-decoration {
    display: none;
  }

  .notice-title-wrapper {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }

  .notice-time {
    align-self: flex-end;
  }
}
</style>
