<template>
  <div class="not-found">
    <h1>404</h1>
    <p>页面不存在或已被移动</p>
    <el-button type="primary" @click="router.replace('/home')">返回首页</el-button>
  </div>
</template>

<script setup>
import { useRouter } from 'vue-router'

const router = useRouter()
</script>

<style scoped>
.not-found {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  height: 100%;
  gap: 12px;
}

.not-found h1 {
  margin: 0;
  font-size: 72px;
  color: #2f9e7d;
}

.not-found p {
  margin: 0 0 8px;
  color: #8a9a96;
}
</style>
