<script setup>
import { onMounted } from 'vue'
import { useAuthStore } from '../stores/auth'
import Banner from '../components/Banner.vue'
import Feature from '../components/Feature.vue'
import Footer from '../components/Footer.vue'

const authStore = useAuthStore()

// 初始化认证状态
onMounted(() => {
  authStore.initAuth()
})
</script>

<template>
  <div class="home-container">
    <Banner />
    <Feature />
    <Footer />
  </div>
</template>

<style scoped>
/* 全局样式 */
.home-container {
  min-height: 100vh;
  display: flex;
  flex-direction: column;
}
</style>
