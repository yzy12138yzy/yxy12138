<script setup>
import router from "@/router";
import request from "@/utils/request";
import { ElMessage } from "element-plus";
import { onMounted, reactive, ref } from "vue";
import { useUserStore } from "@/stores/user";
import "@wangeditor/editor/dist/css/style.css"; // 引入 css
import { Editor, Toolbar } from "@wangeditor/editor-for-vue";

const userStore = useUserStore();
const user = userStore.getUser;
const pageNum = ref(1);
const pageSize = ref(5);
const total = ref(0);

const content = ref("");
const viewShow = ref(false);
const view = (value) => {
  viewShow.value = true;
  content.value = value;
};

const id = router.currentRoute.value.query.id;
let name = router.currentRoute.value.query.name;
const state = reactive({
  tableData: [],
});

state.searchKey = "";
const load = () => {
  if (state.searchKey != null && state.searchKey != "") {
    name = state.searchKey;
  }
  request
    .get("/front/notice/page", {
      params: {
        name: name,
        pageNum: pageNum.value,
        pageSize: pageSize.value,
      },
    })
    .then((res) => {
      state.tableData = res.data.records;
      total.value = res.data.total;
    });
};
load(); // 调用 load方法拿到后台数据

state.userOptions = [];
request.get("/front/user/list").then((res) => (state.userOptions = res.data));

//搜索
state.searchKey = "";
const search = () => {
  load();
};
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
          > 平台公告</span
        >
      </div>

      <!-- 页面标题和搜索 -->
      <div class="section-header">
        <span class="section-title">平台公告</span>
        <div class="search-box">
          <el-input
            placeholder="查询平台公告"
            v-model="state.searchKey"
            clearable
            class="search-input"
          >
          </el-input>
          <el-button @click="search" class="search-btn">查询</el-button>
        </div>
      </div>

      <!-- 表格内容 -->
      <div class="table-container">
        <el-table
          :data="state.tableData"
          style="width: 100%"
          stripe
          border
          :header-cell-class-name="'table-header'"
          class="custom-table"
        >
          <el-table-column prop="id" label="编号"></el-table-column>
          <el-table-column prop="name" label="名称"></el-table-column>
          <el-table-column label="内容">
            <template #default="scope">
              <el-button
                @click="view(scope.row.content)"
                size="small"
                type="primary"
                >查看</el-button
              >
            </template>
          </el-table-column>
          <el-table-column label="创建人">
            <template #default="scope">
              <span v-if="scope.row.userId">
                {{
                  state.userOptions.find((v) => v.id === scope.row.userId)
                    ? state.userOptions.find((v) => v.id === scope.row.userId)
                        .name
                    : ""
                }}
              </span>
            </template>
          </el-table-column>
          <el-table-column label="操作">
            <template #default="scope">
              <el-button
                type="primary"
                size="small"
                @click="router.push('/front/notice-detail?id=' + scope.row.id)"
                >查看</el-button
              >
            </template>
          </el-table-column>
        </el-table>

        <!-- 分页 -->
        <div class="pagination-container">
          <el-pagination
            prev-text="上一页"
            next-text="下一页"
            @current-change="load"
            @size-change="load"
            v-model:current-page="pageNum"
            v-model:page-size="pageSize"
            :page-sizes="[4, 8, 12, 16]"
            layout="prev, pager, next"
            :total="total"
            background
          />
        </div>
      </div>

      <!-- 对话框 -->
      <el-dialog
        v-model="viewShow"
        title="浏览内容"
        width="40%"
        class="custom-dialog"
      >
        <div
          id="editor-content-view"
          class="editor-content-view"
          v-html="content"
        ></div>
        <template #footer>
          <span class="dialog-footer">
            <el-button @click="viewShow = false">关闭</el-button>
          </span>
        </template>
      </el-dialog>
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

.table-container {
  margin-top: 20px;
}

.custom-table {
  border-radius: 8px;
  overflow: hidden;
}

:deep(.table-header) {
  background-color: #1e3a8a !important;
  color: #ffffff !important;
  font-weight: bold;
}

.pagination-container {
  margin-top: 20px;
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

:deep(.el-dialog__header) {
  background-color: #1e3a8a;
  padding: 15px 20px;
}

:deep(.el-dialog__title) {
  color: #ffffff;
  font-weight: bold;
}

:deep(.el-dialog__headerbtn .el-dialog__close) {
  color: #ffffff;
}

.editor-content-view {
  padding: 20px;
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
}
</style>
