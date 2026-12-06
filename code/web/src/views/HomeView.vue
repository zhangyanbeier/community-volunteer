<template>
  <div class="home-page">
    <header class="home-header">
      <div class="header-left">
        <div class="brand-mark">志</div>
        <div>
          <h1>社区志愿活动组织平台</h1>
          <p>欢迎回来，{{ userStore.userInfo?.realName || userStore.userInfo?.username || '志愿者' }}</p>
        </div>
      </div>
      <el-button plain @click="handleLogout">退出登录</el-button>
    </header>

    <main class="home-main">
      <section class="stat-grid">
        <div v-for="item in stats" :key="item.label" class="stat-card">
          <span class="stat-label">{{ item.label }}</span>
          <strong class="stat-value">{{ item.value }}</strong>
          <span class="stat-desc">{{ item.desc }}</span>
        </div>
      </section>

      <section class="panel">
        <div class="panel-head">
          <h2>近 7 天活动报名趋势</h2>
          <span class="panel-tip">示例数据，接入统计接口后替换</span>
        </div>
        <div ref="chartRef" class="chart"></div>
      </section>

      <section class="panel">
        <div class="panel-head">
          <h2>功能模块</h2>
          <span class="panel-tip">按模块逐步接入</span>
        </div>
        <div class="module-grid">
          <div v-for="module in modules" :key="module.name" class="module-card">
            <h3>{{ module.name }}</h3>
            <p>{{ module.desc }}</p>
          </div>
        </div>
      </section>
    </main>
  </div>
</template>

<script setup>
import { onBeforeUnmount, onMounted, ref } from 'vue'
import { useRouter } from 'vue-router'
import * as echarts from 'echarts'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const userStore = useUserStore()

const chartRef = ref()
let chart = null

const stats = [
  { label: '志愿者总数', value: '0', desc: '待接入用户模块' },
  { label: '进行中活动', value: '0', desc: '待接入活动模块' },
  { label: '累计志愿时长', value: '0 h', desc: '待接入时长模块' }
]

const modules = [
  { name: '登录鉴权', desc: '账号登录、JWT 签发与角色权限' },
  { name: '社区管理', desc: '社区信息维护与管理员分配' },
  { name: '活动管理', desc: '活动发布、审核、报名与签到' },
  { name: '时长统计', desc: '志愿时长认定与积分统计' },
  { name: '公告管理', desc: '社区公告发布与展示' },
  { name: '数据看板', desc: '活动与志愿者数据可视化' }
]

function renderChart() {
  chart = echarts.init(chartRef.value)
  chart.setOption({
    tooltip: { trigger: 'axis' },
    grid: { left: 40, right: 20, top: 30, bottom: 30 },
    xAxis: {
      type: 'category',
      data: ['周一', '周二', '周三', '周四', '周五', '周六', '周日'],
      axisLine: { lineStyle: { color: '#c8d4d0' } }
    },
    yAxis: {
      type: 'value',
      splitLine: { lineStyle: { color: '#eef2f0' } }
    },
    series: [
      {
        name: '报名人数',
        type: 'line',
        smooth: true,
        symbolSize: 8,
        data: [0, 0, 0, 0, 0, 0, 0],
        lineStyle: { width: 3, color: '#2f9e7d' },
        itemStyle: { color: '#2f9e7d' },
        areaStyle: {
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            { offset: 0, color: 'rgba(47, 158, 125, 0.28)' },
            { offset: 1, color: 'rgba(47, 158, 125, 0.02)' }
          ])
        }
      }
    ]
  })
}

function handleLogout() {
  userStore.logout()
  router.replace('/login')
}

onMounted(() => {
  renderChart()
  window.addEventListener('resize', () => chart && chart.resize())
})

onBeforeUnmount(() => {
  if (chart) {
    chart.dispose()
    chart = null
  }
})
</script>

<style scoped>
.home-page {
  min-height: 100%;
  padding-bottom: 40px;
  background: #f5f7fa;
}

.home-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 18px 40px;
  background: #ffffff;
  border-bottom: 1px solid #e8eeec;
}

.header-left {
  display: flex;
  align-items: center;
  gap: 14px;
}

.brand-mark {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 44px;
  height: 44px;
  font-size: 20px;
  font-weight: 700;
  color: #ffffff;
  background: linear-gradient(135deg, #1d6f5f, #3ba07f);
  border-radius: 12px;
}

.home-header h1 {
  margin: 0 0 4px;
  font-size: 18px;
}

.home-header p {
  margin: 0;
  font-size: 13px;
  color: #8a9a96;
}

.home-main {
  display: flex;
  flex-direction: column;
  gap: 20px;
  max-width: 1180px;
  padding: 24px 40px 0;
  margin: 0 auto;
}

.stat-grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 20px;
}

.stat-card {
  display: flex;
  flex-direction: column;
  gap: 8px;
  padding: 22px 24px;
  background: #ffffff;
  border-radius: 12px;
  box-shadow: 0 6px 20px rgba(31, 45, 42, 0.05);
}

.stat-label {
  font-size: 14px;
  color: #7d8f8a;
}

.stat-value {
  font-size: 30px;
  color: #1d6f5f;
}

.stat-desc {
  font-size: 12px;
  color: #a8b3b0;
}

.panel {
  padding: 22px 24px;
  background: #ffffff;
  border-radius: 12px;
  box-shadow: 0 6px 20px rgba(31, 45, 42, 0.05);
}

.panel-head {
  display: flex;
  align-items: baseline;
  justify-content: space-between;
  margin-bottom: 16px;
}

.panel-head h2 {
  margin: 0;
  font-size: 16px;
}

.panel-tip {
  font-size: 12px;
  color: #a8b3b0;
}

.chart {
  height: 280px;
}

.module-grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 14px;
}

.module-card {
  padding: 16px;
  background: #f7faf9;
  border: 1px solid #e8eeec;
  border-radius: 10px;
}

.module-card h3 {
  margin: 0 0 6px;
  font-size: 15px;
  color: #1f2d2a;
}

.module-card p {
  margin: 0;
  font-size: 12px;
  line-height: 1.6;
  color: #8a9a96;
}
</style>
