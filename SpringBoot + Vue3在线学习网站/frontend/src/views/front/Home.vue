<script setup>
import { onMounted, reactive, ref } from "vue";
import request from "@/utils/request";
import router from "@/router";
import { VideoPlay } from "@element-plus/icons-vue";
import BannerCarousel from "@/components/BannerCarousel.vue";

const state = reactive({
  noticeList: [],
  rotationList: [],
  recommend: [],
  vedioData: []
});

state.userOptions = [];
request.get("/user").then((res) => (state.userOptions = res.data));

const load = () => {
  request.get("/notice/findTop10").then((res) => {
    state.noticeList = res.data;
  });
};
load();

const getVideoPage = () => {
  request
      .get("/front/vedio/page", {
        params: {
          pageNum: 1,
          pageSize: 8,
        },
      })
      .then((res) => {
        state.vedioData = res.data.records;
      });
};
const truncatedContent = (content) => {
  const maxLength = 100;
  if (content.length > maxLength) {
    return content.substring(0, maxLength) + "...";
  }
  return content;
};

const getRecommendVedio = () => {
  request.get("/front/recommend/vedio").then((res) => {
    state.recommend = res.data;
  });
};

onMounted(async () => {
  await getVideoPage();
  await getRecommendVedio();
});
</script>

<template>
  <div class="home-container">
    <!-- 轮播图（无冗余按钮） -->
    <BannerCarousel :isIndex="true" />

    <!-- 猜你喜欢的视频推荐 -->
    <div class="content-section">
      <div class="section-header">
        <span class="section-title">猜你喜欢的视频推荐</span>
      </div>
      <div class="recommend-grid">
        <el-row :gutter="20">
          <el-col
              :xs="24"
              :sm="12"
              :md="8"
              :lg="6"
              v-for="item in state.recommend"
              :key="item.id"
              class="recommend-item"
          >
            <div class="video-card">
              <div
                  class="video-img-container"
                  @click="router.push('/front/vedio-detail?id=' + item.id)"
              >
                <img :src="item.img" alt="" class="video-img" />
                <div class="video-overlay">
                  <el-icon><VideoPlay /></el-icon>
                </div>
              </div>
              <div class="video-info">
                <h3 class="video-title">{{ item.name }}</h3>
                <el-button
                    type="primary"
                    size="small"
                    @click="router.push('/front/vedio-detail?id=' + item.id)"
                >查看详情</el-button
                >
              </div>
            </div>
          </el-col>
        </el-row>
      </div>
    </div>

    <!-- 视频列表 -->
    <div class="content-section">
      <div class="section-header">
        <span class="section-title">视频列表</span>
      </div>
      <div class="video-list">
        <div class="video-item" v-for="item in state.vedioData" :key="item.id">
          <div
              class="video-item-left"
              @click="router.push('/front/vedio-detail?id=' + item.id)"
          >
            <img :src="item.img" class="video-thumbnail" />
          </div>
          <div class="video-item-right">
            <div class="video-item-top">
              <a
                  href="javascript:void(0)"
                  class="video-item-title"
                  @click="router.push('/front/vedio-detail?id=' + item.id)"
              >{{ item.name }}</a
              >
              <div class="video-item-price" v-if="item.price">
                {{ item.price }} 元
              </div>
            </div>
            <div
                class="video-item-desc"
                v-html="truncatedContent(item.content)"
            ></div>
            <div class="video-item-time">发布时间：{{ item.createTime }}</div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.home-container {
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
  background-color: #ffffff;
}

.banner-section {
  margin-bottom: 30px;
}

.carousel-item {
  border-radius: 8px;
  overflow: hidden;
}

.carousel-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.content-section {
  margin-bottom: 50px;
}

.section-header {
  padding-bottom: 15px;
  border-bottom: 3px solid #1e3a8a;
  margin-bottom: 20px;
  text-align: left;
}

.section-title {
  font-weight: bold;
  font-size: 24px;
  color: #1e3a8a;
  position: relative;
  padding-left: 12px;
}

.section-title::before {
  content: "";
  position: absolute;
  left: 0;
  top: 50%;
  transform: translateY(-50%);
  width: 4px;
  height: 20px;
  background-color: #3b82f6;
  border-radius: 2px;
}

.recommend-grid {
  margin-top: 20px;
}

.recommend-item {
  margin-bottom: 20px;
}

.video-card {
  border-radius: 8px;
  overflow: hidden;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
  transition: transform 0.3s, box-shadow 0.3s;
  background-color: #fff;
  border: 1px solid #eaeaea;
}

.video-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 10px 20px rgba(30, 58, 138, 0.15);
}

.video-img-container {
  position: relative;
  overflow: hidden;
  cursor: pointer;
}

.video-img {
  width: 100%;
  height: 180px;
  object-fit: cover;
  transition: transform 0.3s;
}

.video-img-container:hover .video-img {
  transform: scale(1.05);
}

.video-overlay {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background-color: rgba(30, 58, 138, 0.3);
  display: flex;
  justify-content: center;
  align-items: center;
  opacity: 0;
  transition: opacity 0.3s;
}

.video-img-container:hover .video-overlay {
  opacity: 1;
}

.video-overlay .el-icon {
  font-size: 48px;
  color: #fff;
}

.video-info {
  padding: 12px;
}

.video-title {
  font-size: 16px;
  margin-bottom: 10px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  color: #333;
}

.video-list {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.video-item {
  display: flex;
  padding: 15px;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
  transition: transform 0.3s, box-shadow 0.3s;
  background-color: #fff;
  border: 1px solid #eaeaea;
}

.video-item:hover {
  transform: translateY(-3px);
  box-shadow: 0 10px 20px rgba(30, 58, 138, 0.15);
}

.video-item-left {
  flex-shrink: 0;
  cursor: pointer;
}

.video-thumbnail {
  width: 180px;
  height: 120px;
  object-fit: cover;
  border-radius: 4px;
}

.video-item-right {
  position: relative;
  margin-left: 20px;
  width: 100%;
  display: flex;
  flex-direction: column;
}

.video-item-top {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.video-item-title {
  font-size: 18px;
  font-weight: bold;
  color: #1e3a8a;
  text-decoration: none;
  transition: color 0.3s;
  flex: 1;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.video-item-title:hover {
  color: #3b82f6;
}

.video-item-price {
  color: #3b82f6;
  font-weight: bold;
  font-size: 16px;
  margin-left: 15px;
}

.video-item-desc {
  color: #666;
  font-size: 14px;
  line-height: 1.5;
  margin-bottom: 15px;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.video-item-time {
  color: #999;
  font-size: 12px;
  margin-top: auto;
}

:deep(.el-button--primary) {
  background-color: #1e3a8a;
  border-color: #1e3a8a;
}

:deep(.el-button--primary:hover) {
  background-color: #3b82f6;
  border-color: #3b82f6;
}

:deep(.el-carousel__indicator.is-active .el-carousel__button) {
  background-color: #1e3a8a;
}

:deep(.el-carousel__button) {
  background-color: #cbd5e1;
}

@media (max-width: 768px) {
  .video-item {
    flex-direction: column;
  }

  .video-thumbnail {
    width: 100%;
    height: 180px;
    margin-bottom: 15px;
  }

  .video-item-right {
    margin-left: 0;
  }
}
</style>