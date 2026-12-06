<template>
  <el-container class="layout">
    <el-aside width="220px" class="aside">
      <div class="logo">
        <span class="logo-mark">志</span>
        <div class="logo-text">
          <strong>社区志愿平台</strong>
          <small>社区公共服务</small>
        </div>
      </div>
      <el-menu
        :default-active="activeMenu"
        router
        class="menu"
        background-color="#17322b"
        text-color="#cfe3dc"
        active-text-color="#7fe0bf"
      >
        <el-menu-item index="/home">
          <el-icon><HomeFilled /></el-icon>
          <span>首页</span>
        </el-menu-item>
        <el-menu-item index="/community">
          <el-icon><OfficeBuilding /></el-icon>
          <span>社区管理</span>
        </el-menu-item>
      </el-menu>
    </el-aside>

    <el-container>
      <el-header class="header">
        <div class="header-title">{{ route.meta.title || '' }}</div>
        <div class="header-user">
          <span>{{ userStore.userInfo?.realName || userStore.userInfo?.username || '用户' }}</span>
          <el-tag size="small" type="success">{{ roleLabel }}</el-tag>
          <el-button link type="danger" @click="handleLogout">退出登录</el-button>
        </div>
      </el-header>
      <el-main class="main">
        <router-view />
      </el-main>
    </el-container>
  </el-container>
</template>

<script setup>
import { computed } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { HomeFilled, OfficeBuilding } from '@element-plus/icons-vue'
import { useUserStore } from '@/stores/user'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()

const activeMenu = computed(() => route.path)

const roleLabels = {
  ADMIN: '管理员',
  COMMUNITY: '社区管理员',
  VOLUNTEER: '志愿者'
}
const roleLabel = computed(() => roleLabels[userStore.userInfo?.role] || '用户')

function handleLogout() {
  userStore.logout()
  router.replace('/login')
}
</script>

<style scoped>
.layout {
  height: 100vh;
}

.aside {
  display: flex;
  flex-direction: column;
  background: #17322b;
}

.logo {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 22px 20px;
  color: #ffffff;
}

.logo-mark {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 40px;
  height: 40px;
  font-size: 18px;
  font-weight: 700;
  background: linear-gradient(135deg, #2f9e7d, #55c6a2);
  border-radius: 10px;
}

.logo-text {
  display: flex;
  flex-direction: column;
  line-height: 1.4;
}

.logo-text strong {
  font-size: 15px;
}

.logo-text small {
  font-size: 11px;
  color: #8fb3a8;
}

.menu {
  flex: 1;
  border-right: none;
}

.header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  background: #ffffff;
  border-bottom: 1px solid #e8eeec;
}

.header-title {
  font-size: 18px;
  font-weight: 600;
  color: #1f2d2a;
}

.header-user {
  display: flex;
  align-items: center;
  gap: 12px;
  font-size: 14px;
  color: #5d6f6a;
}

.main {
  padding: 20px 24px;
  overflow-y: auto;
  background: #f5f7fa;
}
</style>
