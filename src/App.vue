<script setup>
import { RouterView } from 'vue-router'
import { ref, onMounted } from 'vue'

// 暗黑模式状态
const isDarkMode = ref(false)

// 切换暗黑模式
function toggleDarkMode() {
  isDarkMode.value = !isDarkMode.value
  document.documentElement.classList.toggle('dark', isDarkMode.value)
  localStorage.setItem('darkMode', isDarkMode.value.toString())
}

// 初始化时检查本地存储的暗黑模式设置
onMounted(() => {
  const savedDarkMode = localStorage.getItem('darkMode')
  if (savedDarkMode !== null) {
    isDarkMode.value = savedDarkMode === 'true'
  } else {
    // 默认根据系统设置
    isDarkMode.value = window.matchMedia('(prefers-color-scheme: dark)').matches
  }
  document.documentElement.classList.toggle('dark', isDarkMode.value)
})
</script>

<template>
  <div class="app-container">
    <!-- 暗黑模式切换按钮 -->
    <button 
      class="theme-toggle"
      @click="toggleDarkMode"
      :title="isDarkMode ? '切换到亮色模式' : '切换到暗色模式'"
    >
      {{ isDarkMode ? '☀️' : '🌙' }}
    </button>
    
    <router-view />
  </div>
</template>

<style>
@import './assets/main.css';

.app-container {
  min-height: 100vh;
  transition: background-color 0.3s ease, color 0.3s ease;
}

/* 暗黑模式切换按钮 */
.theme-toggle {
  position: fixed;
  top: 20px;
  right: 20px;
  width: 50px;
  height: 50px;
  border-radius: 50%;
  border: none;
  background-color: #6a11cb;
  color: white;
  font-size: 1.5rem;
  cursor: pointer;
  box-shadow: 0 4px 15px rgba(106, 17, 203, 0.3);
  transition: all 0.3s ease;
  z-index: 1000;
  display: flex;
  align-items: center;
  justify-content: center;
}

.theme-toggle:hover {
  transform: scale(1.1);
  box-shadow: 0 6px 20px rgba(106, 17, 203, 0.4);
}

/* 暗黑模式样式 */
.dark {
  --bg-primary: #1a1a2e;
  --bg-secondary: #16213e;
  --bg-tertiary: #0f3460;
  --text-primary: #f0f0f0;
  --text-secondary: #b0b0b0;
  --border-color: #333;
  --accent-primary: #7b2cbf;
  --accent-secondary: #3a0ca3;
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

/* 为常见组件添加暗黑模式支持 */
.dark .customize-container,
.dark .login-container,
.dark .register-container,
.dark .checkout-container,
.dark .orders-container {
  background-color: var(--bg-primary);
}

.dark h1,
.dark h2,
.dark h3,
.dark h4 {
  color: var(--text-primary);
}

.dark p,
.dark label,
.dark span {
  color: var(--text-secondary);
}

.dark .step-content,
.dark .note-section,
.dark .category-section {
  background-color: var(--bg-secondary);
  border-color: var(--border-color);
}

.dark .concentration-card,
.dark .volume-card,
.dark .bottle-card {
  background-color: var(--bg-secondary);
  border-color: var(--border-color);
}

.dark .concentration-card:hover,
.dark .volume-card:hover,
.dark .bottle-card:hover {
  border-color: var(--accent-primary);
}

.dark .concentration-card.selected,
.dark .volume-card.selected,
.dark .bottle-card.selected {
  background-color: rgba(106, 17, 203, 0.1);
  border-color: var(--accent-primary);
}

.dark .step-item.active .step-name,
.dark .step-item.completed .step-name {
  color: var(--accent-primary);
}

.dark .btn-primary {
  background-color: var(--accent-primary);
}

.dark .btn-primary:hover:not(:disabled) {
  background-color: var(--accent-secondary);
}

.dark .btn-secondary {
  background-color: var(--bg-tertiary);
  color: var(--text-primary);
  border-color: var(--border-color);
}

.dark .btn-secondary:hover {
  background-color: #333;
}

.dark input,
.dark textarea,
.dark select {
  background-color: var(--bg-secondary);
  color: var(--text-primary);
  border-color: var(--border-color);
}

.dark .price-preview {
  background-color: rgba(106, 17, 203, 0.1);
}

.dark .success-content {
  background-color: var(--bg-secondary);
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
}

/* 确保滚动条在暗黑模式下也有合适的样式 */
.dark ::-webkit-scrollbar {
  width: 8px;
}

.dark ::-webkit-scrollbar-track {
  background: var(--bg-secondary);
}

.dark ::-webkit-scrollbar-thumb {
  background: var(--border-color);
  border-radius: 4px;
}

.dark ::-webkit-scrollbar-thumb:hover {
  background: #555;
}
</style>
