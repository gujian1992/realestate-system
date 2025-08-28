<template>
  <div class="main-layout">
    <header class="main-header">
      <div class="logo-container">
        <!-- <img src="@/assets/logo.png" alt="Logo" class="logo-img" /> -->
        <!-- <span class="logo-text">房地产市场分析</span> -->
      </div>
      <nav class="main-nav">
        <router-link to="/home" class="nav-item" active-class="is-active">首页</router-link>
        <router-link to="/data-search" class="nav-item" active-class="is-active">数据检索</router-link>
        <router-link to="/analysis" class="nav-item" active-class="is-active">分析</router-link>
        <router-link to="/management" class="nav-item" active-class="is-active">管理</router-link>
      </nav>
      <div class="user-info-container">
        <el-dropdown @command="handleUserCommand">
          <div class="user-profile">
            <el-avatar :size="32" :icon="UserFilled" />
            <span class="user-name">{{ userInfo.realName || userInfo.username || '用户' }}</span>
            <el-icon class="dropdown-icon"><ArrowDown /></el-icon>
          </div>
          <template #dropdown>
            <el-dropdown-menu>
              <el-dropdown-item command="profile">
                <el-icon><User /></el-icon>
                个人信息
              </el-dropdown-item>
              <el-dropdown-item command="logout" divided>
                <el-icon><SwitchButton /></el-icon>
                退出登录
              </el-dropdown-item>
            </el-dropdown-menu>
          </template>
        </el-dropdown>
      </div>
    </header>
    <main :class="mainContentClass">
      <router-view />
    </main>
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import { useRoute } from 'vue-router'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { UserFilled, ArrowDown, User, SwitchButton } from '@element-plus/icons-vue'
import { authApi } from '@/api/auth'

const router = useRouter()
const route = useRoute()
const userInfo = ref({})

const mainContentClass = computed(() => ({
  'main-content': true,
  'main-content--home': route.name === 'Home',
}))

// 处理用户下拉菜单命令
const handleUserCommand = async (command) => {
  switch (command) {
    case 'profile':
      ElMessage.info('个人信息功能开发中...')
      break
    case 'logout':
      await handleLogout()
      break
  }
}

// 处理退出登录
const handleLogout = async () => {
  try {
    await ElMessageBox.confirm('确认要退出登录吗？', '退出登录', {
      confirmButtonText: '确认',
      cancelButtonText: '取消',
      type: 'warning',
    })

    await authApi.logout().catch(err => console.warn('后端登出接口调用失败:', err.message));

    localStorage.removeItem('token')
    localStorage.removeItem('userInfo')
    localStorage.removeItem('isLoggedIn')

    ElMessage.success('退出登录成功')
    router.push('/login')
  } catch (error) {
    if (error !== 'cancel') {
      console.error('退出登录失败:', error)
      ElMessage.error('退出登录失败')
    }
  }
}

// 初始化用户信息
const initUserInfo = () => {
  const storedUserInfo = localStorage.getItem('userInfo')
  if (storedUserInfo) {
    try {
      userInfo.value = JSON.parse(storedUserInfo)
    } catch (error) {
      console.error('解析用户信息失败:', error)
      userInfo.value = { username: '用户' }
    }
  }
}

onMounted(() => {
  initUserInfo()
})
</script>

<style scoped>
.main-layout {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.main-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 64px;
  padding: 0 24px;
  background-color: #ffffff;
  border-bottom: 1px solid #e0e0e0;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
  flex-shrink: 0;
}

.logo-container {
  display: flex;
  align-items: center;
}

.logo-img {
  height: 40px;
  margin-right: 12px;
}

.logo-text {
  font-size: 18px;
  font-weight: 600;
  color: #333;
}

.main-nav {
  display: flex;
  align-items: center;
  gap: 16px;
  flex-grow: 1;
  justify-content: center;
}

.nav-item {
  padding: 8px 16px;
  font-size: 16px;
  font-weight: 500;
  color: #555;
  text-decoration: none;
  border-bottom: 3px solid transparent;
  transition: color 0.3s, border-bottom-color 0.3s;
}

.nav-item:hover {
  color: #2c66f4;
}

.nav-item.is-active {
  color: #2c66f4;
  border-bottom-color: #2c66f4;
}

.user-info-container {
  display: flex;
  align-items: center;
}

.user-profile {
  display: flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
  padding: 8px;
  border-radius: 6px;
  transition: background-color 0.3s;
}

.user-profile:hover {
  background-color: #f5f5f5;
}

.user-name {
  font-size: 14px;
  color: #333;
}

.dropdown-icon {
  color: #777;
}

.main-content {
  flex-grow: 1;
  padding: 24px;
  background-color: #f4f6f8;
}

.main-content--home {
  padding: 0;
  background: var(--primary-bg); /* Apply home background here */
}
</style>
