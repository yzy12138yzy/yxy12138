<script setup>
import request from "@/utils/request"
import { ElMessage } from "element-plus"

const videoId = ref(0) // 从路由获取视频ID
const videoRef = ref(null)
const lastReportTime = ref(0)

// 监听播放进度（每30秒上报一次）
const handleTimeUpdate = () => {
  const currentTime = videoRef.value.currentTime
  if (currentTime - lastReportTime.value >= 30) {
    reportPlayProgress(currentTime)
    lastReportTime.value = currentTime
  }
}

// 播放完成上报
const handleEnded = () => {
  reportPlayProgress(videoRef.value.duration, 1)
  ElMessage.success("学习完成，已记录数据！")
}

// 上报接口
const reportPlayProgress = (currentTime, finishStatus = 0) => {
  request.post("/play/log", {
    videoId: videoId.value,
    playDuration: Math.floor(currentTime),
    totalDuration: Math.floor(videoRef.value.duration),
    finishStatus: finishStatus
  }).catch(err => {
    console.error("上报播放失败:", err)
  })
}
</script>

<template>
  <video
      ref="videoRef"
      :src="videoUrl"
      @timeupdate="handleTimeUpdate"
      @ended="handleEnded"
      controls
  />
</template>