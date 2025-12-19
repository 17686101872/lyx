import { createRouter, createWebHistory } from 'vue-router'
import HomeView from '../views/HomeView.vue'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      name: 'home',
      component: HomeView,
    },
    {
      path: '/about',
      name: 'about',
      component: () => import('../views/AboutView.vue'),
    },
    {
      path: '/ai-assistant',
      name: 'aiAssistant',
      component: () => import('../views/AICreativeAssistantView.vue'),
    },
    {
      path: '/customize',
      name: 'customize',
      component: () => import('../views/CustomizeView.vue'),
    },
    {
      path: '/steps',
      name: 'steps',
      component: () => import('../views/StepView.vue'),
    },
    {
      path: '/fragrance',
      name: 'fragrance',
      component: () => import('../views/FragranceView.vue'),
    },
    {
      path: '/fragrance/:name',
      name: 'fragranceDetail',
      component: () => import('../views/FragranceDetailView.vue'),
    },
    {
      path: '/reviews',
      name: 'reviews',
      component: () => import('../views/ReviewsView.vue'),
    },
    {
      path: '/register',
      name: 'register',
      component: () => import('../views/RegisterView.vue'),
    },
    {
      path: '/login',
      name: 'login',
      component: () => import('../views/LoginView.vue'),
    },
    {
      path: '/orders',
      name: 'orders',
      component: () => import('../views/OrdersView.vue'),
      meta: { requiresAuth: true }
    },
    {
      path: '/profile',
      name: 'profile',
      component: () => import('../views/ProfileView.vue'),
      meta: { requiresAuth: true }
    },
    {
      path: '/checkout',
      name: 'checkout',
      component: () => import('../views/CheckoutView.vue'),
      meta: { requiresAuth: true }
    },
    {
      path: '/order-success',
      name: 'orderSuccess',
      component: () => import('../views/OrderSuccessView.vue'),
      meta: { requiresAuth: true }
    }
  ],
})

// 路由守卫，检查是否需要登录
router.beforeEach((to, from, next) => {
  const requiresAuth = to.matched.some(record => record.meta.requiresAuth)
  const user = localStorage.getItem('user')
  
  if (requiresAuth && !user) {
    next('/login')
  } else {
    next()
  }
})

export default router
