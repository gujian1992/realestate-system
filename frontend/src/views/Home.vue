<template>
  <div class="home-container">
    <!-- 主标题区域 -->
    <div class="hero-section">
      <div class="title-header">
        <h1 class="main-title">房地产市场的景气度分析系统</h1>
      </div>
      <p class="main-subtitle">STAY AHEAD IN INVESTMENT</p>
      <div class="hero-decoration"></div>
    </div>
    
    <!-- 功能卡片区域 -->
    <div class="cards-section">
      <div class="cards-grid">
        <!-- 检索卡片 -->
        <div class="feature-card search-card" @click="navigateTo('/data-search')">
          <div class="card-header">
            <div class="card-icon">
              <el-icon><Search /></el-icon>
            </div>
            <h3 class="card-title">检索</h3>
          </div>
          
          <div class="card-content">
            <div class="chart-container">
              <div ref="searchChartRef" class="chart"></div>
            </div>
            <div class="card-stats">
              <div class="stat-item">
                <span class="stat-label">总数据量</span>
                <span class="stat-value">{{ statistics.search?.totalProperties?.toLocaleString() || '15,847' }}</span>
              </div>
              <div class="stat-item">
                <span class="stat-label">月增长率</span>
                <span class="stat-value growth-positive">+{{ statistics.search?.monthlyGrowth || '5.2' }}%</span>
              </div>
            </div>
          </div>
        </div>
        
        <!-- 筛选卡片 -->
        <div class="feature-card filter-card" @click="navigateTo('/data-search')">
          <div class="card-header">
            <div class="card-icon">
              <el-icon><Filter /></el-icon>
            </div>
            <h3 class="card-title">筛选</h3>
          </div>
          
          <div class="card-content">
            <div class="chart-container">
              <div ref="filterChartRef" class="chart"></div>
            </div>
            <div class="card-stats">
              <div class="stat-item">
                <span class="stat-label">活跃筛选器</span>
                <span class="stat-value">{{ statistics.filter?.activeFilters || '8' }}</span>
              </div>
              <div class="stat-item">
                <span class="stat-label">占比</span>
                <span class="stat-value">{{ statistics.filter?.percentage || '5' }}%</span>
              </div>
            </div>
          </div>
        </div>
        
        <!-- 分析卡片 -->
        <div class="feature-card analysis-card" @click="navigateTo('/analysis')">
          <div class="card-header">
            <div class="card-icon">
              <el-icon><TrendCharts /></el-icon>
            </div>
            <h3 class="card-title">分析</h3>
          </div>
          
          <div class="card-content">
            <div class="chart-container">
              <div ref="analysisChartRef" class="chart"></div>
            </div>
            <div class="card-stats">
              <div class="stat-item">
                <span class="stat-label">分析报告</span>
                <span class="stat-value">{{ statistics.analysis?.totalReports || '156' }}</span>
              </div>
              <div class="stat-item">
                <span class="stat-label">本月新增</span>
                <span class="stat-value growth-positive">+{{ statistics.analysis?.percentage || '5' }}%</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
    
    <!-- 背景装饰 -->
    <div class="bg-decoration">
      <div class="decoration-lines"></div>
      <div class="decoration-dots"></div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, nextTick } from 'vue'
import { useRouter } from 'vue-router'
import * as echarts from 'echarts'
import { homeApi } from '@/api/home'

const router = useRouter()

// 图表引用
const searchChartRef = ref()
const filterChartRef = ref()
const analysisChartRef = ref()

// 统计数据
const statistics = ref({})

// 导航到指定页面
const navigateTo = (path) => {
  router.push(path)
}

// 获取统计数据
const fetchStatistics = async () => {
  try {
    const response = await homeApi.getStatistics()
    statistics.value = response
    
    // 数据获取后重新渲染图表
    await nextTick()
    initCharts()
  } catch (error) {
    console.error('获取统计数据失败:', error)
    // 使用默认数据
    statistics.value = {}
    initCharts()
  }
}

// 初始化图表
const initCharts = () => {
  initSearchChart()
  initFilterChart()
  initAnalysisChart()
}

// 初始化检索图表（折线图）
const initSearchChart = () => {
  if (!searchChartRef.value) return
  
  const chart = echarts.init(searchChartRef.value)
  const option = {
    grid: {
      top: '10%',
      left: '10%',
      right: '10%',
      bottom: '10%'
    },
    xAxis: {
      type: 'category',
      data: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul'],
      axisLine: { show: false },
      axisTick: { show: false },
      axisLabel: { 
        color: '#64748b',
        fontSize: 10
      }
    },
    yAxis: {
      type: 'value',
      show: false
    },
    series: [{
      data: statistics.value?.search?.trendData || [120, 132, 101, 134, 90, 230, 210],
      type: 'line',
      smooth: true,
      lineStyle: {
        color: '#3b82f6',
        width: 2
      },
      areaStyle: {
        color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
          { offset: 0, color: 'rgba(59, 130, 246, 0.3)' },
          { offset: 1, color: 'rgba(59, 130, 246, 0.05)' }
        ])
      },
      symbol: 'circle',
      symbolSize: 4,
      itemStyle: {
        color: '#3b82f6'
      }
    }]
  }
  
  chart.setOption(option)
  
  // 响应式调整
  window.addEventListener('resize', () => chart.resize())
}

// 初始化筛选图表（饼图）
const initFilterChart = () => {
  if (!filterChartRef.value) return
  
  const chart = echarts.init(filterChartRef.value)
  const option = {
    series: [{
      type: 'pie',
      radius: ['50%', '80%'],
      center: ['50%', '50%'],
      data: [
        { value: 45, name: '住宅', itemStyle: { color: '#3b82f6' } },
        { value: 25, name: '商业', itemStyle: { color: '#06b6d4' } },
        { value: 20, name: '工业', itemStyle: { color: '#10b981' } },
        { value: 10, name: '其他', itemStyle: { color: '#6366f1' } }
      ],
      label: { show: false },
      emphasis: {
        itemStyle: {
          shadowBlur: 10,
          shadowOffsetX: 0,
          shadowColor: 'rgba(0, 0, 0, 0.5)'
        }
      }
    }]
  }
  
  chart.setOption(option)
  
  // 响应式调整
  window.addEventListener('resize', () => chart.resize())
}

// 初始化分析图表（柱状图）
const initAnalysisChart = () => {
  if (!analysisChartRef.value) return
  
  const chart = echarts.init(analysisChartRef.value)
  const option = {
    grid: {
      top: '10%',
      left: '15%',
      right: '10%',
      bottom: '20%'
    },
    xAxis: {
      type: 'category',
      data: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
      axisLine: { show: false },
      axisTick: { show: false },
      axisLabel: { 
        color: '#64748b',
        fontSize: 10
      }
    },
    yAxis: {
      type: 'value',
      show: false
    },
    series: [{
      data: statistics.value?.analysis?.reportData || [89, 90, 94, 108, 115, 125, 140],
      type: 'bar',
      barWidth: '60%',
      itemStyle: {
        color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
          { offset: 0, color: '#3b82f6' },
          { offset: 1, color: '#1e40af' }
        ]),
        borderRadius: [2, 2, 0, 0]
      }
    }]
  }
  
  chart.setOption(option)
  
  // 响应式调整
  window.addEventListener('resize', () => chart.resize())
}

onMounted(() => {
  fetchStatistics()
})
</script>

<style scoped>
.home-container {
  position: relative;
  padding: 40px 0;
  overflow: hidden;
}

/* 主标题区域 */
.hero-section {
  text-align: center;
  margin-bottom: 60px;
  position: relative;
  z-index: 2;
}

/* 标题头部 - 标题居中，用户信息在右侧 */
.title-header {
  position: relative;
  display: flex;
  align-items: center;
  justify-content: center;
  margin-bottom: 12px;
  padding: 0 24px;
}

.main-title {
  font-size: 36px;
  font-weight: 700;
  color: var(--text-primary);
  margin: 0;
  background: var(--gradient-primary);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  animation: fadeInUp 0.8s ease-out;
  text-align: center;
}

.main-subtitle {
  font-size: 16px;
  color: var(--text-secondary);
  letter-spacing: 3px;
  opacity: 0.8;
  animation: fadeInUp 0.8s ease-out 0.2s both;
}

.hero-decoration {
  width: 100px;
  height: 3px;
  background: var(--gradient-primary);
  margin: 20px auto;
  border-radius: 2px;
  animation: fadeInUp 0.8s ease-out 0.4s both;
}

/* 功能卡片区域 */
.cards-section {
  position: relative;
  z-index: 2;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 24px;
}

.cards-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
  gap: 32px;
  justify-items: center;
}

/* 功能卡片 */
.feature-card {
  width: 100%;
  max-width: 380px;
  background: var(--card-bg);
  border: 1px solid var(--card-border);
  border-radius: 16px;
  padding: 24px;
  backdrop-filter: blur(20px);
  box-shadow: var(--shadow-lg);
  cursor: pointer;
  transition: all var(--transition-normal);
  animation: fadeInUp 0.8s ease-out;
}

.feature-card:hover {
  transform: translateY(-8px);
  box-shadow: var(--shadow-xl);
  border-color: var(--accent-blue);
}

.feature-card:nth-child(1) { animation-delay: 0.2s; }
.feature-card:nth-child(2) { animation-delay: 0.4s; }
.feature-card:nth-child(3) { animation-delay: 0.6s; }

/* 卡片头部 */
.card-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 20px;
}

.card-icon {
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: var(--gradient-primary);
  border-radius: 10px;
  color: white;
  font-size: 18px;
}

.card-title {
  font-size: 20px;
  font-weight: 600;
  color: var(--text-primary);
  margin: 0;
}

/* 卡片内容 */
.card-content {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.chart-container {
  height: 120px;
  border-radius: 8px;
  overflow: hidden;
}

.chart {
  width: 100%;
  height: 100%;
}

/* 卡片统计 */
.card-stats {
  display: flex;
  justify-content: space-between;
  gap: 16px;
}

.stat-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  text-align: center;
}

.stat-label {
  font-size: 12px;
  color: var(--text-secondary);
  margin-bottom: 4px;
}

.stat-value {
  font-size: 18px;
  font-weight: 600;
  color: var(--text-primary);
}

.growth-positive {
  color: var(--success-color);
}

/* 特定卡片样式 */
.search-card:hover {
  border-color: #3b82f6;
  box-shadow: 0 10px 25px rgba(59, 130, 246, 0.2);
}

.filter-card:hover {
  border-color: #06b6d4;
  box-shadow: 0 10px 25px rgba(6, 182, 212, 0.2);
}

.analysis-card:hover {
  border-color: #10b981;
  box-shadow: 0 10px 25px rgba(16, 185, 129, 0.2);
}

/* 背景装饰 */
.bg-decoration {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  pointer-events: none;
  z-index: 1;
}

.decoration-lines {
  position: absolute;
  width: 100%;
  height: 100%;
  background-image: 
    linear-gradient(90deg, rgba(59, 130, 246, 0.05) 1px, transparent 1px),
    linear-gradient(rgba(59, 130, 246, 0.05) 1px, transparent 1px);
  background-size: 60px 60px;
  animation: move-bg 30s linear infinite;
}

.decoration-dots {
  position: absolute;
  width: 100%;
  height: 100%;
  background-image: radial-gradient(circle, rgba(6, 182, 212, 0.2) 1px, transparent 1px);
  background-size: 40px 40px;
  animation: pulse-dots 6s ease-in-out infinite;
}

@keyframes move-bg {
  0% { transform: translate(0, 0); }
  100% { transform: translate(60px, 60px); }
}

@keyframes pulse-dots {
  0%, 100% { opacity: 0.2; }
  50% { opacity: 0.4; }
}

/* 响应式设计 */
@media (max-width: 1024px) {
  .cards-grid {
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 24px;
  }
  
  .main-title {
    font-size: 32px;
  }
  
  .title-header {
    padding: 0 16px;
  }
  
  .user-info {
    right: 16px;
  }
}

@media (max-width: 768px) {
  .home-container {
    padding: 24px 0;
  }
  
  .hero-section {
    margin-bottom: 40px;
  }
  
  .title-header {
    padding: 0 16px;
  }
  
  .main-title {
    font-size: 28px;
  }
  
  .user-info {
    right: 16px;
  }
  
  .main-subtitle {
    font-size: 14px;
    letter-spacing: 2px;
  }
  
  .cards-grid {
    grid-template-columns: 1fr;
    gap: 20px;
  }
  
  .feature-card {
    max-width: none;
  }
}

@media (max-width: 480px) {
  .cards-section {
    padding: 0 16px;
  }
  
  .main-title {
    font-size: 24px;
  }
  
  .feature-card {
    padding: 20px;
  }
  
  .card-stats {
    flex-direction: column;
    gap: 12px;
  }
  
  .stat-item {
    flex-direction: row;
    justify-content: space-between;
  }
}
</style>