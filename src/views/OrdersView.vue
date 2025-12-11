<template>
  <div class="orders-container">
    <h1 class="page-title">我的订单</h1>
    
    <div v-if="orders.length === 0" class="empty-orders">
      <div class="empty-icon">📦</div>
      <p>您还没有订单</p>
      <router-link to="/customize" class="btn btn-primary">
        去定制香水
      </router-link>
    </div>
    
    <div v-else class="orders-list">
      <div 
        v-for="order in orders" 
        :key="order.id"
        class="order-card"
      >
        <div class="order-header">
          <div class="order-id">订单号：{{ order.id }}</div>
          <div class="order-date">{{ order.date }}</div>
        </div>
        
        <div class="order-content">
          <div class="order-details">
            <div class="detail-row">
              <span class="detail-label">香水类型：</span>
              <span class="detail-value">{{ getConcentrationName(order.concentration) }}</span>
            </div>
            
            <div class="detail-row">
              <span class="detail-label">容量：</span>
              <span class="detail-value">{{ order.volume }}ml</span>
            </div>
            
            <div class="detail-row">
              <span class="detail-label">瓶型：</span>
              <div class="bottle-preview-container">
                <img 
                  :src="getBottleStyleImage(order.bottleStyle)" 
                  alt="{{ getBottleStyleName(order.bottleStyle) }}" 
                  width="60" 
                  height="90" 
                />
                <span class="detail-value">{{ getBottleStyleName(order.bottleStyle) }}</span>
              </div>
            </div>
            
            <div class="detail-row">
              <span class="detail-label">香料组合：</span>
              <div class="notes-preview">
                <div v-if="order.notes.top.length > 0" class="note-preview">
                  <span class="note-type">前调：</span>
                  <span>{{ order.notes.top.slice(0, 3).join('、') }}{{ order.notes.top.length > 3 ? '...' : '' }}</span>
                </div>
                <div v-if="order.notes.middle.length > 0" class="note-preview">
                  <span class="note-type">中调：</span>
                  <span>{{ order.notes.middle.slice(0, 3).join('、') }}{{ order.notes.middle.length > 3 ? '...' : '' }}</span>
                </div>
                <div v-if="order.notes.base.length > 0" class="note-preview">
                  <span class="note-type">后调：</span>
                  <span>{{ order.notes.base.slice(0, 3).join('、') }}{{ order.notes.base.length > 3 ? '...' : '' }}</span>
                </div>
              </div>
            </div>
            
            <div v-if="order.greetingCard.need" class="detail-row">
              <span class="detail-label">贺卡：</span>
              <span class="detail-value">{{ getCardStyleName(order.greetingCard.style) }}</span>
            </div>
            
            <div class="detail-row">
              <span class="detail-label">收货人：</span>
              <span class="detail-value">{{ order.orderInfo.name }} {{ order.orderInfo.phone }}</span>
            </div>
            
            <div class="detail-row">
              <span class="detail-label">收货地址：</span>
              <span class="detail-value">{{ order.orderInfo.address }}</span>
            </div>
          </div>
          
          <div class="order-summary">
            <div class="order-status" :class="getStatusClass(order.status)">
              {{ order.status }}
            </div>
            
            <div class="order-price">
              ¥{{ order.totalPrice }}
            </div>
            
            <button class="btn btn-secondary" @click="showOrderDetails(order)">
              查看详情
            </button>
          </div>
        </div>
      </div>
    </div>
    
    <!-- 订单详情弹窗 -->
    <div v-if="showDetails" class="modal-overlay" @click="closeDetails">
      <div class="modal-content" @click.stop>
        <div class="modal-header">
          <h2>订单详情</h2>
          <button class="close-btn" @click="closeDetails">×</button>
        </div>
        
        <div class="modal-body" v-if="selectedOrder">
          <div class="order-detail-section">
            <h3>订单信息</h3>
            <div class="detail-grid">
              <div class="detail-item">
                <span class="label">订单号</span>
                <span class="value">{{ selectedOrder.id }}</span>
              </div>
              <div class="detail-item">
                <span class="label">下单时间</span>
                <span class="value">{{ selectedOrder.date }}</span>
              </div>
              <div class="detail-item">
                <span class="label">订单状态</span>
                <span class="value" :class="getStatusClass(selectedOrder.status)">{{ selectedOrder.status }}</span>
              </div>
              <div class="detail-item">
                <span class="label">总金额</span>
                <span class="value price">{{ selectedOrder.totalPrice }}</span>
              </div>
            </div>
          </div>
          
          <div class="order-detail-section">
            <h3>香水详情</h3>
            <div class="perfume-details">
              <div class="detail-row">
                <span class="label">香水类型</span>
                <span class="value">{{ getConcentrationName(selectedOrder.concentration) }}</span>
              </div>
              <div class="detail-row">
                <span class="label">容量</span>
                <span class="value">{{ selectedOrder.volume }}ml</span>
              </div>
              <div class="detail-row">
                <span class="label">瓶型</span>
                <div class="bottle-preview-container">
                  <img 
                    :src="getBottleStyleImage(selectedOrder.bottleStyle)" 
                    alt="{{ getBottleStyleName(selectedOrder.bottleStyle) }}" 
                    width="70" 
                    height="105" 
                  />
                  <span class="value">{{ getBottleStyleName(selectedOrder.bottleStyle) }}</span>
                </div>
              </div>
              
              <div class="detail-row notes-section">
                <span class="label">香料组合</span>
                <div class="notes-container">
                  <div v-if="selectedOrder.notes.top.length > 0" class="note-group">
                    <h4>前调</h4>
                    <div class="note-tags">
                      <span v-for="note in selectedOrder.notes.top" :key="note + '-top'" class="note-tag">
                        {{ note }}
                      </span>
                    </div>
                  </div>
                  
                  <div v-if="selectedOrder.notes.middle.length > 0" class="note-group">
                    <h4>中调</h4>
                    <div class="note-tags">
                      <span v-for="note in selectedOrder.notes.middle" :key="note + '-middle'" class="note-tag">
                        {{ note }}
                      </span>
                    </div>
                  </div>
                  
                  <div v-if="selectedOrder.notes.base.length > 0" class="note-group">
                    <h4>后调</h4>
                    <div class="note-tags">
                      <span v-for="note in selectedOrder.notes.base" :key="note + '-base'" class="note-tag">
                        {{ note }}
                      </span>
                    </div>
                  </div>
                </div>
              </div>
              
              <div v-if="selectedOrder.greetingCard.need" class="detail-row">
                <span class="label">贺卡</span>
                <div class="card-info">
                  <div class="card-style">{{ getCardStyleName(selectedOrder.greetingCard.style) }}</div>
                  <div v-if="selectedOrder.greetingCard.content" class="card-content">
                    {{ selectedOrder.greetingCard.content }}
                  </div>
                </div>
              </div>
            </div>
          </div>
          
          <div class="order-detail-section">
            <h3>收货信息</h3>
            <div class="shipping-details">
              <div class="detail-row">
                <span class="label">收货人</span>
                <span class="value">{{ selectedOrder.orderInfo.name }}</span>
              </div>
              <div class="detail-row">
                <span class="label">联系电话</span>
                <span class="value">{{ selectedOrder.orderInfo.phone }}</span>
              </div>
              <div class="detail-row">
                <span class="label">收货地址</span>
                <span class="value">{{ selectedOrder.orderInfo.address }}</span>
              </div>
            </div>
          </div>
          
          <div class="order-detail-section">
            <h3>订单进度</h3>
            <div class="order-progress">
              <div 
                v-for="(step, index) in orderProgressSteps" 
                :key="step.status"
                class="progress-step"
                :class="{
                  'step-active': isStepActive(step.status),
                  'step-completed': isStepCompleted(step.status)
                }"
              >
                <div class="step-number">{{ index + 1 }}</div>
                <div class="step-content">
                  <div class="step-text" v-if="isStepCompleted(step.status) || isStepActive(step.status)">
                    {{ isStepCompleted(step.status) ? step.completedText : step.currentText }}
                  </div>
                  <div class="step-status">{{ step.status }}</div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import { usePerfumeStore } from '../stores/perfume'

const perfumeStore = usePerfumeStore()
const orders = ref([])
const showDetails = ref(false)
const selectedOrder = ref(null)

// 获取所有订单
function fetchOrders() {
  const ordersData = JSON.parse(localStorage.getItem('orders') || '[]')
  orders.value = ordersData.reverse() // 按时间倒序排列
}

// 获取香水浓度名称
function getConcentrationName(concentrationId) {
  const option = perfumeStore.concentrationOptions.find(opt => opt.id === concentrationId)
  return option ? option.name : ''
}

// 获取香水瓶样式名称
function getBottleStyleName(styleId) {
  const style = perfumeStore.bottleStyles.find(s => s.id === styleId)
  return style ? style.name : ''
}

// 获取香水瓶样式图片
function getBottleStyleImage(styleId) {
  const style = perfumeStore.bottleStyles.find(s => s.id === styleId)
  return style ? style.image : ''
}

// 获取贺卡样式名称
function getCardStyleName(styleId) {
  const style = perfumeStore.cardStyles.find(s => s.id === styleId)
  return style ? style.name : ''
}

// 获取状态样式类
function getStatusClass(status) {
  switch (status) {
    case '待接单':
      return 'status-waiting'
    case '待调香':
      return 'status-preparing'
    case '待发货':
      return 'status-pending'
    case '待收货':
      return 'status-shipping'
    case '待评价':
      return 'status-to-review'
    case '已完成':
      return 'status-completed'
    case '已取消':
      return 'status-cancelled'
    default:
      return ''
  }
}

// 订单进度步骤
const orderProgressSteps = [
  { 
    status: '待接单', 
    text: '等待商家接单',
    completedText: '已接单~',
    currentText: '商家正在处理您的订单~'
  },
  { 
    status: '待调香', 
    text: '正在调配香水',
    completedText: '大师已完成调香~',
    currentText: '调香师正在精心调配您的香水~'
  },
  { 
    status: '待发货', 
    text: '等待商家发货',
    completedText: '商品已打包完成~',
    currentText: '正在打包中~'
  },
  { 
    status: '待收货', 
    text: '商品正在配送',
    completedText: '商品已送达~',
    currentText: '快递小哥正在配送中~'
  },
  { 
    status: '待评价', 
    text: '等待用户评价',
    completedText: '感谢您的评价~',
    currentText: '期待您的评价~'
  },
  { 
    status: '已完成', 
    text: '订单已完成',
    completedText: '订单已圆满完成~',
    currentText: '订单已圆满完成~'
  }
]

// 判断步骤是否激活
function isStepActive(status) {
  return selectedOrder.value && selectedOrder.value.status === status
}

// 判断步骤是否已完成
function isStepCompleted(status) {
  if (!selectedOrder.value) return false
  
  const currentIndex = orderProgressSteps.findIndex(step => step.status === selectedOrder.value.status)
  const stepIndex = orderProgressSteps.findIndex(step => step.status === status)
  
  return stepIndex < currentIndex
}

// 显示订单详情
function showOrderDetails(order) {
  selectedOrder.value = order
  showDetails.value = true
}

// 关闭详情弹窗
function closeDetails() {
  showDetails.value = false
  selectedOrder.value = null
}

// 组件挂载时获取订单
onMounted(() => {
  fetchOrders()
})
</script>

<style scoped>
.orders-container {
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

/* 空订单状态 */
.empty-orders {
  text-align: center;
  padding: 60px 20px;
  background-color: white;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
}

.empty-icon {
  font-size: 4rem;
  margin-bottom: 20px;
}

.empty-orders p {
  font-size: 1.2rem;
  color: #666;
  margin-bottom: 30px;
}

/* 订单列表 */
.orders-list {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.order-card {
  background-color: white;
  border-radius: 10px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
  overflow: hidden;
  transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.order-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 5px 20px rgba(0, 0, 0, 0.1);
}

.order-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 20px;
  background-color: #f8f9fa;
  border-bottom: 1px solid #e9ecef;
}

.order-id {
  font-weight: 500;
  color: #495057;
}

.order-date {
  color: #6c757d;
  font-size: 0.9rem;
}

.order-content {
  display: grid;
  grid-template-columns: 1fr 200px;
  gap: 20px;
  padding: 20px;
}

.order-details {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.detail-row {
  display: flex;
  gap: 10px;
}

.detail-label {
  font-weight: 500;
  color: #495057;
  min-width: 100px;
}

.detail-value {
  color: #212529;
  flex: 1;
}

.bottle-preview-container {
  display: flex;
  align-items: center;
  gap: 10px;
  flex: 1;
}

.bottle-preview-container img {
  border: 1px solid #e0e0e0;
  border-radius: 4px;
  background-color: white;
  padding: 5px;
  object-fit: contain;
}

.notes-preview {
  display: flex;
  flex-direction: column;
  gap: 5px;
  flex: 1;
}

.note-preview {
  display: flex;
  gap: 5px;
}

.note-type {
  font-weight: 500;
  color: #6a11cb;
}

.order-summary {
  display: flex;
  flex-direction: column;
  gap: 15px;
  align-items: center;
  padding: 10px;
  background-color: #f8f9fa;
  border-radius: 5px;
}

.order-status {
  padding: 5px 15px;
  border-radius: 15px;
  font-weight: 500;
  font-size: 0.9rem;
}

.status-waiting {
  background-color: #e2e3e5;
  color: #383d41;
}

.status-preparing {
  background-color: #d1ecf1;
  color: #0c5460;
}

.status-pending {
  background-color: #fff3cd;
  color: #856404;
}

.status-shipping {
  background-color: #cce5ff;
  color: #004085;
}

.status-to-review {
  background-color: #fff3cd;
  color: #856404;
}

.status-completed {
  background-color: #d4edda;
  color: #155724;
}

.status-cancelled {
  background-color: #f8d7da;
  color: #721c24;
}

/* 订单进度样式 */
.order-progress {
  display: flex;
  flex-direction: column;
  gap: 15px;
  margin-top: 20px;
}

.progress-step {
  display: flex;
  align-items: center;
  gap: 15px;
  padding: 15px;
  border-radius: 8px;
  background-color: #f8f9fa;
  transition: all 0.3s ease;
}

.step-number {
  width: 30px;
  height: 30px;
  border-radius: 50%;
  background-color: #dee2e6;
  color: #495057;
  display: flex;
  justify-content: center;
  align-items: center;
  font-weight: bold;
  flex-shrink: 0;
}

.step-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.step-text {
  color: #6c757d;
  font-weight: 500;
  font-size: 0.95rem;
}

.step-status {
  padding: 4px 12px;
  border-radius: 15px;
  font-size: 0.8rem;
  font-weight: 500;
  align-self: flex-start;
}

/* 进度步骤状态 */
.step-completed {
  background-color: #e8f5e9;
  border-left: 4px solid #4caf50;
}

.step-completed .step-number {
  background-color: #4caf50;
  color: white;
}

.step-completed .step-text {
  color: #2e7d32;
}

.step-active {
  background-color: #e3f2fd;
  border-left: 4px solid #2196f3;
}

.step-active .step-number {
  background-color: #2196f3;
  color: white;
}

.step-active .step-text {
  color: #1565c0;
}

.order-price {
  font-size: 1.5rem;
  font-weight: bold;
  color: #6a11cb;
}

.btn {
  padding: 8px 20px;
  border: none;
  border-radius: 20px;
  font-size: 0.9rem;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  text-decoration: none;
}

.btn-primary {
  background-color: #6a11cb;
  color: white;
}

.btn-primary:hover {
  background-color: #2575fc;
}

.btn-secondary {
  background-color: #e9ecef;
  color: #495057;
}

.btn-secondary:hover {
  background-color: #dee2e6;
}

/* 弹窗样式 */
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: rgba(0, 0, 0, 0.5);
  display: flex;
  justify-content: center;
  align-items: center;
  z-index: 1000;
  padding: 20px;
}

.modal-content {
  background-color: white;
  border-radius: 10px;
  width: 100%;
  max-width: 800px;
  max-height: 90vh;
  overflow-y: auto;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.2);
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px;
  border-bottom: 1px solid #e9ecef;
}

.modal-header h2 {
  margin: 0;
  color: #333;
}

.close-btn {
  background: none;
  border: none;
  font-size: 1.5rem;
  cursor: pointer;
  color: #666;
  width: 30px;
  height: 30px;
  display: flex;
  justify-content: center;
  align-items: center;
  border-radius: 50%;
  transition: background-color 0.3s ease;
}

.close-btn:hover {
  background-color: #f0f0f0;
}

.modal-body {
  padding: 20px;
}

.modal-body .bottle-preview-container {
  display: flex;
  align-items: center;
  gap: 10px;
  flex: 1;
}

.modal-body .bottle-preview-container img {
  border: 1px solid #e0e0e0;
  border-radius: 4px;
  background-color: white;
  padding: 5px;
  object-fit: contain;
}

.order-detail-section {
  margin-bottom: 30px;
}

.order-detail-section h3 {
  margin-bottom: 15px;
  color: #333;
  font-size: 1.3rem;
  border-left: 4px solid #6a11cb;
  padding-left: 10px;
}

.detail-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 15px;
}

.perfume-details,
.shipping-details {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.perfume-details .detail-row,
.shipping-details .detail-row {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.perfume-details .label,
.shipping-details .label,
.detail-grid .label {
  font-weight: 500;
  color: #495057;
  font-size: 0.9rem;
}

.perfume-details .value,
.shipping-details .value,
.detail-grid .value {
  color: #212529;
}

.detail-grid .value.price {
  font-size: 1.2rem;
  font-weight: bold;
  color: #6a11cb;
}

.notes-section .notes-container {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.note-group h4 {
  margin: 0 0 10px 0;
  color: #6a11cb;
  font-size: 1rem;
}

.note-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.note-tag {
  background-color: #e3f2fd;
  color: #1565c0;
  padding: 4px 12px;
  border-radius: 15px;
  font-size: 0.9rem;
}

.card-info {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.card-style {
  font-weight: 500;
  color: #6a11cb;
}

.card-content {
  background-color: #f8f9fa;
  padding: 10px;
  border-radius: 5px;
  font-style: italic;
  color: #666;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .order-content {
    grid-template-columns: 1fr;
  }
  
  .order-summary {
    flex-direction: row;
    justify-content: space-between;
  }
  
  .detail-row {
    flex-direction: column;
    gap: 5px;
  }
  
  .detail-label {
    min-width: auto;
  }
}
</style>