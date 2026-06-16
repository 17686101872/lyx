<script setup>
import { RouterView } from 'vue-router'
import { onMounted } from 'vue'
import Header from './components/Header.vue'
import { useAuthStore } from './stores/auth'

// 确保始终使用亮色模式
onMounted(() => {
  // 移除可能存在的暗色模式类
  document.documentElement.classList.remove('dark')
  // 清除本地存储的暗色模式设置
  localStorage.removeItem('darkMode')
  
  // 初始化用户认证状态
  const authStore = useAuthStore()
  authStore.initAuth()
})
</script>

<template>
  <div class="app-container">
    <Header />
    <router-view />
  </div>
</template>

<style>
@import './assets/main.css';

.app-container {
  min-height: 100vh;
  transition: background-color 0.3s ease, color 0.3s ease;
}

/* 亮色模式默认样式 */
:root {
  --bg-primary: #ffffff;
  --bg-secondary: #f8f9fa;
  --bg-tertiary: #e9ecef;
  --text-primary: #333333;
  --text-secondary: #666666;
  --border-color: #ddd;
  --accent-primary: #6a11cb;
  --accent-secondary: #2575fc;
}

/* 应用全局颜色变量 */
body {
  background-color: var(--bg-primary);
  color: var(--text-primary);
}
</style>
