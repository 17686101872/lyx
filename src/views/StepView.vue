<template>
  <div class="step-container">
    <h1>简单五步，定制专属香氛</h1>
    <div class="steps-wrapper">
      <div class="step-item">
        <div class="step-number">1</div>
        <h2>选择香调</h2>
        <p>从我们丰富的香调库中选择您喜欢的香调类型</p>
      </div>
      <div class="step-item">
        <div class="step-number">2</div>
        <h2>选择浓度</h2>
        <p>根据您的喜好选择适合的香水浓度</p>
      </div>
      <div class="step-item">
        <div class="step-number">3</div>
        <h2>选择容量</h2>
        <p>选择您需要的香水容量规格</p>
      </div>
      <div class="step-item">
        <div class="step-number">4</div>
        <h2>个性化定制</h2>
        <p>选择包装样式并添加个性化文字或图案</p>
      </div>
      <div class="step-item">
        <div class="step-number">5</div>
        <h2>确认订单</h2>
        <p>核对信息并完成支付</p>
      </div>
    </div>
    <div class="action-button">
      <router-link to="/customize" class="btn-primary">开始定制</router-link>
    </div>
  </div>
</template>

<script setup>
// 定制步骤页面组件
</script>

<style scoped>
.step-container {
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

.steps-wrapper {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 30px;
  margin-bottom: 40px;
}

.step-item {
  background-color: var(--bg-secondary);
  border-radius: 10px;
  padding: 25px;
  box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.step-item:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}

.step-number {
  width: 50px;
  height: 50px;
  background-color: var(--accent-primary);
  color: white;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 1.5rem;
  font-weight: bold;
  margin-bottom: 15px;
}

.step-item h2 {
  font-size: 1.25rem;
  margin-bottom: 10px;
  color: var(--text-primary);
}

.step-item p {
  color: var(--text-secondary);
  line-height: 1.6;
}

.action-button {
  text-align: center;
  margin-top: 40px;
}

.btn-primary {
  background-color: var(--accent-primary);
  color: white;
  padding: 15px 30px;
  border-radius: 50px;
  text-decoration: none;
  font-weight: bold;
  transition: all 0.3s ease;
  font-size: 1.1rem;
}

.btn-primary:hover {
  background-color: var(--accent-secondary);
  transform: scale(1.05);
}
</style>