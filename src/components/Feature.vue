<script setup>
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import perfumeGroupsImg from '../assets/香调分类图.PNG'
import ProductSection from './ProductSection.vue'

const router = useRouter()
const currentTestimonial = ref(0)
const testimonials = [
  {
    id: 1,
    text: '定制的香水超出我的预期，香味持久且独特，收到了很多朋友的赞美。整个定制过程非常有趣，能够完全按照自己的喜好来选择。',
    author: '— 李女士'
  },
  {
    id: 2,
    text: '作为礼物送给女朋友，她非常喜欢！定制的贺卡和独特的香气让这份礼物变得特别有意义。会再次购买的！',
    author: '— 张先生'
  },
  {
    id: 3,
    text: '一直想拥有一款属于自己的独特香水，这个平台让我实现了这个愿望。服务很专业，推荐给大家！',
    author: '— 王先生'
  }
]

// 开始定制香水
function startCustomization() {
  router.push('/customize')
}

// 切换客户评价
function nextTestimonial() {
  currentTestimonial.value = (currentTestimonial.value + 1) % testimonials.length
}

function prevTestimonial() {
  currentTestimonial.value = (currentTestimonial.value - 1 + testimonials.length) % testimonials.length
}
</script>

<template>
  <div class="features-container">
    <!-- 特色介绍 -->
    <section class="features">
      <div class="container">
        <h2 class="section-title">为什么选择我们的定制香水？</h2>
        <div class="feature-cards">
          <div class="feature-card">
            <div class="feature-icon">🎨</div>
            <h3>完全个性化</h3>
            <p>从香料选择到香水瓶设计，每一个细节都由您掌控，打造独一无二的专属香氛。</p>
          </div>
          <div class="feature-card">
            <div class="feature-icon">🌸</div>
            <h3>高品质原料</h3>
            <p>我们使用优质香料和精油，确保每一款定制香水都拥有卓越的品质和持久的留香。</p>
          </div>
          <div class="feature-card">
            <div class="feature-icon">✨</div>
            <h3>专业指导</h3>
            <p>简单易懂的定制流程，即使您是香水新手，也能轻松创建专属于自己的完美香氛。</p>
          </div>
          <div class="feature-card">
            <div class="feature-icon">🎁</div>
            <h3>精美包装</h3>
            <p>每一款香水都配有精美包装和可选的个性化贺卡，是送礼或自用的绝佳选择。</p>
          </div>
        </div>
      </div>
    </section>
    
    <!-- 定制流程 -->
    <section class="process">
      <div class="container">
        <h2 class="section-title">简单五步，定制专属香氛</h2>
        <div class="process-steps">
          <div class="process-step">
            <div class="step-number">1</div>
            <h3>选择浓度</h3>
            <p>从五种不同浓度中选择，根据您的喜好和使用场景定制香气强度。</p>
          </div>
          <div class="process-step">
            <div class="step-number">2</div>
            <h3>选择香料</h3>
            <p>从前调、中调和后调中精心挑选香料，创造层次丰富的独特香氛。</p>
          </div>
          <div class="process-step">
            <div class="step-number">3</div>
            <h3>选择容量</h3>
            <p>根据您的使用频率，选择最适合的容量规格。</p>
          </div>
          <div class="process-step">
            <div class="step-number">4</div>
            <h3>选择瓶型</h3>
            <p>从多种精美香水瓶设计中选择，让您的香水不仅好闻，更好看。</p>
          </div>
          <div class="process-step">
            <div class="step-number">5</div>
            <h3>完成订单</h3>
            <p>添加个性化贺卡，填写收货信息，完成您的专属香水订单。</p>
          </div>
        </div>
      </div>
    </section>
    
    <!-- 香调分类 -->
    <section class="fragrance-types">
      <div class="container">
        <h2 class="section-title">探索香调世界</h2>
        <!-- 香调分类图 -->
        <div class="fragrance-wheel-container">
          <div class="fragrance-wheel">
            <img :src="perfumeGroupsImg" alt="香调分类图" class="fragrance-wheel-img">
          </div>
          <p class="wheel-description">上图展示了香水的主要香调分类及其相互关系。从清新的柑橘调到浓郁的东方调，每一种香调都有其独特的性格特点。</p>
        </div>
        
        <!-- 主要香调简介 -->
        <div class="types-grid">
          <div class="type-card floral">
            <h3>花香调</h3>
            <p>浪漫优雅，以各类花卉为主要香调</p>
          </div>
          <div class="type-card fruity">
            <h3>果香调</h3>
            <p>清新活泼，充满水果的甜美气息</p>
          </div>
          <div class="type-card woody">
            <h3>木质调</h3>
            <p>沉稳大气，展现树木的自然气息</p>
          </div>
          <div class="type-card oriental">
            <h3>东方调</h3>
            <p>神秘浓郁，充满异国情调</p>
          </div>
        </div>
      </div>
    </section>
    
    <!-- 香水商城 -->
    <ProductSection />
    
    <!-- 客户评价 -->
    <section class="testimonials">
      <div class="container">
        <h2 class="section-title">客户的声音</h2>
        <div class="testimonials-slider">
          <transition name="fade" mode="out-in">
            <div :key="testimonials[currentTestimonial].id" class="testimonial">
              <div class="testimonial-text">
                {{ testimonials[currentTestimonial].text }}
              </div>
              <div class="testimonial-author">{{ testimonials[currentTestimonial].author }}</div>
            </div>
          </transition>
          <div class="testimonial-controls">
            <button class="testimonial-btn prev" @click="prevTestimonial" aria-label="上一条评价">‹</button>
            <button class="testimonial-btn next" @click="nextTestimonial" aria-label="下一条评价">›</button>
          </div>
        </div>
      </div>
    </section>
    
    <!-- 号召行动 -->
    <section class="cta">
      <div class="container">
        <h2>准备好创造您的专属香氛了吗？</h2>
        <p>开始您的香氛定制之旅，打造专属于您的独特气味</p>
        <button class="cta-btn" @click="startCustomization">立即定制</button>
      </div>
    </section>
  </div>
</template>

<style scoped>
/* 全局样式 */
.container {
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.section-title {
  text-align: center;
  font-size: 2rem;
  color: #333;
  margin-bottom: 40px;
}

/* 特色介绍 */
.features {
  padding: 100px 0;
  background-color: #f8f9fa;
}

.feature-cards {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 30px;
}

.feature-card {
  background-color: white;
  padding: 30px;
  border-radius: 10px;
  text-align: center;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
}

.feature-card:hover {
  transform: translateY(-10px);
  box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
}

.feature-icon {
  font-size: 3rem;
  margin-bottom: 20px;
}

.feature-card h3 {
  font-size: 1.3rem;
  margin-bottom: 15px;
  color: #333;
}

.feature-card p {
  color: #666;
  line-height: 1.6;
}

/* 定制流程 */
.process {
  padding: 100px 0;
}

.process-steps {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 30px;
  position: relative;
}

/* 连接线 */
.process-steps::before {
  content: '';
  position: absolute;
  top: 50px;
  left: 0;
  right: 0;
  height: 2px;
  background-color: #e0e0e0;
  z-index: -1;
}

.process-step {
  text-align: center;
  position: relative;
}

.step-number {
  width: 100px;
  height: 100px;
  background-color: #6a11cb;
  color: white;
  border-radius: 50%;
  display: flex;
  justify-content: center;
  align-items: center;
  font-size: 2rem;
  font-weight: bold;
  margin: 0 auto 20px;
  position: relative;
  z-index: 1;
}

.process-step h3 {
  font-size: 1.2rem;
  margin-bottom: 10px;
  color: #333;
}

.process-step p {
  color: #666;
}

/* 香调分类 */
.fragrance-types {
  padding: 80px 0;
  background-color: #f9f9f9;
}

/* 香调分类图样式 */
.fragrance-wheel-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  margin-bottom: 60px;
}

.fragrance-wheel {
  background-color: white;
  padding: 30px;
  border-radius: 20px;
  box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
  max-width: 800px;
  width: 100%;
  display: flex;
  justify-content: center;
}

.fragrance-wheel-img {
  max-width: 100%;
  height: auto;
  border-radius: 10px;
}

.wheel-description {
  margin-top: 20px;
  text-align: center;
  color: #666;
  font-size: 1.1rem;
  max-width: 800px;
  line-height: 1.6;
}

/* 主要香调简介样式 */
.types-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
  margin-top: 40px;
}

.type-card {
  background-color: white;
  padding: 30px;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.type-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.type-card h3 {
  font-size: 1.5rem;
  margin-bottom: 15px;
  color: #333;
}

.type-card p {
  color: #666;
  line-height: 1.6;
}

.type-card.floral h3 {
  color: #ff69b4;
}

.type-card.fruity h3 {
  color: #ffa500;
}

.type-card.woody h3 {
  color: #8b4513;
}

.type-card.oriental h3 {
  color: #cd853f;
}

/* 客户评价 */
.testimonials {
  padding: 100px 0;
}

.testimonials-slider {
  position: relative;
  max-width: 800px;
  margin: 0 auto;
}

.testimonial {
  background-color: white;
  padding: 40px;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
  text-align: center;
}

.testimonial-text {
  font-size: 1.2rem;
  color: #333;
  line-height: 1.8;
  margin-bottom: 20px;
  font-style: italic;
}

.testimonial-author {
  font-weight: 500;
  color: #6a11cb;
}

.testimonial-controls {
  display: flex;
  justify-content: center;
  gap: 20px;
  margin-top: 30px;
}

.testimonial-btn {
  background-color: #f0f0f0;
  border: none;
  color: #333;
  width: 40px;
  height: 40px;
  border-radius: 50%;
  font-size: 1.5rem;
  cursor: pointer;
  transition: all 0.3s ease;
}

.testimonial-btn:hover {
  background-color: #6a11cb;
  color: white;
}

/* 评价切换动画 */
.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.5s ease;
}

.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}

/* 号召行动 */
.cta {
  background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
  color: white;
  padding: 80px 0;
  text-align: center;
}

.cta h2 {
  font-size: 2.5rem;
  margin-bottom: 20px;
}

.cta p {
  font-size: 1.2rem;
  margin-bottom: 30px;
}

.cta-btn {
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

.cta-btn:hover {
  transform: translateY(-3px);
  box-shadow: 0 10px 20px rgba(0, 0, 0, 0.2);
}

/* 响应式设计 */
@media (max-width: 768px) {
  .section-title {
    font-size: 1.8rem;
  }
  
  .features,
  .process,
  .testimonials {
    padding: 60px 0;
  }
  
  .fragrance-types,
  .cta {
    padding: 40px 0;
  }
  
  .process-steps::before {
    display: none;
  }
  
  .fragrance-wheel {
    padding: 20px;
  }
  
  .wheel-description {
    font-size: 1rem;
    padding: 0 20px;
  }
  
  .cta h2 {
    font-size: 2rem;
  }
}

@media (max-width: 480px) {
  .feature-cards,
  .process-steps,
  .types-grid {
    grid-template-columns: 1fr;
  }
  
  .testimonial {
    padding: 30px 20px;
  }
  
  .testimonial-text {
    font-size: 1rem;
  }
}
</style>