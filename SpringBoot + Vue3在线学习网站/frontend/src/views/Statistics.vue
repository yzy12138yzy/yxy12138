<script setup>
import * as echarts from "echarts";
import { onMounted, reactive, ref } from "vue";
import request from "@/utils/request";

const state = reactive({
  categoryCount: "",
  vedioCount: "",
  tagsCount: "",
  memberCount: "",
});

// 学习情况
const chartInstance = ref(null);
// 初始化学习情况表
const initLearnTable = () => {
  chartInstance.value = echarts.init(document.getElementById("chart_learn"));
  chartInstance.value.setOption({
    title: {
      text: "热门视频学习分布",
      left: "center",
      subtext: "按学习人数统计",
      subtextStyle: {
        color: "#666",
      },
    },
    tooltip: {
      trigger: "item",
      formatter: (params) => {
        return `
          <div style="font-weight:bold">${params.name}</div>
          <div>学习人数: ${params.value}人</div>
          <div>占比: ${params.data.percentage}%</div>
        `;
      },
    },
    legend: {
      orient: "vertical",
      left: "left",
      data: [],
    },
    series: [
      {
        name: "学习人数",
        type: "pie",
        radius: ["40%", "70%"],
        avoidLabelOverlap: false,
        itemStyle: {
          borderRadius: 10,
          borderColor: "#fff",
          borderWidth: 2,
        },
        label: {
          show: false,
          position: "center",
        },
        emphasis: {
          label: {
            show: true,
            fontSize: "18",
            fontWeight: "bold",
          },
          itemStyle: {
            shadowBlur: 10,
            shadowOffsetX: 0,
            shadowColor: "rgba(0, 0, 0, 0.5)",
          },
        },
        labelLine: {
          show: false,
        },
        data: [],
      },
    ],
  });
};
// 获取数据并更新图表
const fetchDataAndUpdateChart = async () => {
  try {
    const response = await request.get("/videoProgress/hot-videos?limit=5");
    console.log(response);

    const chartData = response.data.map((item) => ({
      value: item.learnerCount,
      name: item.videoTitle,
      percentage: item.percentage.toFixed(1),
      coverUrl: item.coverUrl,
    }));

    chartInstance.value.setOption({
      legend: {
        data: chartData.map((item) => item.name),
      },
      series: [
        {
          data: chartData,
        },
      ],
    });
  } catch (error) {
    console.error("获取热门视频数据失败:", error);
  }
};

onMounted(() => {
  // 获取数量
  request.get("/statistics/categoryCount").then((res) => {
    state.categoryCount = res.data;
  });
  request.get("/statistics/vedioCount").then((res) => {
    state.vedioCount = res.data;
  });
  request.get("/statistics/tagsCount").then((res) => {
    state.tagsCount = res.data;
  });
  request.get("/statistics/memberCount").then((res) => {
    state.memberCount = res.data;
  });

  // 学生收藏饼图配置
  let goodsCategoryOption = {
    title: {
      text: "学生视频收藏情况分析",
      left: "center",
      textStyle: {
        fontSize: 18,
        fontWeight: "bold",
        color: "#333",
      },
    },
    tooltip: {
      trigger: "item",
      formatter: "{a} <br/>{b}: {c} ({d}%)",
    },
    legend: {
      orient: "vertical",
      left: "left",
      top: "middle",
      textStyle: {
        color: "#666",
      },
    },
    series: [
      {
        name: "收藏数量",
        type: "pie",
        radius: ["40%", "70%"],
        avoidLabelOverlap: false,
        itemStyle: {
          borderRadius: 10,
          borderColor: "#fff",
          borderWidth: 2,
        },
        label: {
          show: true,
          position: "outside",
          formatter: "{b}: {c}",
          color: "#666",
        },
        emphasis: {
          label: {
            show: true,
            fontSize: "16",
            fontWeight: "bold",
          },
          itemStyle: {
            shadowBlur: 10,
            shadowOffsetX: 0,
            shadowColor: "rgba(0, 0, 0, 0.5)",
          },
        },
        data: [],
      },
    ],
  };

  // 初始化饼图
  let chart_goodsCategory = echarts.init(
    document.getElementById("chart_goodsCategory")
  );
  request.get("/statistics/vedioCollect").then((res) => {
    goodsCategoryOption.series[0].data = res.data.map((item) => ({
      name: item.name,
      value: item.collectCount,
    }));
    chart_goodsCategory.setOption(goodsCategoryOption);
  });
  initLearnTable();
  fetchDataAndUpdateChart();
});
</script>

<template>
  <div>
    <div>
      <el-row :gutter="10">
        <el-col :span="6">
          <el-card style="height: 100px">
            <div style="color: #888">视频分类数量</div>
            <div style="font-size: 24px; font-weight: bold; text-align: center">
              {{ state.categoryCount.categoryCount }}
            </div>
          </el-card>
        </el-col>
        <el-col :span="6">
          <el-card style="height: 100px">
            <div style="color: #888">上传视频数量</div>
            <div style="font-size: 24px; font-weight: bold; text-align: center">
              {{ state.vedioCount.vedioCount }}
            </div>
          </el-card>
        </el-col>
        <el-col :span="6">
          <el-card style="height: 100px">
            <div style="color: #888">视频标签数量</div>
            <div style="font-size: 24px; font-weight: bold; text-align: center">
              {{ state.tagsCount.tagsCount }}
            </div>
          </el-card>
        </el-col>
        <el-col :span="6">
          <el-card style="height: 100px">
            <div style="color: #888">注册用户数</div>
            <div style="font-size: 24px; font-weight: bold; text-align: center">
              {{ state.memberCount.memberCount }}
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <div style="margin: 20px 0">
      <el-row>
        <el-col :span="12">
          <div
            style="width: 100%; height: 500px"
            id="chart_goodsCategory"
          ></div>
        </el-col>
        <el-col :span="12">
          <div style="width: 100%; height: 500px" id="chart_learn"></div>
        </el-col>
      </el-row>
    </div>
  </div>
</template>
