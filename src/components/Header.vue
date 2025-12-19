<script setup>
import { ref, onMounted, onUnmounted, computed } from 'vue'
import { useRouter } from 'vue-router'
import { useAuthStore } from '../stores/auth'

const router = useRouter()
const authStore = useAuthStore()
const isScrolled = ref(false)
const isUserMenuOpen = ref(false)

// 监听滚动事件，实现导航栏样式变化
function handleScroll() {
  isScrolled.value = window.scrollY > 50
}

// 开始定制香水
function startCustomization() {
  router.push('/customize')
}

// 登出用户
function logout() {
  authStore.logout()
  isUserMenuOpen.value = false
}

// 切换用户菜单
function toggleUserMenu() {
  isUserMenuOpen.value = !isUserMenuOpen.value
}

// 关闭用户菜单
function closeUserMenu() {
  isUserMenuOpen.value = false
}

// 导航到个人中心
function goToProfile() {
  router.push('/profile')
  closeUserMenu()
}

// 导航到我的订单
function goToOrders() {
  router.push('/orders')
  closeUserMenu()
}

// 生命周期钩子
onMounted(() => {
  window.addEventListener('scroll', handleScroll)
})

onUnmounted(() => {
  window.removeEventListener('scroll', handleScroll)
})
</script>

<template>
  <nav class="navbar" :class="{ 'scrolled': isScrolled }">
    <div class="container">
      <div class="logo">
        <router-link to="/">听雨</router-link>
      </div>
      <div class="nav-links">
        <router-link to="/" class="nav-link">首页</router-link>
        <router-link to="/customize" class="nav-link">开始定制</router-link>
        <router-link to="/ai-assistant" class="nav-link">AI创意助手</router-link>
        <router-link to="/steps" class="nav-link">定制步骤</router-link>
        <router-link to="/fragrance" class="nav-link">香调分类</router-link>
        <router-link to="/reviews" class="nav-link">客户评价</router-link>
        <router-link to="/about" class="nav-link">关于我们</router-link>
        <template v-if="authStore.isAuthenticated">
          <!-- 用户菜单 -->
          <div class="user-menu-container">
            <div class="user-info" @click="toggleUserMenu">
              <div class="user-avatar" :style="{ backgroundImage: authStore.user.avatar ? `url(${authStore.user.avatar})` : 'none' }">
                <span v-if="!authStore.user.avatar">{{ authStore.user.username.charAt(0).toUpperCase() }}</span>
              </div>
              <span class="username">{{ authStore.user.username }}</span>
              <span class="vip-badge" v-if="authStore.user.isVip">VIP</span>
            </div>
            
            <!-- 下拉菜单 -->
            <div class="dropdown-menu" v-if="isUserMenuOpen">
              <button class="dropdown-item" @click="goToProfile">
                <i class="icon-user"></i> 个人中心
              </button>
              <button class="dropdown-item" @click="goToOrders">
                <i class="icon-list"></i> 我的订单
              </button>
              <button class="dropdown-item" @click="logout">
                <i class="icon-logout"></i> 登出
              </button>
            </div>
          </div>
        </template>
        <template v-else>
          <router-link to="/login" class="nav-link">登录</router-link>
          <router-link to="/register" class="nav-link nav-button">注册</router-link>
        </template>
      </div>
    </div>
  </nav>
</template>

<style scoped>
.navbar {
  background-color: rgba(255, 255, 255, 0.95);
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  position: sticky;
  top: 0;
  z-index: 100;
  transition: all 0.3s ease;
  backdrop-filter: blur(10px);
}

.navbar.scrolled {
  background-color: rgba(255, 255, 255, 1);
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
}

.container {
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.navbar .container {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 20px;
}

.logo a {
  font-size: 1.5rem;
  font-weight: bold;
  color: #6a11cb;
  text-decoration: none;
}

.nav-links {
  display: flex;
  gap: 20px;
  align-items: center;
}

.nav-link {
  color: #333;
  text-decoration: none;
  font-size: 1rem;
  transition: color 0.3s ease;
}

.nav-link:hover {
  color: #6a11cb;
}

.nav-button {
  background-color: #6a11cb;
  color: white;
  padding: 8px 20px;
  border-radius: 20px;
}

.nav-button:hover {
  background-color: #2575fc;
  color: white;
}

.logout-btn {
  background: none;
  border: none;
  color: #333;
  font-size: 1rem;
  cursor: pointer;
  padding: 0;
}

.logout-btn:hover {
  color: #6a11cb;
}

/* 用户菜单样式 */
.user-menu-container {
  position: relative;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 10px;
  cursor: pointer;
  padding: 8px 15px;
  border-radius: 25px;
  transition: background-color 0.3s ease;
}

.user-info:hover {
  background-color: rgba(106, 17, 203, 0.1);
}

.user-avatar {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  background-color: #6a11cb;
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
  background-size: cover;
  background-position: center;
}

.username {
  color: #333;
  font-weight: 500;
}

.vip-badge {
  background-color: #ffd700;
  color: #333;
  font-size: 0.7rem;
  padding: 2px 8px;
  border-radius: 10px;
  font-weight: bold;
}

.dropdown-menu {
  position: absolute;
  top: 100%;
  right: 0;
  background-color: white;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.15);
  border-radius: 8px;
  padding: 10px 0;
  min-width: 180px;
  z-index: 101;
  margin-top: 5px;
}

.dropdown-item {
  display: flex;
  align-items: center;
  gap: 10px;
  width: 100%;
  padding: 12px 20px;
  background: none;
  border: none;
  text-align: left;
  cursor: pointer;
  font-size: 1rem;
  color: #333;
  transition: background-color 0.3s ease;
}

.dropdown-item:hover {
  background-color: rgba(106, 17, 203, 0.1);
  color: #6a11cb;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .navbar .container {
    flex-direction: column;
    gap: 15px;
  }
  
  .nav-links {
    flex-wrap: wrap;
    justify-content: center;
  }
}
</style>