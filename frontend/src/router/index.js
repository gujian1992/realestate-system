import { createRouter, createWebHistory } from 'vue-router'
import Login from '../views/Login.vue'
import MainLayout from '../layout/MainLayout.vue' // 引入主布局
import Home from '../views/Home.vue'
import Analysis from '../views/Analysis.vue'
import DataSearch from '../views/DataSearch.vue'
import Management from '../views/Management.vue'

const routes = [
  {
    path: '/login',
    name: 'Login',
    component: Login,
    meta: {
      title: '用户登录',
      requiresAuth: false
    }
  },
  {
    path: '/',
    component: MainLayout, // 使用主布局
    redirect: '/home',
    children: [
      {
        path: 'home',
        name: 'Home',
        component: Home,
        meta: { title: '首页', requiresAuth: true }
      },
      {
        path: 'analysis',
        name: 'Analysis',
        component: Analysis,
        meta: { title: '景气度分析', requiresAuth: true }
      },
      {
        path: 'data-search',
        name: 'DataSearch',
        component: DataSearch,
        meta: { title: '数据查询', requiresAuth: true }
      },
      {
        path: 'management',
        name: 'Management',
        component: Management,
        meta: { title: '系统管理', requiresAuth: true }
      }
    ]
  },
  {
    // 404 页面重定向到登录页
    path: '/:pathMatch(.*)*',
    redirect: '/login'
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

// 检查用户是否已登录
const isAuthenticated = () => {
  const token = localStorage.getItem('token')
  const isLoggedIn = localStorage.getItem('isLoggedIn')
  return isLoggedIn === 'true' && token
}

// 路由守卫
router.beforeEach((to, from, next) => {
  // 设置页面标题
  if (to.meta.title) {
    document.title = `${to.meta.title} - 房地产市场景气度分析系统`
  }

  // 检查路由是否需要认证
  if (to.meta.requiresAuth) {
    if (isAuthenticated()) {
      next() // 已登录，继续访问
    } else {
      next('/login') // 未登录，跳转到登录页
    }
  } else {
    // 如果是登录页面且已经登录，跳转到首页
    if (to.path === '/login' && isAuthenticated()) {
      next('/home')
    } else {
      next() // 不需要认证，直接访问
    }
  }
})

export default router