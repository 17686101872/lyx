<template>
  <div class="about-container">
    <div class="container">
      <h1 class="page-title">关于我们</h1>
      
      <!-- 品牌故事 -->
      <section class="brand-story">
        <h2 class="section-title">品牌故事</h2>
        <div class="story-content">
          <div class="story-text">
            <p>"听雨"香氛定制品牌由刘怡瑄于2023年创立。</p>
            <p>作为白花香过敏者，刘怡瑄发现市场上的品牌香水同质化严重，无法满足个人体质与喜好需求，因此创立"听雨"，专注于个性化香氛定制服务。</p>
            <p>我们为每一位客户提供专属香氛定制，根据个人喜好、体质及气质，调配独一无二的香水，确保全球仅此一瓶。</p>
            <p>客户可自由描述偏好香调，我们将其转化为独特香氛产品。</p>
          </div>
          <div class="story-image">
            <img src="../assets/创始人图片.png" alt="创始人刘怡瑄" class="founder-image">
          </div>
        </div>
      </section>
      
      <!-- 品牌理念 -->
      <section class="brand-philosophy">
        <h2 class="section-title">品牌理念</h2>
        <div class="philosophy-grid">
          <div class="philosophy-item">
            <div class="philosophy-icon">独一无二</div>
            <h3>专属定制</h3>
            <p>每一款香水都根据个人喜好、体质和气质定制，全世界仅此一瓶</p>
          </div>
          <div class="philosophy-item">
            <div class="philosophy-icon">天然安全</div>
            <h3>优质原料</h3>
            <p>选用全球优质天然香料，严格把控品质，确保每一款香水都安全可靠</p>
          </div>
          <div class="philosophy-item">
            <div class="philosophy-icon">专业调配</div>
            <h3>大师工艺</h3>
            <p>由资深调香师团队精心调配，将你的想法转化为独特的香氛体验</p>
          </div>
          <div class="philosophy-item">
            <div class="philosophy-icon">客户至上</div>
            <h3>贴心服务</h3>
            <p>从咨询到定制完成，全程提供专业的一对一服务，确保你满意每一个细节</p>
          </div>
        </div>
      </section>
      
      <!-- 品牌使命 -->
      <section class="brand-mission">
        <h2 class="section-title">品牌使命</h2>
        <p>让每个人都能拥有专属于自己的独特香氛，用气味记录生活中的美好瞬间，成为你生活中不可或缺的一部分。</p>
      </section>
    </div>
  </div>
</template>

<script setup>
// 可以在这里添加任何需要的逻辑
</script>

<style scoped>
.about-container {
  min-height: 100vh;
  padding: 50px 0;
  background-color: #f8f9fa;
}

.container {
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.page-title {
  text-align: center;
  font-size: 2.5rem;
  color: #333;
  margin-bottom: 50px;
  font-weight: bold;
}

.section-title {
  font-size: 2rem;
  color: #6a11cb;
  margin-bottom: 30px;
  text-align: center;
  position: relative;
  padding-bottom: 10px;
}

.section-title::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 50%;
  transform: translateX(-50%);
  width: 80px;
  height: 3px;
  background-color: #6a11cb;
}

/* 品牌故事样式 */
.brand-story {
  margin-bottom: 60px;
}

.story-content {
  display: flex;
  gap: 40px;
  align-items: center;
  background-color: white;
  padding: 40px;
  border-radius: 10px;
  box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1);
}

.story-text {
  flex: 1;
  font-size: 1.1rem;
  line-height: 1.8;
  color: #555;
}

.story-text p {
  margin-bottom: 20px;
}

.story-image {
  flex: 0 0 200px;
}

.founder-image {
  width: 200px;
  height: 200px;
  border-radius: 50%;
  object-fit: cover;
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
}

/* 品牌理念样式 */
.brand-philosophy {
  margin-bottom: 60px;
}

.philosophy-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 30px;
  margin-top: 40px;
}

.philosophy-item {
  background-color: white;
  padding: 30px;
  border-radius: 10px;
  text-align: center;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.philosophy-item:hover {
  transform: translateY(-5px);
  box-shadow: 0 5px 20px rgba(0, 0, 0, 0.15);
}

.philosophy-icon {
  width: 80px;
  height: 80px;
  margin: 0 auto 20px;
  background-color: #6a11cb;
  color: white;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.2rem;
  font-weight: bold;
}

.philosophy-item h3 {
  font-size: 1.3rem;
  color: #333;
  margin-bottom: 15px;
}

.philosophy-item p {
  color: #666;
  line-height: 1.6;
}

/* 品牌使命样式 */
.brand-mission {
  text-align: center;
  background-color: white;
  padding: 40px;
  border-radius: 10px;
  box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1);
}

.brand-mission p {
  font-size: 1.2rem;
  color: #555;
  line-height: 1.8;
  max-width: 800px;
  margin: 0 auto;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .story-content {
    flex-direction: column;
    text-align: center;
  }
  
  .page-title {
    font-size: 2rem;
  }
  
  .section-title {
    font-size: 1.5rem;
  }
  
  .philosophy-grid {
    grid-template-columns: 1fr;
  }
}
</style>
