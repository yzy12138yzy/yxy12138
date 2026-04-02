<script setup>
import { nextTick, reactive, ref } from "vue";
import request from "@/utils/request";
import { ElMessage } from "element-plus";
import config from "../../config";
import { useUserStore } from "@/stores/user";

const name = ref('')
const pageNum = ref(1)
const pageSize = ref(5)
const total = ref(0)

const userStore = useUserStore()
const token = userStore.getBearerToken
const auths =  userStore.getAuths
const user = userStore.getUser

const state = reactive({
  tableData: [],
  form: {},
  allVideoList: [],
  sameParentVideoList: [],
  selectedVideoId: null,
  categoryOptions: [],
  tagsOptions: []
})

const valueHtml = ref('')
const dialogFormVisible = ref(false)
const ruleFormRef = ref()
const multipleSelection = ref([])
const isEdit = ref(false)

// 审核弹窗
const auditDialog = ref(false)
const auditForm = reactive({
  id: null,
  stateRadio: '',
  reason: ''
})

// 加载全部视频
request.get('/vedio').then(res => {
  state.allVideoList = res.data
})

request.get('/category').then(res => state.categoryOptions = res.data)
request.get('/tags').then(res => state.tagsOptions = res.data)

// 切换加载视频详情
const changeLoadVideo = async (vid) => {
  if(!vid) return
  const res = await request.get('/vedio/' + vid)
  if(res.code === 200){
    state.form = JSON.parse(JSON.stringify(res.data))
    valueHtml.value = res.data.content || ''
  }
}

const handleSelectionChange = (val) => {
  multipleSelection.value = val
}

const confirmDelBatch = () => {
  if (!multipleSelection.value || !multipleSelection.value.length) {
    ElMessage.warning("请选择数据")
    return
  }
  const idArr = multipleSelection.value.map(v => v.id)
  request.post('/vedio/del/batch', idArr).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功')
      load()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

const load = () => {
  request.get('/vedio/page', {
    params: {
      name: name.value,
      pageNum: pageNum.value,
      pageSize: pageSize.value
    }
  }).then(res => {
    state.tableData = res.data.records
    total.value = res.data.total
  })
}
load()

const reset = () => {
  name.value = ''
  load()
}

const rules = reactive({
  name: [
    { required: true, message: '请输入名称', trigger: 'blur' },
  ]
})

// 添加
const handleAdd = () => {
  isEdit.value = false
  dialogFormVisible.value = true
  nextTick(() => {
    ruleFormRef.value.resetFields()
    state.form = {}
    valueHtml.value = ''
    state.sameParentVideoList = []
    state.selectedVideoId = null
  })
}

// 修改
const handleEdit = (raw) => {
  isEdit.value = true
  dialogFormVisible.value = true
  nextTick(() => {
    ruleFormRef.value.resetFields()
    state.form = JSON.parse(JSON.stringify(raw))
    valueHtml.value = raw.content
    state.sameParentVideoList = state.allVideoList.filter(item =>
        item.parentId === raw.parentId && item.isCollection === 0
    )
    state.selectedVideoId = raw.id
  })
}

// 保存
const save = () => {
  ruleFormRef.value.validate(valid => {
    if (valid) {
      state.form.content = valueHtml.value
      if (!isEdit.value) {
        delete state.form.id
      }
      request.request({
        url: '/vedio',
        method: isEdit.value ? 'put' : 'post',
        data: state.form
      }).then(res => {
        if (res.code === '200') {
          if(isEdit.value){
            ElMessage.success('修改成功')
          }else{
            ElMessage.success('上传成功，请等待管理员审核')
          }
          dialogFormVisible.value = false
          load()
        } else {
          ElMessage.error(res.msg)
        }
      })
    }
  })
}

// 打开审核
const openAudit = (row) => {
  auditForm.id = row.id
  auditForm.stateRadio = row.stateRadio
  auditForm.reason = row.reason || ''
  auditDialog.value = true
}

// 提交审核
const submitAudit = () => {
  if (!auditForm.id) {
    ElMessage.error("视频ID不存在")
    return
  }
  if (auditForm.stateRadio === '审核失败' && !auditForm.reason) {
    ElMessage.warning('请填写驳回原因')
    return
  }

  request.post('/vedio/audit', auditForm).then(res => {
    if (res.code === 200) {
      ElMessage.success("审核成功")
      auditDialog.value = false
      load()
    } else {
      ElMessage.error(res.msg)
    }
  }).catch(err => {
    ElMessage.error("审核请求异常")
    console.error(err)
  })
}

const del = (id) => {
  request.delete('/vedio/' + id).then(res => {
    if (res.code === '200') {
      ElMessage.success('操作成功')
      load()
    } else {
      ElMessage.error(res.msg)
    }
  })
}

const exportData = () => {
  window.open(`http://${config.serverUrl}/vedio/export`)
}

const handleImportSuccess = () => {
  load()
  ElMessage.success("导入成功")
}

const handleFileUploadSuccess = (res) => {
  state.form.vedio = res.data
  ElMessage.success('上传成功')
}
const handleImgUploadSuccess = (res) => {
  state.form.img = res.data
  ElMessage.success('上传成功')
}
</script>

<template>
  <div>
    <div>
      <el-input v-model="name" placeholder="请输入名称" class="w300" />
      <el-button type="primary" class="ml5" @click="load">
        <el-icon style="vertical-align: middle"><Search /></el-icon>
        <span style="vertical-align: middle"> 查询 </span>
      </el-button>
      <el-button type="warning" class="ml5" @click="reset">
        <el-icon style="vertical-align: middle"><RefreshLeft /></el-icon>
        <span style="vertical-align: middle"> 清空 </span>
      </el-button>
    </div>

    <div style="margin: 10px 0">
      <!-- 管理员隐藏添加/导入/导出/批量删除 -->
      <el-button type="success" @click="handleAdd" v-if="user.role !== 'ADMIN' && auths.includes('vedio.add')">
        <el-icon style="vertical-align: middle"><Plus /></el-icon>
        <span style="vertical-align: middle"> 添加 </span>
      </el-button>

      <el-upload
          v-if="user.role !== 'ADMIN' && auths.includes('vedio.import')"
          class="ml5"
          :show-file-list="false"
          style="display: inline-block; position: relative; top: 3px"
          :action='`http://${config.serverUrl}/vedio/import`'
          :on-success="handleImportSuccess"
          :headers="{ Authorization: token}"
      >
        <el-button type="primary">
          <el-icon style="vertical-align: middle"><Bottom /></el-icon>
          <span style="vertical-align: middle"> 导入 </span>
        </el-button>
      </el-upload>

      <el-button type="primary" @click="exportData" class="ml5" v-if="user.role !== 'ADMIN' && auths.includes('vedio.export')">
        <el-icon style="vertical-align: middle"><Top /></el-icon>
        <span style="vertical-align: middle"> 导出 </span>
      </el-button>

      <el-popconfirm title="您确定删除吗？" @confirm="confirmDelBatch" v-if="user.role !== 'ADMIN' && auths.includes('vedio.deleteBatch')">
        <template #reference>
          <el-button type="danger" style="margin-left: 5px">
            <el-icon style="vertical-align: middle"><Remove /></el-icon>
            <span style="vertical-align: middle"> 批量删除 </span>
          </el-button>
        </template>
      </el-popconfirm>
    </div>

    <div style="margin: 10px 0">
      <el-table :data="state.tableData" stripe border @selection-change="handleSelectionChange" :header-cell-class-name="'headerBg'">
        <el-table-column type="selection" width="55" v-if="user.role !== 'ADMIN'" />
        <el-table-column prop="id" label="编号"></el-table-column>
        <el-table-column prop="name" label="名称"></el-table-column>
        <el-table-column label="分类">
          <template #default="scope">
            <span v-if="scope.row.categoryId">{{ state.categoryOptions.find(v => v.id === scope.row.categoryId) ? state.categoryOptions.find(v => v.id === scope.row.categoryId).name : '' }}</span>
          </template>
        </el-table-column>

        <el-table-column label="审核状态">
          <template #default="scope">
            <el-tag :type="scope.row.stateRadio === '审核通过' ? 'success' : scope.row.stateRadio === '审核中' ? 'warning' : 'danger'">
              {{ scope.row.stateRadio }}
            </el-tag>
          </template>
        </el-table-column>

        <el-table-column prop="createTime" label="发布时间"></el-table-column>

        <el-table-column label="操作" width="280">
          <template #default="scope">
            <!-- 管理员隐藏修改按钮 -->
            <el-button type="primary" @click="handleEdit(scope.row)" v-if="user.role !== 'ADMIN' && auths.includes('vedio.edit')">
              修改<el-icon style="vertical-align: middle"><Edit /></el-icon>
            </el-button>

            <!-- 审核按钮：管理员可见 -->
            <el-button type="warning" @click="openAudit(scope.row)">
              审核
            </el-button>

            <el-popconfirm title="您确定删除吗？" @confirm="del(scope.row.id)" v-if="auths.includes('vedio.delete')">
              <template #reference>
                <el-button type="danger">删除<el-icon style="vertical-align: middle"><Remove /></el-icon></el-button>
              </template>
            </el-popconfirm>
          </template>
        </el-table-column>
      </el-table>
    </div>

    <div class="page">
      <el-pagination
          prev-text="上一页"
          next-text="下一页"
          @current-change="load"
          @size-change="load"
          v-model:current-page="pageNum"
          v-model:pageSize="pageSize"
          background
          :page-sizes="[4, 8, 12, 16]"
          :layout="'prev, pager, next, total'"
          :total="total"
      />
    </div>

    <!-- 新增/修改弹窗：管理员无法打开 -->
    <el-dialog v-model="dialogFormVisible" :title="isEdit ? '视频信息' : '新增视频'" width="70%" v-if="user.role !== 'ADMIN'">
      <el-form ref="ruleFormRef" :rules="rules" :model="state.form" label-width="80px" style="padding: 0 20px" status-icon>

        <el-form-item label="选择本合集要修改的视频" v-if="isEdit">
          <el-select v-model="state.selectedVideoId" @change="changeLoadVideo" style="width:100%" placeholder="直接切换同合集其他视频">
            <el-option v-for="item in state.sameParentVideoList" :key="item.id" :label="item.name" :value="item.id"/>
          </el-select>
        </el-form-item>

        <el-form-item label="分类">
          <el-select clearable v-model="state.form.categoryId" placeholder="请选择分类" style="width: 100%">
            <el-option v-for="item in state.categoryOptions" :key="item.id" :label="item.name" :value="item.id"></el-option>
          </el-select>
        </el-form-item>

        <el-form-item label="名称" prop="name">
          <el-input v-model="state.form.name" placeholder="请输入名称"></el-input>
        </el-form-item>

        <el-form-item label="所属合集">
          <el-select clearable v-model="state.form.parentId" placeholder="请选择" style="width: 100%">
            <el-option v-for="item in state.allVideoList" :key="item.id" :label="item.name" :value="item.id"></el-option>
          </el-select>
        </el-form-item>

        <el-form-item label="封面">
          <el-upload
              :show-file-list="false"
              :action='`http://${config.serverUrl}/vedio/uploadImg`'
              :on-success="handleImgUploadSuccess"
              :headers="{ Authorization: token}"
          >
            <el-button type="primary">{{ isEdit ? '修改封面' : '上传封面' }}</el-button>
          </el-upload>
          <img v-if="state.form.img" :src="state.form.img" style="width: 100px; height: 100px; margin-left: 20px" />
        </el-form-item>

        <el-form-item label="教材">
          <el-editor v-model="valueHtml" :height="300" />
        </el-form-item>

        <el-form-item label="视频">
          <el-upload
              :show-file-list="false"
              :action='`http://${config.serverUrl}/vedio/uploadFile`'
              :on-success="handleFileUploadSuccess"
              :headers="{ Authorization: token}"
          >
            <el-button type="primary">{{ isEdit ? '修改视频' : '上传视频' }}</el-button>
          </el-upload>
        </el-form-item>

        <el-form-item label="标签">
          <el-select clearable v-model="state.form.tagsId" placeholder="请选择标签" style="width: 100%">
            <el-option v-for="item in state.tagsOptions" :key="item.id" :label="item.name" :value="item.id"></el-option>
          </el-select>
        </el-form-item>

      </el-form>

      <template #footer>
        <span class="dialog-footer">
          <el-button @click="dialogFormVisible = false">取消</el-button>
          <el-button type="primary" @click="save">
            {{ isEdit ? '保存修改' : '保存' }}
          </el-button>
        </span>
      </template>
    </el-dialog>

    <!-- 审核弹窗 -->
    <el-dialog v-model="auditDialog" title="视频审核" width="500px">
      <el-radio-group v-model="auditForm.stateRadio">
        <el-radio label="审核中">审核中</el-radio>
        <el-radio label="审核通过">审核通过</el-radio>
        <el-radio label="审核失败">审核失败</el-radio>
      </el-radio-group>

      <el-input
          v-if="auditForm.stateRadio === '审核失败'"
          v-model="auditForm.reason"
          type="textarea"
          rows="4"
          placeholder="请填写失败原因"
          style="margin-top:15px"
      ></el-input>

      <div style="text-align:right;margin-top:20px">
        <el-button @click="auditDialog = false">取消</el-button>
        <el-button type="primary" @click="submitAudit">确认审核</el-button>
      </div>
    </el-dialog>

  </div>
</template>

<style>
.page {
  display: flex;
  justify-content: center;
  align-items: center;
  font-size: 13px;
  color: #656565;
  margin-top: 20px;
  padding-bottom: 20px;
}
.el-pagination {
  text-align: center;
  padding: 0;
}
.el-dialog__header {
  display:flex;justify-content:space-between;align-items:center;padding:10px;background-color:#993333;border-bottom:1px solid #ccc;
}
.el-dialog__header > * {margin-right:10px;color:#fff;}
.el-dialog__title {font-size:18px;font-weight:bold;}
.headerBg {
  background: #993333!important;
  color: #ffffff!important;
}
</style>