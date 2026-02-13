<template>
  <div class="dashboard-container">
    <!-- 统计卡片 -->
    <div class="stats-cards">
      <el-row :gutter="20">
        <el-col :xs="12" :sm="12" :md="6" :lg="6" :xl="6">
          <el-card shadow="hover" class="stats-card">
            <div class="stats-content">
              <div class="stats-info">
                <div class="stats-title">场地总数</div>
                <div class="stats-value">{{ venueCount }}</div>
              </div>
              <div class="stats-icon venue-icon">
                <el-icon><Building /></el-icon>
              </div>
            </div>
          </el-card>
        </el-col>
        <el-col :xs="12" :sm="12" :md="6" :lg="6" :xl="6">
          <el-card shadow="hover" class="stats-card">
            <div class="stats-content">
              <div class="stats-info">
                <div class="stats-title">今日预约</div>
                <div class="stats-value">{{ todayBookingCount }}</div>
              </div>
              <div class="stats-icon booking-icon">
                <el-icon><Calendar /></el-icon>
              </div>
            </div>
          </el-card>
        </el-col>
        <el-col :xs="12" :sm="12" :md="6" :lg="6" :xl="6">
          <el-card shadow="hover" class="stats-card">
            <div class="stats-content">
              <div class="stats-info">
                <div class="stats-title">待审核</div>
                <div class="stats-value">{{ pendingCount }}</div>
              </div>
              <div class="stats-icon pending-icon">
                <el-icon><Timer /></el-icon>
              </div>
            </div>
          </el-card>
        </el-col>
        <el-col :xs="12" :sm="12" :md="6" :lg="6" :xl="6">
          <el-card shadow="hover" class="stats-card">
            <div class="stats-content">
              <div class="stats-info">
                <div class="stats-title">用户总数</div>
                <div class="stats-value">{{ userCount }}</div>
              </div>
              <div class="stats-icon user-icon">
                <el-icon><User /></el-icon>
              </div>
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <!-- 图表区域 -->
    <div class="charts-container">
      <el-row :gutter="20">
        <el-col :xs="24" :sm="24" :md="12" :lg="12" :xl="12">
          <el-card shadow="hover" class="chart-card">
            <template #header>
              <div class="card-header">
                <span>场地使用率</span>
                <el-select v-model="usageChartType" class="chart-type-select" size="small">
                  <el-option label="按日" value="day" />
                  <el-option label="按周" value="week" />
                  <el-option label="按月" value="month" />
                </el-select>
              </div>
            </template>
            <div class="chart-content">
              <canvas ref="usageChartRef" height="300"></canvas>
            </div>
          </el-card>
        </el-col>
        <el-col :xs="24" :sm="24" :md="12" :lg="12" :xl="12">
          <el-card shadow="hover" class="chart-card">
            <template #header>
              <div class="card-header">
                <span>预约类型分布</span>
              </div>
            </template>
            <div class="chart-content">
              <canvas ref="typeChartRef" height="300"></canvas>
            </div>
          </el-card>
        </el-col>
      </el-row>
    </div>

    <!-- 最近预约 -->
    <div class="recent-bookings">
      <el-card shadow="hover">
        <template #header>
          <div class="card-header">
            <span>最近预约</span>
            <el-button type="primary" link :underline="false" @click="goToBookings">查看全部</el-button>
          </div>
        </template>
        <el-table :data="recentBookings" stripe style="width: 100%">
          <el-table-column prop="venueName" label="场地名称" min-width="120" />
          <el-table-column prop="userName" label="预约人" min-width="100" />
          <el-table-column prop="bookingDate" label="预约日期" min-width="120">
            <template #default="scope">
              {{ formatDate(scope.row.bookingDate) }}
            </template>
          </el-table-column>
          <el-table-column prop="startTime" label="开始时间" min-width="100" />
          <el-table-column prop="endTime" label="结束时间" min-width="100" />
          <el-table-column prop="purpose" label="预约用途" min-width="150" show-overflow-tooltip />
          <el-table-column prop="status" label="状态" min-width="100">
            <template #default="scope">
              <el-tag :type="getStatusType(scope.row.status)" size="small">
                {{ getStatusText(scope.row.status) }}
              </el-tag>
            </template>
          </el-table-column>
        </el-table>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, nextTick } from 'vue'
import { useRouter } from 'vue-router'
import { Building, Calendar, Timer, User } from '@element-plus/icons-vue'
import * as echarts from 'echarts'
import dayjs from 'dayjs'
import { getDashboardStats, getRecentBookings } from '@/api/dashboard'

// 路由实例
const router = useRouter()

// 统计数据
const venueCount = ref(0)
const todayBookingCount = ref(0)
const pendingCount = ref(0)
const userCount = ref(0)

// 图表引用
const usageChartRef = ref()
const typeChartRef = ref()

// 图表实例
let usageChart = null
let typeChart = null

// 图表类型
const usageChartType = ref('day')

// 最近预约
const recentBookings = ref([])

// 格式化日期
const formatDate = (date) => {
  return dayjs(date).format('YYYY-MM-DD')
}

// 获取状态类型
const getStatusType = (status) => {
  const typeMap = {
    0: 'warning',
    1: 'success',
    2: 'danger',
    3: 'info'
  }
  return typeMap[status] || 'info'
}

// 获取状态文本
const getStatusText = (status) => {
  const textMap = {
    0: '待审核',
    1: '已通过',
    2: '已拒绝',
    3: '已取消'
  }
  return textMap[status] || '未知'
}

// 跳转到预约管理页面
const goToBookings = () => {
  router.push('/bookings')
}

// 初始化场地使用率图表
const initUsageChart = () => {
  if (usageChart) {
    usageChart.dispose()
  }
  usageChart = echarts.init(usageChartRef.value)
  
  const option = {
    tooltip: {
      trigger: 'axis',
      axisPointer: {
        type: 'shadow'
      }
    },
    legend: {
      data: ['使用率']
    },
    grid: {
      left: '3%',
      right: '4%',
      bottom: '3%',
      containLabel: true
    },
    xAxis: {
      type: 'category',
      data: ['08:00', '09:00', '10:00', '11:00', '12:00', '13:00', '14:00', '15:00', '16:00', '17:00', '18:00', '19:00', '20:00']
    },
    yAxis: {
      type: 'value',
      name: '使用率(%)',
      max: 100
    },
    series: [
      {
        name: '使用率',
        type: 'line',
        smooth: true,
        data: [10, 30, 45, 60, 35, 25, 40, 55, 70, 65, 50, 30, 15],
        itemStyle: {
          color: '#409EFF'
        },
        areaStyle: {
          color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
            {
              offset: 0,
              color: 'rgba(64, 158, 255, 0.5)'
            },
            {
              offset: 1,
              color: 'rgba(64, 158, 255, 0.1)'
            }
          ])
        }
      }
    ]
  }
  
  usageChart.setOption(option)
  
  // 监听窗口大小变化
  window.addEventListener('resize', () => {
    usageChart.resize()
  })
}

// 初始化预约类型分布图表
const initTypeChart = () => {
  if (typeChart) {
    typeChart.dispose()
  }
  typeChart = echarts.init(typeChartRef.value)
  
  const option = {
    tooltip: {
      trigger: 'item',
      formatter: '{a} <br/>{b}: {c} ({d}%)'
    },
    legend: {
      orient: 'vertical',
      left: 10,
      data: ['会议室', '活动室', '体育馆', '教室', '报告厅']
    },
    series: [
      {
        name: '预约类型',
        type: 'pie',
        radius: ['40%', '70%'],
        avoidLabelOverlap: false,
        itemStyle: {
          borderRadius: 10,
          borderColor: '#fff',
          borderWidth: 2
        },
        label: {
          show: false,
          position: 'center'
        },
        emphasis: {
          label: {
            show: true,
            fontSize: '18',
            fontWeight: 'bold'
          }
        },
        labelLine: {
          show: false
        },
        data: [
          { value: 35, name: '会议室' },
          { value: 25, name: '活动室' },
          { value: 15, name: '体育馆' },
          { value: 15, name: '教室' },
          { value: 10, name: '报告厅' }
        ]
      }
    ]
  }
  
  typeChart.setOption(option)
  
  // 监听窗口大小变化
  window.addEventListener('resize', () => {
    typeChart.resize()
  })
}

// 加载统计数据
const loadStats = async () => {
  try {
    const response = await getDashboardStats()
    const data = response.data
    venueCount.value = data.venueCount || 0
    todayBookingCount.value = data.todayBookingCount || 0
    pendingCount.value = data.pendingCount || 0
    userCount.value = data.userCount || 0
  } catch (error) {
    console.error('获取统计数据失败:', error)
  }
}

// 加载最近预约
const loadRecentBookings = async () => {
  try {
    const response = await getRecentBookings({ limit: 5 })
    recentBookings.value = response.data || []
  } catch (error) {
    console.error('获取最近预约失败:', error)
    recentBookings.value = []
  }
}

// 监听图表类型变化
usageChartType.value = 'day'
const handleChartTypeChange = () => {
  // 这里可以根据图表类型重新加载数据
  nextTick(() => {
    initUsageChart()
  })
}

// 页面加载时初始化
onMounted(async () => {
  // 加载统计数据
  await loadStats()
  // 加载最近预约
  await loadRecentBookings()
  // 初始化图表
  nextTick(() => {
    initUsageChart()
    initTypeChart()
  })
})
</script>

<style lang="scss" scoped>
.dashboard-container {
  .stats-cards {
    margin-bottom: 20px;
  }

  .stats-card {
    transition: transform 0.3s ease;

    &:hover {
      transform: translateY(-5px);
    }

    .stats-content {
      display: flex;
      align-items: center;
      justify-content: space-between;

      .stats-info {
        .stats-title {
          font-size: 14px;
          color: #606266;
          margin-bottom: 5px;
        }

        .stats-value {
          font-size: 24px;
          font-weight: 600;
          color: #303133;
        }
      }

      .stats-icon {
        width: 48px;
        height: 48px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 24px;
        color: #fff;

        &.venue-icon {
          background-color: #409EFF;
        }

        &.booking-icon {
          background-color: #67C23A;
        }

        &.pending-icon {
          background-color: #E6A23C;
        }

        &.user-icon {
          background-color: #909399;
        }
      }
    }
  }

  .charts-container {
    margin-bottom: 20px;
  }

  .chart-card {
    .card-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
    }

    .chart-content {
      width: 100%;
    }
  }

  .recent-bookings {
    .card-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
    }
  }
}
</style>