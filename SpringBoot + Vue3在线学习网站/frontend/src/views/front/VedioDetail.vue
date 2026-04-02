<template>
  <div class="detail-page">
    <div class="content-container-wrapper">
      <div class="bilibili-layout">
        <div class="left-main">
          <div class="content-container">
            <div class="breadcrumb">
              <span>当前位置：<router-link to="/front/home">首页</router-link> > {{ state.data.name }}</span>
            </div>

            <div class="detail-content">
              <div class="detail-left">
                <img :src="state.data.img" class="detail-image" />
              </div>
              <div class="detail-right">
                <div class="detail-title">{{ state.data.name }}</div>
                <div class="detail-info-item">播放量：{{ state.data.views }}</div>
                <div class="detail-info-item">时间：{{ state.data.createTime }}</div>
                <div class="detail-info-item">作者：{{ state.userOptions.find(v => v.id === state.data.userId)?.name || '' }}</div>
                <div class="detail-info-item">分类：{{ state.categoryOptions.find(v => v.id === state.data.categoryId)?.name || '' }}</div>
                <div class="action-buttons">
                  <el-button @click="addCollect" v-if="!state.collectStatus" type="primary"><el-icon><Star /></el-icon>收藏</el-button>
                  <el-button @click="deleteCollect" v-if="state.collectStatus" type="info"><el-icon><StarFilled /></el-icon>取消</el-button>
                  <el-button @click="addFollow(state.data.userId)" v-if="!state.followStatus" type="primary"><el-icon><Plus /></el-icon>关注</el-button>
                  <el-button @click="deleteFollow(state.data.userId)" v-if="state.followStatus" type="info"><el-icon><Check /></el-icon>已关注</el-button>
                </div>
              </div>
            </div>

            <div v-if="episodeList.length" class="episode-section">
              <h3>🎬 合集剧集</h3>
              <div class="episode-list">
                <div
                    v-for="(item, idx) in episodeList"
                    :key="item.id"
                    class="episode-item"
                    :class="{ active: currentPlayId === item.id }"
                    @click="switchEpisode(item)"
                >
                  第{{ idx + 1 }}集：{{ item.name }}
                </div>
              </div>
            </div>

            <el-tabs v-model="state.activeVedioTab" class="video-tabs">
              <el-tab-pane label="播放" name="vedio">
                <video
                    ref="videoRef"
                    class="vue-video"
                    :src="currentPlayUrl"
                    controls
                    width="100%"
                    @play="startReport"
                    @pause="stopReport"
                    @ended="onEnded"
                />
              </el-tab-pane>
            </el-tabs>

            <el-tabs v-model="state.activeTab" class="content-tabs">
              <el-tab-pane label="教材" name="content">
                <div class="markdown-body" v-html="state.data.content"></div>
              </el-tab-pane>
              <el-tab-pane label="评论" name="comments">
                <div class="comments-container">
                  <div v-for="item in state.comments" :key="item.id" class="comment-item">
                    <div class="comment-header">
                      <img v-if="item.user" class="user-avatar" :src="item.user.avatar" />
                      <span v-if="item.user" class="user-name">{{ item.user.name }}</span>
                    </div>
                    <div class="comment-content">{{ item.content }}</div>
                    <div class="comment-footer">
                      <el-button type="danger" link v-if="item.userId === user.id" @click="del(item.id)">删除</el-button>
                    </div>
                  </div>
                  <div class="comment-input">
                    <el-input placeholder="文明发言" @click="handleComment"></el-input>
                  </div>
                </div>
              </el-tab-pane>
            </el-tabs>
          </div>
        </div>

        <div class="right-recommend">
          <div class="recommend-card">
            <h3 class="recommend-title">推荐视频</h3>
            <div v-for="item in recommendList" :key="item.id" class="video-item" @click="switchVideo(item.id)">
              <div class="video-cover"><img :src="item.img" /></div>
              <div class="video-info">{{ item.name }}</div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <el-dialog v-model="dialogFormVisible" title="评论" width="30%">
      <el-form :model="state.form" label-width="50px">
        <el-form-item label="评分"><el-rate v-model="state.form.score" /></el-form-item>
        <el-form-item label="内容"><el-input type="textarea" rows="5" v-model="state.form.content" /></el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="dialogFormVisible = false">取消</el-button>
        <el-button type="primary" @click="save">提交</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import router from "@/router";
import request from "@/utils/request";
import { ElMessage } from "element-plus";
import { onMounted, reactive, ref, onUnmounted } from "vue";
import { useUserStore } from "@/stores/user";
import { Star, StarFilled, Plus, Check } from "@element-plus/icons-vue";

const userStore = useUserStore;
const user = userStore.getUser;
const id = router.currentRoute.value.query.id;

const videoRef = ref(null);
const timer = ref(null);
const lastTime = ref(0);

const state = reactive({
  data: {},
  activeTab: "content",
  activeVedioTab: "vedio",
  form: {},
  collectStatus: false,
  followStatus: false,
  userOptions: [],
  categoryOptions: [],
  comments: []
});

const recommendList = ref([]);
const episodeList = ref([]);
const currentPlayId = ref(null);
const currentPlayUrl = ref("");
const dialogFormVisible = ref(false);

const load = async () => {
  const res = await request.get("/front/vedio/" + id);
  state.data = res.data;
  currentPlayId.value = res.data.id;
  currentPlayUrl.value = res.data.vedio;
};

const switchEpisode = (item) => {
  currentPlayId.value = item.id;
  currentPlayUrl.value = item.vedio;
  lastTime.value = 0;
};

const autoPlayNext = () => {
  const index = episodeList.value.findIndex(i => i.id === currentPlayId.value);
  if (index + 1 < episodeList.value.length) {
    switchEpisode(episodeList.value[index + 1]);
  }
};

const loadRecommendVideo = async () => {
  const res = await request.get("/front/vedio/list");
  recommendList.value = res.data;
};

const switchVideo = (itemId) => {
  router.push({ path: "/front/vedio-detail", query: { id: itemId } });
};

const loadComments = async () => {
  const res = await request.get("/front/comments/tree?vedioId=" + id);
  state.comments = res.data;
};

const handleComment = () => {
  if (!user.id) { ElMessage.error("请先登录"); return; }
  dialogFormVisible.value = true;
  state.form = {};
};

const save = async () => {
  state.form.vedioId = id;
  state.form.userId = user.id;
  await request.post("/front/comments/update", state.form);
  ElMessage.success("评论成功");
  dialogFormVisible.value = false;
  loadComments();
};

const del = async (cid) => {
  await request.delete("/front/comments/" + cid);
  ElMessage.success("删除成功");
  loadComments();
};

const checkCollect = async () => {
  if (user.id) {
    const res = await request.get("/front/collect/collect/" + id + "/" + user.id);
    state.collectStatus = res.data;
  }
};

const addCollect = async () => {
  if (!user.id) return ElMessage.error("请登录");
  await request.post("/front/collect/update", { userId: user.id, vedioId: id });
  ElMessage.success("收藏成功");
  checkCollect();
};

const deleteCollect = async () => {
  if (!user.id) return;
  await request.delete("/collect/" + id + "/" + user.id);
  ElMessage.success("已取消");
  checkCollect();
};

const checkFollow = async (fid) => {
  if (user.id) {
    const res = await request.get("/front/follow/follow/" + fid + "/" + user.id);
    state.followStatus = res.data;
  }
};

const addFollow = async (fid) => {
  if (!user.id) return;
  await request.post("/front/follow/update", { userId:user.id, followId:fid });
  checkFollow(fid);
};

const deleteFollow = async (fid) => {
  if (!user.id) return;
  await request.delete("/follow/" + fid + "/" + user.id);
  checkFollow(fid);
};

// 上报核心：已修复 vedioId → videoId
const startReport = () => {
  if (!user.id) return;
  stopReport();
  timer.value = setInterval(() => {
    if (!videoRef.value) return;
    const current = videoRef.value.currentTime;
    if (current - lastTime.value >= 5) {
      request.post("/play/log", {
        videoId: currentPlayId.value,
        playDuration: Math.floor(current),
        totalDuration: Math.floor(videoRef.value.duration || 0),
        finishStatus: 0
      }).then(() => {
        console.log("✅ 学习记录上报成功");
      }).catch(err => {
        console.error("❌ 上报失败：", err);
      });
      lastTime.value = current;
    }
  }, 5000);
};

const stopReport = () => {
  if (timer.value) clearInterval(timer.value);
};

const onEnded = () => {
  stopReport();
  // 看完标记为完成
  if(videoRef.value){
    request.post("/play/log", {
      videoId: currentPlayId.value,
      playDuration: Math.floor(videoRef.value.currentTime),
      totalDuration: Math.floor(videoRef.value.duration || 0),
      finishStatus: 1
    });
  }
  autoPlayNext();
};

onUnmounted(() => {
  stopReport();
});

request.get("/front/user/list").then(res => state.userOptions = res.data);
request.get("/front/category/list").then(res => state.categoryOptions = res.data);

onMounted(async () => {
  await load();
  await loadRecommendVideo();
  await loadComments();
  await checkCollect();
  checkFollow(state.data.userId);
});
</script>

<style scoped>
.detail-page { width: 100%; background: #f8fafc; }
.content-container-wrapper { max-width: 1400px; margin: 0 auto; padding: 20px; }
.bilibili-layout { display: flex; gap: 20px; }
.left-main { flex: 1; }
.right-recommend { width: 320px; }
.content-container { background: #fff; border-radius: 8px; padding: 20px; margin-bottom: 20px; }
.breadcrumb { margin-bottom: 15px; color: #64748b; }
.detail-content { display: flex; margin-bottom: 20px; }
.detail-left { width: 48%; margin-right: 2%; }
.detail-image { width: 100%; height: 420px; object-fit: cover; border-radius: 8px; }
.detail-right { width: 50%; padding: 20px; background: #f8fafc; border-radius: 8px; }
.detail-title { font-size: 28px; font-weight: bold; color: #1e3a8a; margin-bottom: 20px; }
.detail-info-item { margin-bottom: 10px; font-size: 16px; }
.action-buttons { display: flex; gap: 10px; margin-top: 20px; }
.episode-section { padding: 12px; background: #f9fafb; border-radius: 8px; margin-bottom: 20px; }
.episode-list { display: flex; flex-wrap: wrap; gap: 10px; margin-top: 10px; }
.episode-item { padding: 8px 14px; background: #fff; border: 1px solid #e2e8f0; border-radius: 6px; cursor: pointer; }
.episode-item.active { background: #1e3a8a; color: #fff; }
.vue-video { width: 100%; border-radius: 8px; background:#000; }
.recommend-card { background: #fff; border-radius: 8px; padding: 15px; }
.video-item { display: flex; gap: 10px; margin-bottom: 10px; cursor: pointer; }
.video-cover { width: 120px; height: 70px; }
.video-cover img { width: 100%; height: 100%; object-fit: cover; }
.comment-item { padding: 10px; border-bottom: 1px solid #eee; }
.user-avatar { width: 40px; height: 42px; border-radius: 50%; }
</style>