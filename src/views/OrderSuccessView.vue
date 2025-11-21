<template>
  <div class="success-container">
    <div class="success-content">
      <div class="success-icon">✓</div>
      <h1 class="success-title">订单创建成功！</h1>
      <p class="success-message">您的定制香水订单已成功提交，我们将尽快为您制作。</p>
      
      <div class="success-actions">
        <router-link to="/orders" class="btn btn-primary">
          查看订单
        </router-link>
        <router-link to="/" class="btn btn-secondary">
          返回首页
        </router-link>
        <router-link to="/customize" class="btn btn-secondary">
          继续定制
        </router-link>
      </div>
    </div>
  </div>
</template>

<style scoped>
.success-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 80vh;
  padding: 20px;
}

.success-content {
  text-align: center;
  background-color: white;
  padding: 50px;
  border-radius: 15px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
  max-width: 500px;
  width: 100%;
}

.success-icon {
  width: 100px;
  height: 100px;
  background-color: #4caf50;
  color: white;
  border-radius: 50%;
  display: flex;
  justify-content: center;
  align-items: center;
  font-size: 5rem;
  margin: 0 auto 30px;
  animation: scaleIn 0.5s ease-out;
}

.success-title {
  font-size: 2.2rem;
  color: #333;
  margin-bottom: 20px;
}

.success-message {
  font-size: 1.1rem;
  color: #666;
  line-height: 1.6;
  margin-bottom: 40px;
}

.success-actions {
  display: flex;
  gap: 20px;
  justify-content: center;
  flex-wrap: wrap;
}

.btn {
  padding: 12px 30px;
  border: none;
  border-radius: 25px;
  font-size: 1rem;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
  text-decoration: none;
  display: inline-block;
}

.btn-primary {
  background-color: #6a11cb;
  color: white;
}

.btn-primary:hover {
  background-color: #2575fc;
  transform: translateY(-2px);
  box-shadow: 0 4px 15px rgba(106, 17, 203, 0.3);
}

.btn-secondary {
  background-color: #f5f5f5;
  color: #333;
  border: 1px solid #ddd;
}

.btn-secondary:hover {
  background-color: #e0e0e0;
}

@keyframes scaleIn {
  from {
    transform: scale(0);
    opacity: 0;
  }
  to {
    transform: scale(1);
    opacity: 1;
  }
}

/* 响应式设计 */
@media (max-width: 600px) {
  .success-content {
    padding: 30px 20px;
  }
  
  .success-icon {
    width: 80px;
    height: 80px;
    font-size: 4rem;
  }
  
  .success-title {
    font-size: 1.8rem;
  }
  
  .success-actions {
    flex-direction: column;
    gap: 15px;
  }
  
  .btn {
    width: 100%;
  }
}
</style>