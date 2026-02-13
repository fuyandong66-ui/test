import { createRouter, createWebHistory } from 'vue-router'
import { useUserStore } from '@/store/modules/user'
import { usePermissionStore } from '@/store/modules/permission'

// 路由配置
const routes = [
  {
    path: '/login',
    name: 'Login',
    component: () => import('@/views/login/index.vue'),
    meta: { title: '登录', requiresAuth: false }
  },
  {
    path: '/',
    name: 'Layout',
    component: () => import('@/views/layout/index.vue'),
    meta: { title: '首页', requiresAuth: true },
    children: [
      {
        path: '',
        name: 'Dashboard',
        component: () => import('@/views/dashboard/index.vue'),
        meta: { title: '仪表盘', requiresAuth: true }
      },
      {
        path: '/profile',
        name: 'Profile',
        component: () => import('@/views/profile/index.vue'),
        meta: { title: '个人信息', requiresAuth: true }
      },
      {
        path: '/password',
        name: 'Password',
        component: () => import('@/views/password/index.vue'),
        meta: { title: '修改密码', requiresAuth: true }
      },
      // 用户管理
      {
        path: '/users',
        name: 'UserList',
        component: () => import('@/views/user/index.vue'),
        meta: { title: '用户列表', requiresAuth: true }
      },
      {
        path: '/users/create',
        name: 'UserCreate',
        component: () => import('@/views/user/create.vue'),
        meta: { title: '创建用户', requiresAuth: true }
      },
      {
        path: '/users/edit/:id',
        name: 'UserEdit',
        component: () => import('@/views/user/edit.vue'),
        meta: { title: '编辑用户', requiresAuth: true }
      },
      // 角色管理
      {
        path: '/roles',
        name: 'RoleList',
        component: () => import('@/views/role/index.vue'),
        meta: { title: '角色列表', requiresAuth: true }
      },
      {
        path: '/roles/create',
        name: 'RoleCreate',
        component: () => import('@/views/role/create.vue'),
        meta: { title: '创建角色', requiresAuth: true }
      },
      {
        path: '/roles/edit/:id',
        name: 'RoleEdit',
        component: () => import('@/views/role/edit.vue'),
        meta: { title: '编辑角色', requiresAuth: true }
      },
      // 权限管理
      {
        path: '/permissions',
        name: 'PermissionList',
        component: () => import('@/views/permission/index.vue'),
        meta: { title: '权限列表', requiresAuth: true }
      },
      // 场地类型管理
      {
        path: '/venue-types',
        name: 'VenueTypeList',
        component: () => import('@/views/venue-type/index.vue'),
        meta: { title: '场地类型列表', requiresAuth: true }
      },
      {
        path: '/venue-types/create',
        name: 'VenueTypeCreate',
        component: () => import('@/views/venue-type/create.vue'),
        meta: { title: '创建场地类型', requiresAuth: true }
      },
      {
        path: '/venue-types/edit/:id',
        name: 'VenueTypeEdit',
        component: () => import('@/views/venue-type/edit.vue'),
        meta: { title: '编辑场地类型', requiresAuth: true }
      },
      // 场地管理
      {
        path: '/venues',
        name: 'VenueList',
        component: () => import('@/views/venue/index.vue'),
        meta: { title: '场地列表', requiresAuth: true }
      },
      {
        path: '/venues/create',
        name: 'VenueCreate',
        component: () => import('@/views/venue/create.vue'),
        meta: { title: '创建场地', requiresAuth: true }
      },
      {
        path: '/venues/edit/:id',
        name: 'VenueEdit',
        component: () => import('@/views/venue/edit.vue'),
        meta: { title: '编辑场地', requiresAuth: true }
      },
      {
        path: '/venues/detail/:id',
        name: 'VenueDetail',
        component: () => import('@/views/venue/detail.vue'),
        meta: { title: '场地详情', requiresAuth: true }
      },
      // 预约时段管理
      {
        path: '/time-slots',
        name: 'TimeSlotList',
        component: () => import('@/views/time-slot/index.vue'),
        meta: { title: '预约时段列表', requiresAuth: true }
      },
      {
        path: '/time-slots/create',
        name: 'TimeSlotCreate',
        component: () => import('@/views/time-slot/create.vue'),
        meta: { title: '创建预约时段', requiresAuth: true }
      },
      {
        path: '/time-slots/edit/:id',
        name: 'TimeSlotEdit',
        component: () => import('@/views/time-slot/edit.vue'),
        meta: { title: '编辑预约时段', requiresAuth: true }
      },
      // 预约申请管理
      {
        path: '/bookings',
        name: 'BookingList',
        component: () => import('@/views/booking/index.vue'),
        meta: { title: '预约申请列表', requiresAuth: true }
      },
      {
        path: '/bookings/create',
        name: 'BookingCreate',
        component: () => import('@/views/booking/create.vue'),
        meta: { title: '创建预约申请', requiresAuth: true }
      },
      {
        path: '/bookings/detail/:id',
        name: 'BookingDetail',
        component: () => import('@/views/booking/detail.vue'),
        meta: { title: '预约申请详情', requiresAuth: true }
      },
      // 我的预约
      {
        path: '/my-bookings',
        name: 'MyBookingList',
        component: () => import('@/views/my-booking/index.vue'),
        meta: { title: '我的预约', requiresAuth: true }
      },
      // 通知中心
      {
        path: '/notifications',
        name: 'NotificationList',
        component: () => import('@/views/notification/index.vue'),
        meta: { title: '通知中心', requiresAuth: true }
      },
      // 统计分析
      {
        path: '/statistics',
        name: 'Statistics',
        component: () => import('@/views/statistics/index.vue'),
        meta: { title: '统计分析', requiresAuth: true }
      }
    ]
  },
  // 404页面
  {
    path: '/:pathMatch(.*)*',
    name: 'NotFound',
    component: () => import('@/views/404/index.vue'),
    meta: { title: '404', requiresAuth: false }
  }
]

// 创建路由实例
const router = createRouter({
  history: createWebHistory(),
  routes
})

// 路由守卫
router.beforeEach((to, from, next) => {
  // 设置页面标题
  document.title = `${to.meta.title || '场地预约管理系统'} - 场地预约管理系统`

  // 获取用户store和权限store
  const userStore = useUserStore()
  const permissionStore = usePermissionStore()

  // 判断是否需要认证
  if (to.meta.requiresAuth) {
    // 获取token
    const token = localStorage.getItem('token')
    if (!token) {
      // 没有token，跳转到登录页
      next({ path: '/login' })
      return
    }

    // 判断用户是否已登录
    if (!userStore.userInfo.id) {
      // 用户未登录，获取用户信息
      userStore.getUserInfo().then(() => {
        // 获取权限列表
        permissionStore.getPermissionList().then(() => {
          next()
        }).catch(() => {
          // 获取权限列表失败，跳转到登录页
          localStorage.removeItem('token')
          next({ path: '/login' })
        })
      }).catch(() => {
        // 获取用户信息失败，跳转到登录页
        localStorage.removeItem('token')
        next({ path: '/login' })
      })
    } else {
      // 用户已登录，直接放行
      next()
    }
  } else {
    // 不需要认证，直接放行
    next()
  }
})

export default router