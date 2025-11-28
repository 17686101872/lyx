<template>
  <div class="checkout-container">
    <h1 class="page-title">结算订单</h1>
    
    <div class="checkout-content">
      <!-- 订单信息 -->
      <div class="order-summary">
        <h2 class="section-title">订单信息</h2>
        
        <div class="order-details">
          <div class="detail-item">
            <span class="detail-label">香水浓度：</span>
            <span class="detail-value">{{ getConcentrationName }}</span>
          </div>
          
          <div class="detail-item">
            <span class="detail-label">香料组合：</span>
            <div class="notes-combination">
              <div v-if="perfumeStore.notes.top.length > 0" class="note-group">
                <strong>前调：</strong>
                <span v-for="(note, index) in perfumeStore.notes.top" :key="note + '-top'" class="note-tag">
                  {{ note }}
                  {{ index < perfumeStore.notes.top.length - 1 ? '、' : '' }}
                </span>
              </div>
              <div v-if="perfumeStore.notes.middle.length > 0" class="note-group">
                <strong>中调：</strong>
                <span v-for="(note, index) in perfumeStore.notes.middle" :key="note + '-middle'" class="note-tag">
                  {{ note }}
                  {{ index < perfumeStore.notes.middle.length - 1 ? '、' : '' }}
                </span>
              </div>
              <div v-if="perfumeStore.notes.base.length > 0" class="note-group">
                <strong>后调：</strong>
                <span v-for="(note, index) in perfumeStore.notes.base" :key="note + '-base'" class="note-tag">
                  {{ note }}
                  {{ index < perfumeStore.notes.base.length - 1 ? '、' : '' }}
                </span>
              </div>
            </div>
          </div>
          
          <div class="detail-item">
            <span class="detail-label">容量：</span>
            <span class="detail-value">{{ perfumeStore.volume }}ml</span>
          </div>
          
          <div class="detail-item">
            <span class="detail-label">瓶型：</span>
            <div class="bottle-preview-container">
              <img 
                :src="getBottleStyleImage" 
                alt="{{ getBottleStyleName }}" 
                width="80" 
                height="120" 
                v-if="getBottleStyleImage"
              />
              <span class="detail-value">{{ getBottleStyleName }}</span>
            </div>
          </div>
          
          <div class="detail-item" v-if="perfumeStore.greetingCard.need">
            <span class="detail-label">贺卡：</span>
            <span class="detail-value">{{ getCardStyleName }}</span>
          </div>
          
          <div class="detail-item" v-if="perfumeStore.greetingCard.need && perfumeStore.greetingCard.content">
            <span class="detail-label">贺卡内容：</span>
            <div class="card-content">"{{ perfumeStore.greetingCard.content }}"</div>
          </div>
        </div>
      </div>
      
      <!-- 收货信息 -->
      <div class="shipping-info">
        <h2 class="section-title">收货信息</h2>
        
        <form @submit.prevent="handleCheckout">
          <div class="form-row">
            <div class="form-group">
              <label for="name">收货人姓名</label>
              <input 
                type="text" 
                id="name" 
                v-model="perfumeStore.orderInfo.name"
                placeholder="请输入收货人姓名"
                required
              />
            </div>
            
            <div class="form-group">
              <label for="phone">联系电话</label>
              <input 
                type="tel" 
                id="phone" 
                v-model="perfumeStore.orderInfo.phone"
                placeholder="请输入联系电话"
                required
              />
            </div>
          </div>
          
          <div class="form-group">
            <label for="address">收货地址</label>
            <textarea 
              id="address" 
              v-model="perfumeStore.orderInfo.address"
              placeholder="请输入详细收货地址"
              rows="3"
              required
            ></textarea>
          </div>
          
          <button type="submit" class="submit-btn">
            确认下单
          </button>
        </form>
      </div>
      
      <!-- 价格明细 -->
      <div class="price-details">
        <h2 class="section-title">价格明细</h2>
        
        <div class="price-breakdown">
          <div class="price-item">
            <span>香料费用（{{ perfumeStore.totalNotesCount }}种）</span>
            <span>¥{{ perfumeStore.totalNotesCount * 5 }}</span>
          </div>
          
          <div class="price-item">
            <span>容量倍率（{{ perfumeStore.volume }}ml）</span>
            <span>×{{ getVolumeMultiplier }}</span>
          </div>
          
          <div class="price-item" v-if="perfumeStore.greetingCard.need">
            <span>贺卡费用</span>
            <span>¥{{ perfumeStore.greetingCard.style === 'special' ? 10 : 5 }}</span>
          </div>
          
          <div class="price-total">
            <span>总计</span>
            <span>¥{{ perfumeStore.calculatePrice }}</span>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { useRouter } from 'vue-router'
import { usePerfumeStore } from '../stores/perfume'

const router = useRouter()
const perfumeStore = usePerfumeStore()

// 获取香水浓度名称
const getConcentrationName = computed(() => {
  const option = perfumeStore.concentrationOptions.find(opt => opt.id === perfumeStore.concentration)
  return option ? option.name : ''
})

// 获取香水瓶样式名称
const getBottleStyleName = computed(() => {
  const style = perfumeStore.bottleStyles.find(s => s.id === perfumeStore.bottleStyle)
  return style ? style.name : ''
})

// 获取香水瓶样式图片
const getBottleStyleImage = computed(() => {
  const style = perfumeStore.bottleStyles.find(s => s.id === perfumeStore.bottleStyle)
  return style ? style.image : null
})

// 获取贺卡样式名称
const getCardStyleName = computed(() => {
  const style = perfumeStore.cardStyles.find(s => s.id === perfumeStore.greetingCard.style)
  return style ? style.name : ''
})

// 获取容量倍率
const getVolumeMultiplier = computed(() => {
  const option = perfumeStore.volumeOptions.find(opt => opt.value === perfumeStore.volume)
  return option ? option.multiplier : 1
})

// 处理结算
function handleCheckout() {
  // 创建订单
  const order = perfumeStore.createOrder()
  
  // 跳转到订单成功页面
  router.push('/order-success')
}
</script>

<style scoped>
.checkout-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 20px;
}

.page-title {
  text-align: center;
  font-size: 2.5rem;
  color: #333;
  margin-bottom: 30px;
}

.checkout-content {
  display: grid;
  grid-template-columns: 2fr 1fr;
  gap: 30px;
}

.section-title {
  font-size: 1.5rem;
  color: #333;
  margin-bottom: 20px;
  padding-bottom: 10px;
  border-bottom: 2px solid #6a11cb;
}

/* 订单信息 */
.order-summary {
  background-color: white;
  padding: 25px;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
}

.order-details {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.detail-item {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.bottle-preview-container {
  display: flex;
  align-items: center;
  gap: 15px;
}

.bottle-preview-container img {
  border: 1px solid #e0e0e0;
  border-radius: 4px;
  background-color: white;
  padding: 5px;
}

.detail-label {
  font-weight: 500;
  color: #555;
}

.detail-value {
  color: #333;
  font-size: 1.1rem;
}

.notes-combination {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.note-group {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: 8px;
}

.note-tag {
  background-color: #f0f0f0;
  padding: 4px 8px;
  border-radius: 12px;
  font-size: 0.9rem;
}

.card-content {
  color: #666;
  font-style: italic;
  background-color: #f9f9f9;
  padding: 10px;
  border-radius: 5px;
}

/* 收货信息 */
.shipping-info {
  background-color: white;
  padding: 25px;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
}

.form-row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
  margin-bottom: 20px;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.form-group label {
  font-weight: 500;
  color: #555;
}

.form-group input,
.form-group textarea {
  padding: 12px;
  border: 1px solid #ddd;
  border-radius: 5px;
  font-size: 1rem;
  transition: border-color 0.3s ease;
}

.form-group input:focus,
.form-group textarea:focus {
  outline: none;
  border-color: #6a11cb;
  box-shadow: 0 0 0 3px rgba(106, 17, 203, 0.1);
}

.submit-btn {
  width: 100%;
  padding: 15px;
  background-color: #6a11cb;
  color: white;
  border: none;
  border-radius: 5px;
  font-size: 1.1rem;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
  margin-top: 20px;
}

.submit-btn:hover {
  background-color: #2575fc;
  transform: translateY(-2px);
  box-shadow: 0 4px 15px rgba(106, 17, 203, 0.3);
}

/* 价格明细 */
.price-details {
  grid-column: 2;
  background-color: white;
  padding: 25px;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
  position: sticky;
  top: 20px;
}

.price-breakdown {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.price-item {
  display: flex;
  justify-content: space-between;
  color: #666;
}

.price-total {
  display: flex;
  justify-content: space-between;
  font-size: 1.2rem;
  font-weight: bold;
  color: #333;
  padding-top: 15px;
  border-top: 1px solid #e0e0e0;
  margin-top: 10px;
}

.price-total span:last-child {
  color: #6a11cb;
  font-size: 1.4rem;
}

/* 响应式设计 */
@media (max-width: 992px) {
  .checkout-content {
    grid-template-columns: 1fr;
  }
  
  .price-details {
    grid-column: 1;
    position: static;
  }
}

@media (max-width: 600px) {
  .form-row {
    grid-template-columns: 1fr;
  }
}
</style>