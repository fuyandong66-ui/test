<template>
  <div class="layout-container">
    <!-- 侧边栏 -->
    <el-aside :width="isCollapse ? '64px' : '240px'" class="sidebar">
      <div class="sidebar-logo">
        <img src="@/assets/images/logo.png" alt="Logo" v-if="!isCollapse" />
        <img src="@/assets/images/logo-mini.png" alt="Logo" v-else />
        <span v-if="!isCollapse" class="logo-text">场地预约系统</span>
      </div>
      <el-menu
        :collapse="isCollapse"
        :default-active="activeMenu"
        class="sidebar-menu"
        background-color="#001529"
        text-color="#fff"
        active-text-color="#409EFF"
        router
      >
        <template v-for="menu in menuList" :key="menu.path">
          <el-menu-item v-if="!menu.children" :index="menu.path">
            <el-icon><component :is="menu.icon" /></el-icon>
            <template #title>{{ menu.title }}</template>
          </el-menu-item>
          <el-sub-menu v-else :index="menu.path">
            <template #title>
              <el-icon><component :is="menu.icon" /></el-icon>
              <span>{{ menu.title }}</span>
            </template>
            <el-menu-item
              v-for="subMenu in menu.children"
              :key="subMenu.path"
              :index="subMenu.path"
            >
              {{ subMenu.title }}
            </el-menu-item>
          </el-sub-menu>
        </template>
      </el-menu>
      <div class="sidebar-toggle" @click="toggleCollapse">
        <el-icon><ArrowLeft v-if="!isCollapse" /><ArrowRight v-else /></el-icon>
      </div>
    </el-aside>

    <!-- 主内容区 -->
    <el-container class="main-container">
      <!-- 顶部导航栏 -->
      <el-header class="header">
        <div class="header-left">
          <el-breadcrumb separator="/">
            <el-breadcrumb-item :to="{ path: '/' }">首页</el-breadcrumb-item>
            <el-breadcrumb-item v-for="(item, index) in breadcrumbList" :key="index">
              {{ item.title }}
            </el-breadcrumb-item>
          </el-breadcrumb>
        </div>
        <div class="header-right">
          <el-dropdown @command="handleDropdownCommand">
            <span class="user-dropdown">
              <el-avatar :size="32" :src="userInfo.avatar || defaultAvatar" />
              <span class="user-name">{{ userInfo.realName || userInfo.username }}</span>
              <el-icon><arrow-down /></el-icon>
            </span>
            <template #dropdown>
              <el-dropdown-menu>
                <el-dropdown-item command="profile">个人信息</el-dropdown-item>
                <el-dropdown-item command="password">修改密码</el-dropdown-item>
                <el-dropdown-item command="logout" divided>退出登录</el-dropdown-item>
              </el-dropdown-menu>
            </template>
          </el-dropdown>
        </div>
      </el-header>

      <!-- 内容区域 -->
      <el-main class="content">
        <router-view v-slot="{ Component }">
          <transition name="fade" mode="out-in">
            <component :is="Component" />
          </transition>
        </router-view>
      </el-main>
    </el-container>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { ArrowLeft, ArrowRight, ArrowDown } from '@element-plus/icons-vue'
import { useUserStore } from '@/store/modules/user'
import { usePermissionStore } from '@/store/modules/permission'

// 路由实例
const route = useRoute()
const router = useRouter()

// Store实例
const userStore = useUserStore()
const permissionStore = usePermissionStore()

// 侧边栏折叠状态
const isCollapse = ref(false)

// 默认头像
const defaultAvatar = 'https://cube.elemecdn.com/0/88/03b0d39583f48206768a7534e55bcpng.png'

// 用户信息
const userInfo = computed(() => userStore.userInfo)

// 菜单列表
const menuList = computed(() => permissionStore.menuList)

// 当前激活的菜单
const activeMenu = computed(() => {
  const path = route.path
  const menu = menuList.value.find(item => {
    if (item.path === path) return true
    if (item.children) {
      return item.children.some(subItem => subItem.path === path)
    }
    return false
  })
  return menu ? menu.path : path
})

// 面包屑列表
const breadcrumbList = computed(() => {
  const path = route.path
  const list = []
  menuList.value.forEach(item => {
    if (item.path === path) {
      list.push({ title: item.title, path: item.path })
    } else if (item.children) {
      const subMenu = item.children.find(subItem => subItem.path === path)
      if (subMenu) {
        list.push({ title: item.title, path: item.path })
        list.push({ title: subMenu.title, path: subMenu.path })
      }
    }
  })
  return list
})

// 切换侧边栏折叠状态
const toggleCollapse = () => {
  isCollapse.value = !isCollapse.value
}

// 处理下拉菜单命令
const handleDropdownCommand = async (command) => {
  switch (command) {
    case 'profile':
      router.push('/profile')
      break
    case 'password':
      router.push('/password')
      break
    case 'logout':
      await handleLogout()
      break
  }
}

// 处理退出登录
const handleLogout = async () => {
  try {
    await ElMessageBox.confirm('确定要退出登录吗？', '提示', {
      confirmButtonText: '确定',
      cancelButtonText: '取消',
      type: 'warning'
    })
    // 清除token
    localStorage.removeItem('token')
    // 清除用户信息
    userStore.clearUserInfo()
    // 清除权限信息
    permissionStore.clearPermissionList()
    // 跳转到登录页
    router.push('/login')
    ElMessage.success('退出登录成功')
  } catch (error) {
    // 取消退出登录
  }
}

// 监听路由变化
watch(() => route.path, () => {
  // 可以在这里添加路由变化时的处理逻辑
})

// 页面加载时初始化
onMounted(async () => {
  // 获取用户信息
  if (!userStore.userInfo.id) {
    try {
      await userStore.getUserInfo()
    } catch (error) {
      ElMessage.error('获取用户信息失败，请重新登录')
      // 清除token
      localStorage.removeItem('token')
      // 跳转到登录页
      router.push('/login')
    }
  }
  // 获取权限列表
  if (permissionStore.menuList.length === 0) {
    try {
      await permissionStore.getPermissionList()
    } catch (error) {
      ElMessage.error('获取权限列表失败')
    }
  }
})
</script>

<style lang="scss" scoped>
.layout-container {
  height: 100vh;
  display: flex;
}

.sidebar {
  background-color: #001529;
  position: relative;
  transition: width 0.3s ease;
  overflow: hidden;

  .sidebar-logo {
    height: 60px;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 0 20px;
    background-color: #001529;
    border-bottom: 1px solid #1f2937;

    img {
      width: 32px;
      height: 32px;
    }

    .logo-text {
      margin-left: 10px;
      color: #fff;
      font-size: 18px;
      font-weight: 600;
    }
  }

  .sidebar-menu {
    border-right: none;
    height: calc(100vh - 60px);
  }

  .sidebar-toggle {
    position: absolute;
    bottom: 20px;
    left: 50%;
    transform: translateX(-50%);
    width: 32px;
    height: 32px;
    background-color: #409EFF;
    border-radius: 4px;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    color: #fff;

    &:hover {
      background-color: #66b1ff;
    }
  }
}

.main-container {
  flex: 1;
  display: flex;
  flex-direction: column;

  .header {
    height: 60px;
    background-color: #fff;
    border-bottom: 1px solid #e0e0e0;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 20px;

    .header-left {
      .el-breadcrumb {
        font-size: 14px;

        .el-breadcrumb__item {
          .el-breadcrumb__inner {
            color: #606266;

            &.is-link {
              color: #409EFF;

              &:hover {
                color: #66b1ff;
              }
            }
          }
        }
      }
    }

    .header-right {
      .user-dropdown {
        display: flex;
        align-items: center;
        cursor: pointer;
        padding: 5px 10px;
        border-radius: 4px;
        transition: background-color 0.3s ease;

        &:hover {
          background-color: #f5f7fa;
        }

        .user-name {
          margin: 0 10px;
          color: #303133;
        }
      }
    }
  }

  .content {
    flex: 1;
    padding: 20px;
    background-color: #f5f7fa;
    overflow-y: auto;
  }
}

// 过渡动画
.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.3s ease;
}

.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}
</style>