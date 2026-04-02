<script setup>
import { reactive, ref } from "vue";
import { User, Lock, Message } from "@element-plus/icons-vue";
import request from "@/utils/request";
import { ElMessage } from "element-plus";
import router from "@/router";
import config from "../../config";

const loginData = reactive({});
const rules = reactive({
  username: [{ required: true, message: "请输入用户名", trigger: "blur" }],
  email: [{ required: true, message: "请输入邮箱", trigger: "blur" }],
  password: [
    { required: true, message: "请输入密码", trigger: "blur" },
    { min: 3, max: 20, message: "密码长度在3-20位之间", trigger: "blur" },
  ],
  confirmPassword: [
    { required: true, message: "请确认密码", trigger: "blur" },
    { min: 3, max: 20, message: "密码长度在3-20位之间", trigger: "blur" },
  ],
});
const ruleFormRef = ref();
const register = () => {
  ruleFormRef.value.validate((valid) => {
    if (valid) {
      if (loginData.password !== loginData.confirmPassword) {
        ElMessage.warning("两次密码不一致");
        return;
      }
      loginData.role = "member";
      // 发送表单数据给后台
      request.post("/register", loginData).then((res) => {
        if (res.code === "200") {
          ElMessage.success("注册成功");
          router.push("/login");
        } else {
          ElMessage.error(res.msg);
        }
      });
    }
  });
};
</script>

<template>
  <div class="wrapper">
    <div class="register-container">
      <div class="register-header">
        <h1>{{ config.projectName }}</h1>
        <p>常微分方程视频学习平台 - 用户注册</p>
      </div>
      <el-form
        ref="ruleFormRef"
        :model="loginData"
        :rules="rules"
        size="large"
        status-icon
        class="register-form"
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
        <el-form-item prop="email">
          <el-input
            size="large"
            placeholder="请输入邮箱"
            v-model="loginData.email"
          >
            <template #prefix>
              <el-icon><Message /></el-icon>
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
        <el-form-item prop="confirmPassword">
          <el-input
            size="large"
            placeholder="请确认密码"
            show-password
            v-model="loginData.confirmPassword"
          >
            <template #prefix>
              <el-icon><Lock /></el-icon>
            </template>
          </el-input>
        </el-form-item>
        <div class="button-group">
          <el-button type="primary" class="action-btn" @click="register"
            >注册</el-button
          >
          <el-button
            type="info"
            class="action-btn"
            @click="router.push('/login')"
            >返回登录</el-button
          >
        </div>
      </el-form>
      <div class="register-footer">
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

.register-container {
  width: 400px;
  padding: 30px;
  border-radius: 8px;
  background-color: #ffffff;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.register-header {
  text-align: center;
  margin-bottom: 24px;
}

.register-header h1 {
  font-size: 24px;
  color: #1e3a8a;
  margin-bottom: 8px;
}

.register-header p {
  font-size: 16px;
  color: #64748b;
  margin: 0;
}

.register-form {
  margin-top: 20px;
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

.register-footer {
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
