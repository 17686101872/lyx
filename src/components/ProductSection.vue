<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useProductStore } from '../stores/product'

const router = useRouter()
const productStore = useProductStore()
const products = ref([])
const loading = ref(true)

// 获取产品列表
onMounted(async () => {
  try {
    loading.value = true
    const result = await productStore.getProducts()
    if (result.code === 0) {
      products.value = result.data || []
    }
  } catch (error) {
    console.error('获取产品列表失败:', error)
  } finally {
    loading.value = false
  }
})

// 查看产品详情
function viewProduct(productId) {
  router.push(`/fragrance-detail/${productId}`)
}

// 添加到购物车
async function addToCart(product) {
  try {
    await productStore.addToCart({
      productId: product.id,
      quantity: 1
    })
    alert('已添加到购物车')
  } catch (error) {
    alert('添加失败，请先登录')
  }
}
</script>

<template>
  <section class="product-section">
    <div class="container">
      <h2 class="section-title">香水商城</h2>
      <p class="section-subtitle">精选优质成品香水，为您带来独特的香氛体验</p>
      
      <div v-if="loading" class="loading">
        <div class="spinner"></div>
        <p>加载中...</p>
      </div>
      
      <div v-else-if="products.length === 0" class="empty-state">
        <p>暂无产品，请稍后再试</p>
      </div>
      
      <div v-else class="products-grid">
        <div 
          v-for="product in products" 
          :key="product.id" 
          class="product-card"
          @click="viewProduct(product.id)"
        >
          <div class="product-image-wrapper">
            <img 
              :src="product.productImage || 'https://via.placeholder.com/300x300'" 
              :alt="product.productName"
              class="product-image"
            >
            <div class="product-badge" v-if="product.status === 1">热卖</div>
          </div>
          <div class="product-info">
            <h3 class="product-name">{{ product.productName }}</h3>
            <p class="product-brand">{{ product.brand }}</p>
            <p class="product-description">{{ product.productDescription }}</p>
            <div class="product-meta">
              <span class="fragrance-type">{{ product.fragranceType }}</span>
              <span class="volume">{{ product.volume }}ml</span>
            </div>
            <div class="product-footer">
              <div class="product-price">
                <span class="currency">¥</span>
                <span class="price-value">{{ product.price }}</span>
              </div>
              <button class="add-cart-btn" @click.stop="addToCart(product)">
                <span>+</span>
              </button>
            </div>
          </div>
        </div>
      </div>
      
      <div class="view-more">
        <button class="view-more-btn" @click="router.push('/fragrance')">查看全部产品</button>
      </div>
    </div>
  </section>
</template>

<style scoped>
.container {
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.section-title {
  text-align: center;
  font-size: 2.2rem;
  color: #333;
  margin-bottom: 10px;
}

.section-subtitle {
  text-align: center;
  color: #666;
  margin-bottom: 50px;
  font-size: 1.1rem;
}

/* 加载状态 */
.loading {
  text-align: center;
  padding: 50px;
}

.spinner {
  width: 40px;
  height: 40px;
  border: 4px solid #f3f3f3;
  border-top: 4px solid #6a11cb;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin: 0 auto 20px;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 50px;
  color: #999;
}

/* 产品网格 */
.products-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 30px;
}

/* 产品卡片 */
.product-card {
  background-color: white;
  border-radius: 15px;
  overflow: hidden;
  box-shadow: 0 2px 15px rgba(0, 0, 0, 0.08);
  transition: transform 0.3s ease, box-shadow 0.3s ease;
  cursor: pointer;
}

.product-card:hover {
  transform: translateY(-8px);
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
}

.product-image-wrapper {
  position: relative;
  width: 100%;
  height: 250px;
  overflow: hidden;
}

.product-image {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s ease;
}

.product-card:hover .product-image {
  transform: scale(1.05);
}

.product-badge {
  position: absolute;
  top: 15px;
  right: 15px;
  background: linear-gradient(135deg, #ff6b6b 0%, #ee5a5a 100%);
  color: white;
  padding: 5px 15px;
  border-radius: 20px;
  font-size: 0.8rem;
  font-weight: bold;
}

.product-info {
  padding: 20px;
}

.product-name {
  font-size: 1.3rem;
  font-weight: bold;
  color: #333;
  margin-bottom: 8px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.product-brand {
  font-size: 0.95rem;
  color: #6a11cb;
  margin-bottom: 10px;
}

.product-description {
  color: #666;
  font-size: 0.9rem;
  line-height: 1.5;
  margin-bottom: 12px;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.product-meta {
  display: flex;
  gap: 10px;
  margin-bottom: 15px;
}

.fragrance-type,
.volume {
  background-color: #f5f5f5;
  padding: 4px 12px;
  border-radius: 15px;
  font-size: 0.8rem;
  color: #666;
}

.product-footer {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.product-price {
  display: flex;
  align-items: baseline;
}

.currency {
  font-size: 1rem;
  color: #ff6b6b;
}

.price-value {
  font-size: 1.8rem;
  font-weight: bold;
  color: #ff6b6b;
}

.add-cart-btn {
  width: 45px;
  height: 45px;
  background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
  border: none;
  border-radius: 50%;
  color: white;
  font-size: 1.5rem;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  justify-content: center;
  align-items: center;
}

.add-cart-btn:hover {
  transform: scale(1.1);
  box-shadow: 0 5px 15px rgba(106, 17, 203, 0.4);
}

/* 查看更多 */
.view-more {
  text-align: center;
  margin-top: 40px;
}

.view-more-btn {
  background: linear-gradient(135deg, #6a11cb 0%, #2575fc 100%);
  color: white;
  border: none;
  padding: 12px 35px;
  font-size: 1rem;
  border-radius: 30px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.view-more-btn:hover {
  transform: translateY(-3px);
  box-shadow: 0 8px 20px rgba(106, 17, 203, 0.3);
}

/* 响应式设计 */
@media (max-width: 768px) {
  .section-title {
    font-size: 1.8rem;
  }
  
  .products-grid {
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: 20px;
  }
  
  .product-image-wrapper {
    height: 220px;
  }
}

@media (max-width: 480px) {
  .products-grid {
    grid-template-columns: 1fr;
  }
}
</style>