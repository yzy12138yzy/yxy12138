<template>
  <div class="plan-page" style="max-width: 1200px; margin: 0 auto; padding: 20px;">
    <h2 style="text-align:center; margin-bottom:20px;">我的学习计划</h2>

    <!-- 新建计划 -->
    <el-card style="margin-bottom:30px;">
      <template #header> 新建学习计划 </template>
      <el-form :model="plan" label-width="130px" style="max-width: 700px;">
        <el-form-item label="计划名称">
          <el-input v-model="plan.name" placeholder="例如：Java 一周学习" />
        </el-form-item>

        <el-form-item label="计划看完视频总数">
          <el-input-number v-model="plan.totalVideo" :min="1" placeholder="填数字" />
        </el-form-item>

        <el-form-item label="学习目标">
          <el-input v-model="plan.target" type="textarea" rows="2" />
        </el-form-item>

        <el-form-item label="起止时间">
          <el-date-picker
              v-model="plan.timeRange"
              type="daterange"
              range-separator="至"
              start-placeholder="开始"
              end-placeholder="结束"
              style="width:100%"
          />
        </el-form-item>

        <el-button type="primary" @click="createPlan">创建计划</el-button>
      </el-form>
    </el-card>

    <!-- 计划列表 -->
    <el-card>
      <template #header> 我的计划列表 </template>
      <el-table :data="planList" border stripe>
        <el-table-column label="计划名称" prop="name" />
        <el-table-column label="学习目标" prop="target" />
        <el-table-column label="开始时间" prop="startTime" />
        <el-table-column label="结束时间" prop="endTime" />

        <!-- 自动进度条 -->
        <el-table-column label="学习进度" width="240">
          <template #default="scope">
            <div style="display: flex; align-items: center; gap: 10px;">
              <el-progress
                  :percentage="getPercent(scope.row)"
                  :stroke-width="8"
              />
              <span>{{ getPercent(scope.row) }}%</span>
            </div>
            <div style="font-size:12px; color:#666; margin-top:5px;">
              已完成：{{ scope.row.finishVideo }} / 总共：{{ scope.row.totalVideo }} 个视频
            </div>
          </template>
        </el-table-column>

        <el-table-column label="操作" width="220">
          <template #default="scope">
            <el-button
                size="small" type="success"
                @click="finishOne(scope.row)"
            >
              完成一个视频
            </el-button>
            <el-button
                size="small" type="danger"
                @click="delPlan(scope.row.id)"
            >
              删除
            </el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-card>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { ElMessage } from 'element-plus'

// 表单
const plan = ref({
  name: '',
  totalVideo: 1,
  target: '',
  timeRange: []
})

// 计划列表
const planList = ref([])
let idSeed = 1

// 创建计划
const createPlan = () => {
  if (!plan.value.name || !plan.value.totalVideo) {
    ElMessage.warning('请填写完整信息')
    return
  }

  const newPlan = {
    id: idSeed++,
    name: plan.value.name,
    target: plan.value.target,
    startTime: plan.value.timeRange?.[0] || '',
    endTime: plan.value.timeRange?.[1] || '',
    totalVideo: plan.value.totalVideo,
    finishVideo: 0
  }

  planList.value.push(newPlan)
  ElMessage.success('创建成功！')

  // 清空表单
  plan.value = {
    name: '',
    totalVideo: 1,
    target: '',
    timeRange: []
  }
}

// 完成一个视频（自动加进度）
const finishOne = (row) => {
  if (row.finishVideo >= row.totalVideo) {
    ElMessage.success('✅ 该计划已全部完成！')
    return
  }
  row.finishVideo++
  ElMessage.success('📺 记录成功！已完成一个视频')
}

// 计算进度百分比
const getPercent = (row) => {
  if (!row.totalVideo) return 0
  let p = Math.floor((row.finishVideo / row.totalVideo) * 100)
  return p > 100 ? 100 : p
}

// 删除计划
const delPlan = (id) => {
  planList.value = planList.value.filter(item => item.id !== id)
  ElMessage.success('删除成功')
}

// 进入页面加载
onMounted(() => {
  // 本地存储可加，我先给你最干净的版本
})
</script>

<style>
.plan-page {
  background: #fff;
  min-height: 80vh;
}
</style>