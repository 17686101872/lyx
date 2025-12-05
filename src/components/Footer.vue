<template>
  <footer class="footer">
    <div class="container">
      <div class="footer-content">
        <div class="footer-logo">香氛定制</div>
        <div class="footer-links">
          <router-link to="/" class="footer-link">首页</router-link>
          <router-link to="/customize" class="footer-link">定制香水</router-link>
          <router-link to="/about" class="footer-link">关于我们</router-link>
          <router-link to="/orders" class="footer-link">我的订单</router-link>
        </div>
        <div class="footer-info">
          <p>© 2024 香氛定制. 保留所有权利.</p>
          <div class="footer-contact">
            <p>客服热线: 400-123-4567</p>
            <p>邮箱: support@perfume-custom.com</p>
          </div>
        </div>
      </div>
    </div>
  </footer>
</template>

<style scoped>
.footer {
  background-color: #333;
  color: white;
  padding: 30px 0;
}

.container {
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.footer-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 20px;
  text-align: center;
}

.footer-logo {
  font-size: 1.5rem;
  font-weight: bold;
  color: #fff;
}

.footer-links {
  display: flex;
  gap: 20px;
  flex-wrap: wrap;
  justify-content: center;
}

.footer-link {
  color: #fff;
  text-decoration: none;
  transition: color 0.3s ease;
  font-size: 1rem;
}

.footer-link:hover {
  color: #6a11cb;
}

.footer-info {
  font-size: 0.9rem;
  color: #ccc;
  line-height: 1.6;
}

.footer-contact {
  margin-top: 10px;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .footer-links {
    flex-direction: column;
    gap: 10px;
  }
  
  .footer-info {
    font-size: 0.8rem;
  }
}
</style>