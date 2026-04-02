<script setup>
import router from "@/router";
import { useUserStore } from "@/stores/user";
import request from "@/utils/request";
import { VideoPlay } from "@element-plus/icons-vue";
import { reactive, ref } from "vue";
import { ElMessage } from "element-plus";

const userStore = useUserStore();
const user = userStore.getUser;

const pageNum = ref(1);
const pageSize = ref(8);
const total = ref(0);

let name = router.currentRoute.value.query.name;
const state = reactive({
  tableData: [],
  form: {},
  categoryOptions: [],
  userOptions: [],
  tagsOptions: [],
  category_id: "",
  searchKey: "",

  // ====================== 新增：修改弹窗所需数据 ======================
  dialogVisible: false,
  allVideoList: [],      // 所有视频列表
  selectVideoId: null,   // 选择的视频ID
});

// ====================== 加载所有视频（用于下拉选择） ======================
const loadAllVideo = () => {
  request.get("/front/vedio/list").then(res => {
    state.allVideoList = res.data;
  });
};
loadAllVideo();

const load = () => {
  if (state.searchKey != null && state.searchKey != "") {
    name = state.searchKey;
  }
  let tags = null;
  if (state.form.selectTags != null) {
    tags = state.form.selectTags.join(",");
  }
  request
      .get("/front/vedio/page", {
        params: {
          name: name,
          pageNum: pageNum.value,
          pageSize: pageSize.value,
          category_id: state.category_id,
          tags: tags,
        },
      })
      .then((res) => {
        state.tableData = res.data.records;
        total.value = res.data.total;
      });
};
load();

request
    .get("/front/category/list")
    .then((res) => (state.categoryOptions = res.data));
request.get("/front/user/list").then((res) => (state.userOptions = res.data));

const getCategory = (category_id) => {
  state.category_id = category_id;
  if (category_id == "all") {
    state.category_id = "";
  }
  load();
};

const truncatedContent = (content) => {
  const maxLength = 100;
  if (content && content.length > maxLength) {
    return content.substring(0, maxLength) + "...";
  }
  return content;
};

const search = () => {
  load();
};

const getTags = () => {
  load();
};

// ====================== 新增：打开修改弹窗 ======================
const openEditDialog = (row) => {
  state.form = { ...row };
  state.selectVideoId = row.id;
  state.dialogVisible = true;
};

// ====================== 新增：选择视频后加载 ======================
const loadVideoById = async (id) => {
  if (!id) return;
  const res = await request.get("/front/vedio/" + id);
  if (res.code === 200) {
    state.form = res.data;
  }
};

// ====================== 新增：保存修改 ======================
const saveEdit = async () => {
  if (!state.form.name) {
    ElMessage.warning("请输入视频名称");
    return;
  }
  const res = await request.put("/front/vedio", state.form);
  if (res.code === 200) {
    ElMessage.success("保存成功");
    state.dialogVisible = false;
    load();
  }
};
</script>

<template>
  <div class="vedio-container">
    <div class="content-container">
      <div class="breadcrumb">
        <span>
          当前位置：<router-link to="/front/home" class="breadcrumb-link">首页</router-link>
          > 视频列表
        </span>
      </div>

      <div class="section-header">
        <span class="section-title">视频列表</span>
        <div class="search-box">
          <el-input
              placeholder="查询视频列表"
              v-model="state.searchKey"
              clearable
              class="search-input"
          ></el-input>
          <el-button @click="search" class="search-btn">查询</el-button>
        </div>
      </div>

      <div class="filter-section">
        <div class="filter-label">视频分类：</div>
        <div class="filter-options">
          <span class="filter-item" :class="{ active: state.category_id === '' }">
            <a href="javascript:void(0)" @click="getCategory('all')">全部</a>
          </span>
          <span
              v-for="item in state.categoryOptions"
              :key="item.id"
              class="filter-item"
              :class="{ active: state.category_id === item.id }"
          >
            <a href="javascript:void(0)" @click="getCategory(item.id)">{{ item.name }}</a>
          </span>
        </div>
      </div>

      <div class="filter-section">
        <div class="filter-label">视频标签：</div>
        <el-select
            clearable
            v-model="state.form.selectTags"
            placeholder="选择标签"
            class="tag-select"
            filterable
            multiple
            @change="getTags"
        >
          <el-option
              v-for="item in state.tagsOptions"
              :key="item.id"
              :label="item.name"
              :value="item.id"
          ></el-option>
        </el-select>
      </div>

      <div class="video-list">
        <div
            class="video-item"
            v-for="(item, index) in state.tableData"
            :key="index"
        >
          <div class="video-thumbnail" @click="router.push('/front/vedio-detail?id=' + item.id)">
            <img :src="item.img" alt="" />
            <div class="video-overlay">
              <el-icon><VideoPlay /></el-icon>
            </div>
          </div>
          <div class="video-info">
            <div class="video-header">
              <a
                  href="javascript:void(0)"
                  class="video-title"
                  @click="router.push('/front/vedio-detail?id=' + item.id)"
              >{{ item.name }}</a>
              <!-- 新增：修改按钮 -->
              <el-button type="primary" size="small" @click="openEditDialog(item)">修改</el-button>
            </div>
            <div class="video-description" v-html="truncatedContent(item.content)"></div>
            <div class="video-time">发布时间：{{ item.createTime }}</div>
          </div>
        </div>
      </div>

      <div class="pagination-container">
        <el-pagination
            @current-change="load"
            @size-change="load"
            v-model:current-page="pageNum"
            v-model:page-size="pageSize"
            background
            :page-sizes="[4, 8, 12, 16]"
            layout="total, prev, pager, next"
            :total="total"
        />
      </div>
    </div>

    <!-- ====================== 你要的：修改弹窗 ====================== -->
    <el-dialog v-model="state.dialogVisible" title="视频信息修改" width="700px">
      <el-form :model="state.form" label-width="120px">

        <!-- 选择要修改的视频 -->
        <el-form-item label="选择视频">
          <el-select v-model="state.selectVideoId" @change="loadVideoById" style="width:100%">
            <el-option
                v-for="item in state.allVideoList"
                :key="item.id"
                :label="item.name"
                :value="item.id"
            />
          </el-select>
        </el-form-item>

        <el-form-item label="视频名称">
          <el-input v-model="state.form.name" />
        </el-form-item>

        <el-form-item label="视频简介">
          <el-input v-model="state.form.content" type="textarea" :rows="3" />
        </el-form-item>

      </el-form>

      <template #footer>
        <el-button @click="state.dialogVisible = false">取消</el-button>
        <el-button type="primary" @click="saveEdit">保存修改</el-button>
      </template>
    </el-dialog>

  </div>
</template>

<style scoped>
.vedio-container {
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

.section-header {
  padding-bottom: 15px;
  border-bottom: 3px solid #1e3a8a;
  margin-bottom: 20px;
  text-align: left;
  display: flex;
  justify-content: space-between;
  align-items: center;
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

.search-box {
  display: flex;
  align-items: center;
}

.search-input {
  width: 200px;
  margin-right: 10px;
}

.search-btn {
  background-color: #1e3a8a;
  color: white;
  border: none;
  transition: background-color 0.3s;
}

.search-btn:hover {
  background-color: #3b82f6;
}

.filter-section {
  display: flex;
  align-items: center;
  margin: 20px 0;
  padding-bottom: 15px;
  border-bottom: 1px solid #e2e8f0;
}

.filter-label {
  font-weight: bold;
  margin-right: 10px;
  color: #334155;
  white-space: nowrap;
}

.filter-options {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.filter-item {
  background-color: #f1f5f9;
  border-radius: 4px;
  padding: 6px 12px;
  transition: all 0.3s;
}

.filter-item a {
  font-size: 14px;
  color: #334155;
  text-decoration: none;
}

.filter-item:hover {
  background-color: #e2e8f0;
}

.filter-item.active {
  background-color: #1e3a8a;
}

.filter-item.active a {
  color: white;
}

.tag-select {
  width: 70%;
}

.video-list {
  display: flex;
  flex-direction: column;
  gap: 20px;
  margin-top: 20px;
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

.video-thumbnail {
  position: relative;
  flex-shrink: 0;
  width: 180px;
  height: 120px;
  overflow: hidden;
  border-radius: 4px;
  cursor: pointer;
}

.video-thumbnail img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s;
}

.video-thumbnail:hover img {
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

.video-thumbnail:hover .video-overlay {
  opacity: 1;
}

.video-overlay .el-icon {
  font-size: 48px;
  color: #fff;
}

.video-info {
  position: relative;
  margin-left: 20px;
  width: 100%;
  display: flex;
  flex-direction: column;
}

.video-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.video-title {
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

.video-title:hover {
  color: #3b82f6;
}

.video-price {
  color: #3b82f6;
  font-weight: bold;
  font-size: 16px;
  margin-left: 15px;
}

.video-description {
  color: #64748b;
  font-size: 14px;
  line-height: 1.5;
  margin-bottom: 15px;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.video-time {
  color: #94a3b8;
  font-size: 12px;
  margin-top: auto;
}

.pagination-container {
  margin-top: 30px;
  display: flex;
  justify-content: center;
}

:deep(.el-pagination .el-pager .number.active) {
  background-color: #1e3a8a;
  color: #ffffff !important;
  border-color: #1e3a8a;
}

:deep(.el-pagination .el-pager .number:hover) {
  color: #3b82f6 !important;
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
  .content-container {
    width: 95%;
    padding: 15px;
  }

  .section-header {
    flex-direction: column;
    align-items: flex-start;
  }

  .search-box {
    margin-top: 15px;
    width: 100%;
  }

  .search-input {
    flex: 1;
  }

  .video-item {
    flex-direction: column;
  }

  .video-thumbnail {
    width: 100%;
    height: 180px;
    margin-bottom: 15px;
  }

  .video-info {
    margin-left: 0;
  }

  .tag-select {
    width: 100%;
  }

  .filter-section {
    flex-direction: column;
    align-items: flex-start;
  }

  .filter-label {
    margin-bottom: 10px;
  }

  .filter-options {
    width: 100%;
  }
}
</style>