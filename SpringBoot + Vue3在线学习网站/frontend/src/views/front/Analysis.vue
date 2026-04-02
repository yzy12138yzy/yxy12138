<template>
  <div class="analysis-container">
    <el-page-header content="我的学习数据分析" @back="goBack" />

    <el-row :gutter="20" style="margin-top: 20px">
      <el-col :span="14">
        <el-card shadow="hover">
          <template #header>
            <span>近30天学习时长趋势</span>
          </template>
          <div v-if="loading" class="loading-box">
            <el-skeleton :rows="3" animated />
          </div>
          <div v-else-if="playTrend.length === 0" class="empty-box">
            <el-empty description="暂无学习数据，快去观看视频吧~" />
          </div>
          <div v-else ref="trendChartRef" class="chart-box"></div>
        </el-card>

        <el-card shadow="hover" style="margin-top: 20px">
          <template #header>
            <span>分类学习时长占比</span>
          </template>
          <div v-if="loading" class="loading-box">
            <el-skeleton :rows="3" animated />
          </div>
          <div v-else-if="categoryAnalysis.length === 0" class="empty-box">
            <el-empty description="暂无分类学习数据" />
          </div>
          <div v-else ref="categoryChartRef" class="chart-box"></div>
        </el-card>
      </el-col>

      <el-col :span="10">
        <el-card shadow="hover">
          <template #header>
            <span>为你推荐</span>
          </template>
          <div v-if="loading" class="loading-box">
            <el-skeleton :rows="6" animated />
          </div>
          <div class="recommend-list">
            <el-card
                v-for="video in recommendations"
                :key="video.id"
                shadow="hover"
                class="recommend-item"
                @click="goToVideo(video.id)"
            >
              <img :src="video.img" class="recommend-img" />
              <div class="recommend-info">
                <h3>{{ video.name }}</h3>
                <el-tag type="primary" size="small">{{ getCategoryName(video.categoryId) }}</el-tag>
                <p class="desc">播放量: {{ video.views }}</p>
              </div>
            </el-card>
            <div v-if="recommendations.length === 0" class="empty-box">
              <el-empty description="暂无推荐视频" />
            </div>
          </div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script setup>
import { ref, onMounted, nextTick } from "vue"
import { useRouter } from "vue-router"
import { ElMessage } from "element-plus"
import * as echarts from "echarts"
import request from "@/utils/request"

const router = useRouter()
const trendChartRef = ref(null)
const categoryChartRef = ref(null)

const playTrend = ref([])
const categoryAnalysis = ref([])
const recommendations = ref([])
const loading = ref(true)

const goBack = () => {
  router.go(-1)
}

const goToVideo = (id) => {
  router.push(`/front/vedio-detail?id=${id}`)
}

// ✅ 匹配你数据库真实分类
const getCategoryName = (id) => {
  const map = {
    10: "计算机编程",
    11: "英语",
    12: "数学"
  }
  return map[id] || "未知分类"
}

const loadData = () => {
  loading.value = true
  request.get("/play/analysis")
      .then(res => {
        playTrend.value = res.data.playTrend || []
        categoryAnalysis.value = res.data.categoryAnalysis || []
        recommendations.value = res.data.recommendations || []

        nextTick(() => {
          initCharts()
        })
      })
      .catch(() => {
        ElMessage.error("加载数据失败")
      })
      .finally(() => {
        loading.value = false
      })
}

const initCharts = () => {
  if (trendChartRef.value && playTrend.value.length > 0) {
    const trendChart = echarts.init(trendChartRef.value)
    trendChart.setOption({
      tooltip: { trigger: 'axis' },
      xAxis: {
        type: 'category',
        data: playTrend.value.map(item => item.date)
      },
      yAxis: { type: 'value', name: '分钟' },
      series: [{
        name: '学习时长',
        type: 'line',
        data: playTrend.value.map(item => item.totalMinute),
        smooth: true,
        areaStyle: {}
      }]
    })
  }

  if (categoryChartRef.value && categoryAnalysis.value.length > 0) {
    const categoryChart = echarts.init(categoryChartRef.value)
    categoryChart.setOption({
      tooltip: { trigger: 'item' },
      series: [{
        name: '时长占比',
        type: 'pie',
        radius: ['40%', '70%'],
        data: categoryAnalysis.value.map(item => ({
          name: item.categoryName,
          value: item.totalMinute
        }))
      }]
    })
  }
}

onMounted(() => {
  loadData()
})
</script>

<style scoped>
.analysis-container {
  padding: 20px;
}
.chart-box {
  width: 100%;
  height: 300px;
}
.loading-box {
  padding: 20px;
}
.empty-box {
  padding: 40px 0;
  text-align: center;
}
.recommend-list {
  max-height: 600px;
  overflow-y: auto;
}
.recommend-item {
  display: flex;
  margin-bottom: 15px;
  cursor: pointer;
}
.recommend-img {
  width: 100px;
  height: 60px;
  object-fit: cover;
  margin-right: 10px;
}
.recommend-info h3 {
  margin: 0 0 5px 0;
  font-size: 14px;
}
.recommend-info .desc {
  margin: 0;
  font-size: 12px;
  color: #999;
}
</style>