<script setup>
import { onMounted, reactive, ref, watch } from "vue";
import { User, Lock } from "@element-plus/icons-vue";
import request from "@/utils/request";
import { ElMessage } from "element-plus";
import { useUserStore } from "@/stores/user";
import router, { setRoutes } from "@/router";
import SIdentify from "../components/Sidentify.vue";
import config from "../../config";

// 图形验证码
let identifyCodes = "1234567890";
let identifyCode = ref("");
const failCount = ref(0);
const randomNum = (min, max) => {
  return Math.floor(Math.random() * (max - min) + min);
};
const makeCode = (o, l) => {
  for (let i = 0; i < l; i++) {
    identifyCode.value += o[randomNum(0, o.length)];
  }
};
const refreshCode = () => {
  identifyCode.value = "";
  makeCode(identifyCodes, 4);
};
// 生成验证码
onMounted(() => {
  identifyCode.value = "";
  makeCode(identifyCodes, 4);
});

const loginData = reactive({});
const rules = reactive({
  username: [{ required: true, message: "请输入账号", trigger: "blur" }],
  password: [
    { required: true, message: "请输入密码", trigger: "blur" },
    { min: 3, max: 20, message: "密码长度在3-20位之间", trigger: "blur" },
  ],
});
const ruleFormRef = ref();
const login = () => {
  ruleFormRef.value.validate((valid) => {
    if (valid) {
      // 失败3次触发验证码
      if (failCount.value >= 3 && loginData.code !== identifyCode.value) {
        ElMessage.warning("验证码错误");
        return;
      }
      // 发送表单数据给后台
      request.post("/login", loginData).then((res) => {
        if (res.code === "200") {
          if (res.data.user.role === "ADMIN") {
            router.push("/"); // 后台的首页
          } else if (res.data.user.role === "member") {
            router.push("/front");
          }
          ElMessage.success("登录成功");
          const userStore = useUserStore();
          userStore.setManagerInfo(res.data);
        } else {
          ElMessage.error(res.msg);
          failCount.value++; // 失败次数加1
        }
      });
    }
  });
};
</script>

<template>
  <div class="wrapper">
    <div class="login-container">
      <div class="login-header">
        <h1>{{ config.projectName }}</h1>
      </div>
      <el-form
        ref="ruleFormRef"
        :model="loginData"
        :rules="rules"
        size="large"
        status-icon
        class="login-form"
      >
        <el-form-item prop="username">
          <el-input
            size="large"
            placeholder="请输入用户名"
            v-model="loginData.username"
          >
            <template #prefix>
              <el-icon><User /></el-icon>
            </template>
          </el-input>
        </el-form-item>
        <el-form-item prop="password">
          <el-input
            size="large"
            placeholder="请输入密码"
            show-password
            v-model="loginData.password"
          >
            <template #prefix>
              <el-icon><Lock /></el-icon>
            </template>
          </el-input>
        </el-form-item>
        <div class="captcha-container" v-if="failCount >= 3">
          <div class="captcha-input">
            <el-input v-model="loginData.code" placeholder="验证码"></el-input>
          </div>
          <div class="captcha-code" @click="refreshCode">
            <SIdentify :identifyCode="identifyCode" />
          </div>
        </div>
        <div class="button-group">
          <el-button type="primary" class="action-btn" @click="login"
            >登录</el-button
          >
          <el-button
            type="info"
            class="action-btn"
            @click="router.push('/register-member')"
            >用户注册</el-button
          >
        </div>
      </el-form>
      <div class="login-footer">
        <a class="home-link" href="/front/home">进入前台</a>
      </div>
    </div>
  </div>
</template>

<style scoped>
.wrapper {
  height: 100vh;
  display: flex;
  justify-content: center;
  align-items: center;
  background-color: #f8fafc;
}

.login-container {
  width: 400px;
  padding: 30px;
  border-radius: 8px;
  background-color: #ffffff;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.login-header {
  text-align: center;
  margin-bottom: 24px;
}

.login-header h1 {
  font-size: 24px;
  color: #1e3a8a;
  margin-bottom: 8px;
}

.login-header p {
  font-size: 16px;
  color: #64748b;
  margin: 0;
}

.login-form {
  margin-top: 20px;
}

.captcha-container {
  display: flex;
  margin: 15px 0;
  gap: 10px;
}

.captcha-input {
  flex: 1;
}

.captcha-code {
  cursor: pointer;
}

.button-group {
  display: flex;
  flex-direction: column;
  gap: 12px;
  margin-top: 24px;
}

.action-btn {
  width: 100%;
  height: 40px;
  border-radius: 4px;
  font-size: 16px;
}

.el-button.el-button--primary.action-btn {
  background-color: #1e3a8a;
  border-color: #1e3a8a;
}

.el-button.el-button--primary.action-btn:hover {
  background-color: #1e40af;
  border-color: #1e40af;
}

.login-footer {
  text-align: center;
  margin-top: 20px;
}

.home-link {
  text-decoration: none;
  color: #3b82f6;
  font-size: 14px;
  transition: color 0.3s;
}

.home-link:hover {
  color: #1e3a8a;
  text-decoration: underline;
}

:deep(.el-button) {
  margin-left: 0;
}
</style>
