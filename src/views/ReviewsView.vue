<template>
  <div class="reviews-container">
    <h1>客户评价</h1>
    <div class="reviews-wrapper">
      <div class="review-card">
        <div class="review-header">
          <div class="user-info">
            <div class="user-avatar">张</div>
            <div class="user-details">
              <h3>张女士</h3>
              <div class="review-date">2023-11-15</div>
            </div>
          </div>
          <div class="rating">⭐⭐⭐⭐⭐</div>
        </div>
        <div class="review-content">
          <p>定制的香水真的太棒了！按照我的喜好调配的香调非常符合预期，包装也很精美。客服服务态度很好，物流也很快。会继续回购的！</p>
        </div>
        <div class="review-product">
          <span>产品：</span>
          <span>花香调 50ml 淡香水</span>
        </div>
      </div>
      <div class="review-card">
        <div class="review-header">
          <div class="user-info">
            <div class="user-avatar">李</div>
            <div class="user-details">
              <h3>李先生</h3>
              <div class="review-date">2023-10-28</div>
            </div>
          </div>
          <div class="rating">⭐⭐⭐⭐⭐</div>
        </div>
        <div class="review-content">
          <p>作为送给妻子的结婚周年礼物，这款定制香水真的很特别。妻子非常喜欢这个香气，个性化的包装设计也很用心。值得推荐！</p>
        </div>
        <div class="review-product">
          <span>产品：</span>
          <span>木质调 100ml 浓香水</span>
        </div>
      </div>
      <div class="review-card">
        <div class="review-header">
          <div class="user-info">
            <div class="user-avatar">王</div>
            <div class="user-details">
              <h3>王小姐</h3>
              <div class="review-date">2023-10-12</div>
            </div>
          </div>
          <div class="rating">⭐⭐⭐⭐</div>
        </div>
        <div class="review-content">
          <p>香水的味道不错，定制过程也很简单。唯一的小遗憾是物流比预期晚了一天，但总体还是很满意的。</p>
        </div>
        <div class="review-product">
          <span>产品：</span>
          <span>柑橘调 30ml 淡香水</span>
        </div>
      </div>
      <div class="review-card">
        <div class="review-header">
          <div class="user-info">
            <div class="user-avatar">陈</div>
            <div class="user-details">
              <h3>陈先生</h3>
              <div class="review-date">2023-09-25</div>
            </div>
          </div>
          <div class="rating">⭐⭐⭐⭐⭐</div>
        </div>
        <div class="review-content">
          <p>非常满意的一次购物体验！定制的香水独一无二，香气持久，包装高端大气。朋友看到后也都想定制一瓶属于自己的香水。</p>
        </div>
        <div class="review-product">
          <span>产品：</span>
          <span>东方调 50ml 浓香水</span>
        </div>
      </div>
      <div class="review-card">
        <div class="review-header">
          <div class="user-info">
            <div class="user-avatar">刘</div>
            <div class="user-details">
              <h3>刘女士</h3>
              <div class="review-date">2023-09-10</div>
            </div>
          </div>
          <div class="rating">⭐⭐⭐⭐</div>
        </div>
        <div class="review-content">
          <p>香调调配得很好，很符合我的要求。客服很有耐心地帮我选择适合的香调组合。瓶子的设计也很漂亮，很喜欢！</p>
        </div>
        <div class="review-product">
          <span>产品：</span>
          <span>绿叶调 50ml 淡香水</span>
        </div>
      </div>
      <div class="review-card">
        <div class="review-header">
          <div class="user-info">
            <div class="user-avatar">赵</div>
            <div class="user-details">
              <h3>赵先生</h3>
              <div class="review-date">2023-08-20</div>
            </div>
          </div>
          <div class="rating">⭐⭐⭐⭐⭐</div>
        </div>
        <div class="review-content">
          <p>这是我用过的最特别的香水！完全根据我的喜好定制，没有撞香的烦恼。质量也很好，香气持久但不刺鼻。</p>
        </div>
        <div class="review-product">
          <span>产品：</span>
          <span>水生调 50ml 淡香水</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
// 客户评价页面组件
</script>

<style scoped>
.reviews-container {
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

.reviews-wrapper {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
  gap: 30px;
}

.review-card {
  background-color: var(--bg-secondary);
  border-radius: 10px;
  padding: 25px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.review-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}

.review-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 15px;
}

.user-info {
  display: flex;
  align-items: center;
}

.user-avatar {
  width: 50px;
  height: 50px;
  background-color: var(--accent-primary);
  color: white;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
  font-size: 1.2rem;
  margin-right: 15px;
}

.user-details h3 {
  margin: 0;
  font-size: 1.1rem;
  color: var(--text-primary);
}

.review-date {
  font-size: 0.9rem;
  color: var(--text-secondary);
}

.rating {
  font-size: 1.2rem;
}

.review-content {
  margin-bottom: 15px;
}

.review-content p {
  color: var(--text-secondary);
  line-height: 1.6;
  margin: 0;
}

.review-product {
  font-size: 0.9rem;
  color: var(--text-secondary);
  padding-top: 15px;
  border-top: 1px solid var(--border-color);
}

.review-product span:first-child {
  font-weight: bold;
}
</style>