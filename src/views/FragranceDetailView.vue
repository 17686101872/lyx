<template>
  <div class="fragrance-detail-container">
    <!-- 返回按钮 -->
    <div class="back-container">
      <button @click="$router.back()" class="back-btn">
        ← 返回香调分类
      </button>
    </div>
    
    <!-- 香调图片展示 -->
    <div class="fragrance-detail-image">
      <img :src="fragranceImage" :alt="fragranceName + ' 香调介绍'">
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue';
import { useRoute } from 'vue-router';

// 获取路由参数
const route = useRoute();

// 香调名称
const fragranceName = computed(() => route.params.name || '');

// 获取香调图片路径
const fragranceImage = computed(() => {
  // 根据香调名称返回对应的图片路径
  const imageMap = {
    '花香调': new URL('../assets/花香调.PNG', import.meta.url).href,
    '绿叶调': new URL('../assets/绿叶调.PNG', import.meta.url).href,
    '柑橘调': new URL('../assets/柑橘调.PNG', import.meta.url).href,
    '木质调': new URL('../assets/木质调.PNG', import.meta.url).href,
    '东方调': new URL('../assets/东方调.PNG', import.meta.url).href,
    '水生调': new URL('../assets/水生调.PNG', import.meta.url).href,
    '果香调': new URL('../assets/果香调.PNG', import.meta.url).href,
    '皮革调': new URL('../assets/皮革调.PNG', import.meta.url).href,
    '芳香调': new URL('../assets/芳香调.PNG', import.meta.url).href,
    '西普调': new URL('../assets/西普调.PNG', import.meta.url).href,
    '馥奇调': new URL('../assets/馥奇调.PNG', import.meta.url).href,
    '美食调': new URL('../assets/美食调.PNG', import.meta.url).href
  };
  return imageMap[fragranceName.value] || '';
});
</script>

<style scoped>
.fragrance-detail-container {
  max-width: 100%;
  margin: 0 auto;
  padding: 20px 10px;
  min-height: calc(100vh - 150px);
}

.back-container {
  margin-bottom: 15px;
}

.back-btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 8px 16px;
  background-color: var(--bg-primary);
  color: var(--text-primary);
  border: 2px solid #6a11cb;
  border-radius: 25px;
  cursor: pointer;
  font-size: 0.9rem;
  font-weight: 500;
  transition: all 0.3s ease;
}

.back-btn:hover {
  background-color: #6a11cb;
  color: white;
  transform: translateX(-5px);
}

.fragrance-detail-image {
  display: flex;
  justify-content: center;
  align-items: center;
  margin: 0 auto;
  padding: 0;
  background-color: transparent;
  box-shadow: none;
  width: 100%;
  min-height: calc(100vh - 200px);
}

.fragrance-detail-image img {
  max-width: 100%;
  width: 100%;
  height: auto;
  max-height: calc(100vh - 100px);
  object-fit: contain;
  border-radius: 4px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .fragrance-detail-container {
    padding: 10px 5px;
  }
  
  .back-container {
    margin-bottom: 5px;
  }
  
  .fragrance-detail-image img {
    max-height: calc(100vh - 80px);
  }
}
</style>