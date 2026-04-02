<script setup>
import { ref, onMounted, nextTick } from "vue";
import request from "@/utils/request";
import router from "@/router";
import { ElMessage } from "element-plus";

const props = defineProps({
  height: {
    type: String,
    default: "400px",
  },
  isIndex: {
    type: Boolean,
    default: false,
  },
});

const rotationList = ref([]);

onMounted(() => {
  loadBanners();
});

const loadBanners = () => {
  request.get("/front/banner/list").then((res) => {
    console.log("🔥 后端返回数据:", res.data); // 现在这里必须看到 vedioId
    // 首页只显示 indexRadio = "是" 的
    rotationList.value = res.data.filter(item => item.indexRadio === "是");
    nextTick(() => {
      console.log("轮播图数量:", rotationList.value.length);
    });
  }).catch(err => {
    console.error("请求失败:", err);
  });
};

// 点击跳转 -> 直接用 vedioId
const goVedioDetail = (item) => {
  console.log("点击项:", item);
  // 🔥 现在只拿 vedioId (驼峰)
  if (item.vedioId) {
    router.push(`/front/vedio-detail?id=${item.vedioId}`);
  } else {
    ElMessage.warning("该轮播图未绑定视频！请检查数据库。");
  }
};

const handleImgError = (e) => {
  e.target.src = "https://via.placeholder.com/1200x400?text=图片加载失败";
};
</script>

<template>
  <div class="banner-section">
    <el-carousel
        :interval="5000"
        arrow="always"
        height="400px"
        indicator-position="outside"
        :loop="true"
    >
      <el-carousel-item
          v-for="item in rotationList"
          :key="item.id"
          class="carousel-item"
          @click="goVedioDetail(item)"
      >
        <img
            :src="item.img"
            alt="轮播图"
            class="carousel-img"
            @error="handleImgError"
        />
      </el-carousel-item>
    </el-carousel>
  </div>
</template>

<style scoped>
.banner-section {
  width: 100%;
  height: 400px;
  margin-bottom: 30px;
  cursor: pointer;
}

.carousel-item {
  width: 100%;
  height: 100%;
  border-radius: 8px;
  overflow: hidden;
}

.carousel-img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  display: block;
}

:deep(.el-carousel) { height: 100% !important; }
:deep(.el-carousel__container) { height: 100% !important; }
:deep(.el-carousel__indicator.is-active .el-carousel__button) { background-color: #1e3a8a; }
:deep(.el-carousel__button) { background-color: #cbd5e1; }
</style>