<script setup>
import { ref, onMounted, onUnmounted } from 'vue'
import { useRouter } from 'vue-router'

const router = useRouter()
const currentSlide = ref(0)
const slides = [
  {
    id: 1,
    title: '定制您的专属香氛',
    subtitle: '每一款香水都讲述一个独特的故事，创造专属于您的香氛记忆',
    image: 'linear-gradient(135deg, #6a11cb 0%, #2575fc 100%)',
    buttonText: '开始定制'
  },
  {
    id: 2,
    title: '高品质原料，匠心调制',
    subtitle: '选用全球优质香料，由资深调香师精心调配',
    image: 'linear-gradient(135deg, #f093fb 0%, #f5576c 100%)',
    buttonText: '探索原料'
  },
  {
    id: 3,
    title: '个性化包装，独特呈现',
    subtitle: '多种精美瓶型选择，为您的香氛增添独特魅力',
    image: 'linear-gradient(135deg, #4facfe 0%, #00f2fe 100%)',
    buttonText: '选择瓶型'
  }
]
let intervalId = null

// 开始定制香水
function startCustomization() {
  router.push('/customize')
}

// 切换到下一张幻灯片
function nextSlide() {
  currentSlide.value = (currentSlide.value + 1) % slides.length
}

// 切换到上一张幻灯片
function prevSlide() {
  currentSlide.value = (currentSlide.value - 1 + slides.length) % slides.length
}

// 切换到指定幻灯片
function goToSlide(index) {
  currentSlide.value = index
}

// 开始自动播放
function startAutoPlay() {
  intervalId = setInterval(nextSlide, 5000)
}

// 停止自动播放
function stopAutoPlay() {
  if (intervalId) {
    clearInterval(intervalId)
    intervalId = null
  }
}

// 生命周期钩子
onMounted(() => {
  startAutoPlay()
})

onUnmounted(() => {
  stopAutoPlay()
})
</script>

<template>
  <section class="banner-container" @mouseenter="stopAutoPlay" @mouseleave="startAutoPlay">
    <div class="slides-wrapper">
      <transition name="slide" mode="out-in">
        <div 
          :key="slides[currentSlide].id" 
          class="slide" 
          :style="{ background: slides[currentSlide].image }"
        >
          <div class="container">
            <h1>{{ slides[currentSlide].title }}</h1>
            <p>{{ slides[currentSlide].subtitle }}</p>
            <button class="banner-btn" @click="startCustomization">{{ slides[currentSlide].buttonText }}</button>
          </div>
        </div>
      </transition>
    </div>
    
    <!-- 手动切换按钮 -->
    <button class="slide-btn prev-btn" @click="prevSlide" aria-label="上一张">
      <span class="btn-arrow">‹</span>
    </button>
    <button class="slide-btn next-btn" @click="nextSlide" aria-label="下一张">
      <span class="btn-arrow">›</span>
    </button>
    
    <!-- 指示器 -->
    <div class="indicators">
      <button 
        v-for="(slide, index) in slides" 
        :key="slide.id"
        class="indicator" 
        :class="{ active: index === currentSlide }"
        @click="goToSlide(index)"
        :aria-label="`切换到幻灯片 ${index + 1}`"
      ></button>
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

/* 轮播图切换动画 */
.slide-enter-active,
.slide-leave-active {
  transition: transform 0.5s ease, opacity 0.5s ease;
}

.slide-enter-from {
  transform: translateX(100%);
  opacity: 0;
}

.slide-leave-to {
  transform: translateX(-100%);
  opacity: 0;
}

/* 手动切换按钮 */
.slide-btn {
  position: absolute;
  top: 50%;
  transform: translateY(-50%);
  background-color: rgba(255, 255, 255, 0.2);
  border: none;
  color: white;
  width: 50px;
  height: 50px;
  border-radius: 50%;
  font-size: 2rem;
  cursor: pointer;
  transition: all 0.3s ease;
  backdrop-filter: blur(10px);
}

.slide-btn:hover {
  background-color: rgba(255, 255, 255, 0.4);
}

.prev-btn {
  left: 20px;
}

.next-btn {
  right: 20px;
}

.btn-arrow {
  display: block;
  line-height: 1;
}

/* 指示器 */
.indicators {
  position: absolute;
  bottom: 20px;
  left: 50%;
  transform: translateX(-50%);
  display: flex;
  gap: 10px;
}

.indicator {
  width: 12px;
  height: 12px;
  border-radius: 50%;
  border: 2px solid white;
  background-color: transparent;
  cursor: pointer;
  transition: all 0.3s ease;
}

.indicator.active {
  background-color: white;
  width: 30px;
  border-radius: 6px;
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