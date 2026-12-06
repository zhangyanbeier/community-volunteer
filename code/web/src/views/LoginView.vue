<template>
  <div class="login-page">
    <div class="login-card">
      <div class="login-brand">
        <div class="brand-mark">志</div>
        <h1>社区志愿活动组织平台</h1>
        <p>连接社区与志愿者，让每一次善意被看见</p>
      </div>

      <el-form
        ref="formRef"
        :model="form"
        :rules="rules"
        label-position="top"
        @keyup.enter="handleLogin"
      >
        <el-form-item label="账号" prop="username">
          <el-input v-model="form.username" placeholder="请输入账号" :prefix-icon="User" />
        </el-form-item>
        <el-form-item label="密码" prop="password">
          <el-input
            v-model="form.password"
            type="password"
            show-password
            placeholder="请输入密码"
            :prefix-icon="Lock"
          />
        </el-form-item>
        <el-button type="primary" class="login-btn" :loading="loading" @click="handleLogin">
          登 录
        </el-button>
      </el-form>

      <p class="login-tip">登录接口将在“登录鉴权”模块接入，当前为前端骨架页面</p>
    </div>
  </div>
</template>

<script setup>
import { reactive, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { Lock, User } from '@element-plus/icons-vue'
import request from '@/utils/request'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()

const formRef = ref()
const loading = ref(false)
const form = reactive({
  username: '',
  password: ''
})

const rules = {
  username: [{ required: true, message: '请输入账号', trigger: 'blur' }],
  password: [{ required: true, message: '请输入密码', trigger: 'blur' }]
}

async function handleLogin() {
  await formRef.value.validate()
  loading.value = true
  try {
    const res = await request.post('/auth/login', form)
    userStore.setLogin(res.data)
    ElMessage.success('登录成功')
    router.replace(route.query.redirect || '/home')
  } catch (error) {
    // 错误提示已由请求拦截器统一处理
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.login-page {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 100%;
  background: linear-gradient(135deg, #1d6f5f 0%, #3ba07f 45%, #d9f0e6 100%);
}

.login-card {
  width: 420px;
  padding: 40px 36px 28px;
  background: #ffffff;
  border-radius: 16px;
  box-shadow: 0 20px 60px rgba(15, 61, 50, 0.25);
}

.login-brand {
  margin-bottom: 28px;
  text-align: center;
}

.brand-mark {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 56px;
  height: 56px;
  margin-bottom: 14px;
  font-size: 26px;
  font-weight: 700;
  color: #ffffff;
  background: linear-gradient(135deg, #1d6f5f, #3ba07f);
  border-radius: 14px;
}

.login-brand h1 {
  margin: 0 0 8px;
  font-size: 22px;
  color: #1f2d2a;
}

.login-brand p {
  margin: 0;
  font-size: 13px;
  color: #8a9a96;
}

.login-btn {
  width: 100%;
  height: 44px;
  margin-top: 8px;
  font-size: 16px;
  letter-spacing: 2px;
}

.login-tip {
  margin: 20px 0 0;
  font-size: 12px;
  line-height: 1.6;
  color: #a8b3b0;
  text-align: center;
}
</style>
