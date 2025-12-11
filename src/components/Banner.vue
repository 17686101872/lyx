<script setup>
import { useRouter } from 'vue-router'
import webpageBanner from '../assets/网页首图.png'

const router = useRouter()
const slides = [
  {
    id: 1,
    title: '定制您的专属香氛',
    subtitle: '每一款香水都讲述一个独特的故事，创造专属于您的香氛记忆',
    image: `url(${webpageBanner})`,
    buttonText: '开始定制'
  }
]

// 开始定制香水
function startCustomization() {
  router.push('/customize')
}
</script>

<template>
  <section class="banner-container">
    <img :src="webpageBanner" class="banner-image" alt="网页首图">
    <div class="slides-wrapper">
      <div class="slide">
        <div class="container">
          <h1>{{ slides[0].title }}</h1>
          <p>{{ slides[0].subtitle }}</p>
          <button class="banner-btn" @click="startCustomization">{{ slides[0].buttonText }}</button>
        </div>
      </div>
    </div>
  </section>
</template>

<style scoped>
.banner-container {
  position: relative;
  width: 100%;
  height: 600px;
  overflow: hidden;
}

.banner-image {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: center;
}

.slides-wrapper {
  width: 100%;
  height: 100%;
  position: relative;
}

.slide {
  width: 100%;
  height: 100%;
  display: flex;
  justify-content: center;
  align-items: center;
  color: white;
  text-align: center;
  position: absolute;
  top: 0;
  left: 0;
  background-color: rgba(0, 0, 0, 0.3); /* 添加半透明遮罩以提高文字可读性 */
  background-size: cover;
  background-position: center;
  background-repeat: no-repeat;
}

.slide .container {
  max-width: 800px;
  padding: 0 20px;
}

.slide h1 {
  font-size: 3.5rem;
  margin-bottom: 20px;
}

.slide p {
  font-size: 1.2rem;
  margin-bottom: 30px;
  line-height: 1.6;
}

.banner-btn {
  background-color: white;
  color: #6a11cb;
  border: none;
  padding: 15px 40px;
  font-size: 1.2rem;
  font-weight: bold;
  border-radius: 30px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.banner-btn:hover {
  transform: translateY(-3px);
  box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
}



/* 响应式设计 */
@media (max-width: 768px) {
  .banner-container {
    height: 500px;
  }
  
  .slide h1 {
    font-size: 2.5rem;
  }
  
  .slide p {
    font-size: 1rem;
  }
  
  .slide-btn {
    width: 40px;
    height: 40px;
    font-size: 1.5rem;
  }
}

@media (max-width: 480px) {
  .banner-container {
    height: 400px;
  }
  
  .slide h1 {
    font-size: 2rem;
  }
  
  .slide-btn {
    width: 35px;
    height: 35px;
    font-size: 1.2rem;
  }
}
</style>