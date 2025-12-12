<template>
  <div class="fragrance-container">
    <h1>探索香调世界</h1>
    
    <!-- 香调按钮区域 -->
    <div class="fragrance-buttons">
      <router-link 
        v-for="fragrance in fragrances" 
        :key="fragrance.name"
        :to="{ name: 'fragranceDetail', params: { name: fragrance.name } }"
        class="fragrance-btn"
      >
        <span class="btn-icon">{{ fragrance.icon }}</span>
        {{ fragrance.name }}
      </router-link>
    </div>
    
    <!-- 香调分类详情 -->
    <div class="fragrance-categories">
      <div class="category-item">
        <div class="category-header">
          <div class="category-icon">🌸</div>
          <h2>花香调</h2>
        </div>
        <p>以各种花卉为主要成分，清新、优雅、浪漫的香气</p>
        <p class="examples">代表香料：玫瑰、茉莉、百合、兰花</p>
      </div>
      <div class="category-item">
        <div class="category-header">
          <div class="category-icon">🌿</div>
          <h2>绿叶调</h2>
        </div>
        <p>清新自然的植物绿叶香气，带来活力和生机感</p>
        <p class="examples">代表香料：青草、茶叶、薄荷、铃兰叶</p>
      </div>
      <div class="category-item">
        <div class="category-header">
          <div class="category-icon">🍊</div>
          <h2>柑橘调</h2>
        </div>
        <p>以柑橘类水果为主要成分，清新、明快、充满活力</p>
        <p class="examples">代表香料：柠檬、橙子、葡萄柚、佛手柑</p>
      </div>
      <div class="category-item">
        <div class="category-header">
          <div class="category-icon">🌲</div>
          <h2>木质调</h2>
        </div>
        <p>温暖、稳重、持久的木质香气，展现成熟魅力</p>
        <p class="examples">代表香料：檀香、雪松、广藿香、沉香</p>
      </div>
      <div class="category-item">
        <div class="category-header">
          <div class="category-icon">🌼</div>
          <h2>东方调</h2>
        </div>
        <p>神秘、浓郁、温暖的香气，具有异国情调</p>
        <p class="examples">代表香料：麝香、琥珀、香草、龙涎香</p>
      </div>
      <div class="category-item">
        <div class="category-header">
          <div class="category-icon">💧</div>
          <h2>水生调</h2>
        </div>
        <p>清新、纯净、通透的水感香气，仿佛置身于海洋</p>
        <p class="examples">代表香料：海水、西瓜酮、海藻、莲花</p>
      </div>
      <div class="category-item">
        <div class="category-header">
          <div class="category-icon">🍎</div>
          <h2>果香调</h2>
        </div>
        <p>以各种水果为主要成分，甜美、活泼、充满青春活力</p>
        <p class="examples">代表香料：苹果、梨、草莓、菠萝、桃子</p>
      </div>
      <div class="category-item">
        <div class="category-header">
          <div class="category-icon">🐄</div>
          <h2>皮革调</h2>
        </div>
        <p>成熟、阳刚、具有男子气概的皮革香气</p>
        <p class="examples">代表香料：皮革、烟草、雪松、琥珀</p>
      </div>
      <div class="category-item">
        <div class="category-header">
          <div class="category-icon">🌿</div>
          <h2>芳香调</h2>
        </div>
        <p>清新、草本、带有薄荷或香草气息的香气</p>
        <p class="examples">代表香料：薰衣草、迷迭香、薄荷、罗勒</p>
      </div>
      <div class="category-item">
        <div class="category-header">
          <div class="category-icon">🌹</div>
          <h2>西普调</h2>
        </div>
        <p>复杂、优雅、带有苔藓和橡树苔气息的香气</p>
        <p class="examples">代表香料：橡树苔、玫瑰、广藿香、香根草</p>
      </div>
      <div class="category-item">
        <div class="category-header">
          <div class="category-icon">🌿</div>
          <h2>馥奇调</h2>
        </div>
        <p>清新、草本、带有柑橘和木质气息的香气</p>
        <p class="examples">代表香料：薰衣草、柠檬、雪松、麝香</p>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router';

// 所有香调列表
const fragrances = [
  { name: '花香调', icon: '🌸' },
  { name: '绿叶调', icon: '🌿' },
  { name: '柑橘调', icon: '🍊' },
  { name: '木质调', icon: '🌲' },
  { name: '东方调', icon: '🌼' },
  { name: '水生调', icon: '💧' },
  { name: '果香调', icon: '🍎' },
  { name: '皮革调', icon: '🐄' },
  { name: '芳香调', icon: '🌿' },
  { name: '西普调', icon: '🌹' },
  { name: '馥奇调', icon: '🌿' },
  { name: '美食调', icon: '🍰' } // 添加美食调
];

// 路由实例
const router = useRouter();
</script>

<style scoped>
.fragrance-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 40px 20px;
}

h1 {
  text-align: center;
  font-size: 2.5rem;
  margin-bottom: 40px;
  color: var(--text-primary);
}

/* 香调按钮区域样式 */
.fragrance-buttons {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 15px;
  margin-bottom: 50px;
  padding: 20px;
  background-color: var(--bg-secondary);
  border-radius: 10px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.fragrance-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 12px 20px;
  background-color: var(--bg-primary);
  color: var(--text-primary);
  border: 2px solid #6a11cb;
  border-radius: 25px;
  cursor: pointer;
  font-size: 1rem;
  font-weight: 500;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  text-decoration: none;
}

.fragrance-btn:hover {
  background-color: #6a11cb;
  color: white;
  transform: translateY(-3px);
  box-shadow: 0 5px 15px rgba(106, 17, 203, 0.3);
}

.btn-icon {
  font-size: 1.3rem;
}

/* 香调分类详情 */
.fragrance-categories {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 30px;
}

.category-item {
  background-color: var(--bg-secondary);
  border-radius: 10px;
  padding: 25px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  text-align: center;
}

.category-item:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}

.category-header {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  margin-bottom: 15px;
}

.category-icon {
  font-size: 3rem;
}

.category-item h2 {
  font-size: 1.5rem;
  margin: 0;
  color: var(--text-primary);
}

.category-item p {
  color: var(--text-secondary);
  line-height: 1.6;
  margin-bottom: 10px;
}

.examples {
  font-style: italic;
  font-size: 0.9rem;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .fragrance-buttons {
    flex-direction: column;
    align-items: center;
  }
  
  .fragrance-btn {
    width: 100%;
    justify-content: center;
  }
  
  .fragrance-categories {
    grid-template-columns: 1fr;
  }
}
</style>