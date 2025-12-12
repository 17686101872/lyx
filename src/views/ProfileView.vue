<script setup>
import { ref, onMounted, computed } from 'vue'
import { useAuthStore } from '../stores/auth'
import { useRouter } from 'vue-router'

const router = useRouter()
const authStore = useAuthStore()
const isEditing = ref(false)
const showVipModal = ref(false)

// 用户信息表单
const userForm = ref({
  username: '',
  bio: '',
  birthday: '',
  gender: '',
  zodiac: '',
  avatar: ''
})

// 会员价格
const vipPrices = {
  monthly: 30,
  yearly: 200
}

// 新增：选中的会员套餐类型
const selectedVipPackage = ref(null)
// 新增：显示收款图片的状态
const showPaymentImage = ref(false)

// 初始化用户信息
onMounted(() => {
  if (!authStore.isAuthenticated) {
    router.push('/login')
    return
  }
  
  // 检查会员是否过期
  authStore.checkVipExpiry()
  
  // 填充表单
  userForm.value = {
    username: authStore.user.username,
    bio: authStore.user.bio || '',
    birthday: authStore.user.birthday || '',
    gender: authStore.user.gender || '',
    zodiac: authStore.user.zodiac || '',
    avatar: authStore.user.avatar || ''
  }
})

// 计算会员过期时间
const vipExpiryDate = computed(() => {
  if (!authStore.user.vipExpires) return null
  return new Date(authStore.user.vipExpires)
})

// 计算会员剩余天数
const vipDaysLeft = computed(() => {
  if (!vipExpiryDate.value) return 0
  const now = new Date()
  const diffTime = vipExpiryDate.value - now
  const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24))
  return Math.max(0, diffDays)
})

// 开始编辑
function startEditing() {
  isEditing.value = true
}

// 取消编辑
function cancelEditing() {
  isEditing.value = false
  // 重置表单
  userForm.value = {
    username: authStore.user.username,
    bio: authStore.user.bio || '',
    birthday: authStore.user.birthday || '',
    gender: authStore.user.gender || '',
    zodiac: authStore.user.zodiac || '',
    avatar: authStore.user.avatar || ''
  }
}

// 保存用户信息
function saveUserInfo() {
  authStore.updateUserInfo(userForm.value)
  isEditing.value = false
}

// 处理头像上传
function handleAvatarUpload(e) {
  const file = e.target.files[0]
  if (file) {
    const reader = new FileReader()
    reader.onload = (event) => {
      userForm.value.avatar = event.target.result
    }
    reader.readAsDataURL(file)
  }
}

// 打开会员购买模态框
function openVipModal() {
  showVipModal.value = true
  selectedVipPackage.value = null
  showPaymentImage.value = false
}

// 关闭会员购买模态框
function closeVipModal() {
  showVipModal.value = false
  selectedVipPackage.value = null
  showPaymentImage.value = false
}

// 新增：选择会员套餐
function selectVipPackage(type) {
  selectedVipPackage.value = type
  showPaymentImage.value = true
}

// 新增：已完成支付
function completePayment() {
  if (!selectedVipPackage.value) return
  
  const success = authStore.purchaseVip(selectedVipPackage.value)
  if (success) {
    alert('会员购买成功！')
    closeVipModal()
  } else {
    alert('购买失败，请重试。')
  }
}

// 新增：取消支付
function cancelPayment() {
  selectedVipPackage.value = null
  showPaymentImage.value = false
}
</script>

<template>
  <div class="profile-container">
    <div class="container">
      <h1>个人中心</h1>
      
      <!-- 用户基本信息 -->
      <div class="profile-section">
        <div class="section-header">
          <h2>基本信息</h2>
          <div class="actions">
            <button v-if="!isEditing" class="edit-btn" @click="startEditing">编辑资料</button>
            <button v-if="isEditing" class="save-btn" @click="saveUserInfo">保存</button>
            <button v-if="isEditing" class="cancel-btn" @click="cancelEditing">取消</button>
          </div>
        </div>
        
        <div class="profile-info">
          <!-- 头像 -->
          <div class="avatar-section">
            <div class="avatar-preview" :style="{ backgroundImage: userForm.avatar ? `url(${userForm.avatar})` : 'none' }">
              <span v-if="!userForm.avatar">{{ userForm.username.charAt(0).toUpperCase() }}</span>
            </div>
            <div class="avatar-upload" v-if="isEditing">
              <input type="file" id="avatar-input" accept="image/*" @change="handleAvatarUpload" style="display: none;">
              <button class="upload-btn" @click="$refs.avatarInput.click()">上传头像</button>
            </div>
          </div>
          
          <!-- 用户信息表单 -->
          <div class="user-info-form">
            <div class="form-group">
              <label>昵称</label>
              <input v-if="isEditing" v-model="userForm.username" type="text" class="form-input">
              <span v-else class="form-value">{{ userForm.username }}</span>
            </div>
            
            <div class="form-group">
              <label>邮箱</label>
              <span class="form-value">{{ authStore.user.email }}</span>
            </div>
            
            <div class="form-group">
              <label>签名</label>
              <textarea v-if="isEditing" v-model="userForm.bio" class="form-textarea" rows="3"></textarea>
              <span v-else class="form-value">{{ userForm.bio || '未设置' }}</span>
            </div>
            
            <div class="form-group">
              <label>生日</label>
              <input v-if="isEditing" v-model="userForm.birthday" type="date" class="form-input">
              <span v-else class="form-value">{{ userForm.birthday || '未设置' }}</span>
            </div>
            
            <div class="form-group">
              <label>性别</label>
              <select v-if="isEditing" v-model="userForm.gender" class="form-input">
                <option value="">请选择</option>
                <option value="male">男</option>
                <option value="female">女</option>
                <option value="other">其他</option>
              </select>
              <span v-else class="form-value">{{ userForm.gender ? userForm.gender : '未设置' }}</span>
            </div>
            
            <div class="form-group">
              <label>星座</label>
              <select v-if="isEditing" v-model="userForm.zodiac" class="form-input">
                <option value="">请选择</option>
                <option value="aries">白羊座</option>
                <option value="taurus">金牛座</option>
                <option value="gemini">双子座</option>
                <option value="cancer">巨蟹座</option>
                <option value="leo">狮子座</option>
                <option value="virgo">处女座</option>
                <option value="libra">天秤座</option>
                <option value="scorpio">天蝎座</option>
                <option value="sagittarius">射手座</option>
                <option value="capricorn">摩羯座</option>
                <option value="aquarius">水瓶座</option>
                <option value="pisces">双鱼座</option>
              </select>
              <span v-else class="form-value">{{ userForm.zodiac ? userForm.zodiac : '未设置' }}</span>
            </div>
          </div>
        </div>
      </div>
      
      <!-- 会员信息 -->
      <div class="profile-section">
        <div class="section-header">
          <h2>会员信息</h2>
        </div>
        
        <div class="vip-info">
          <div class="vip-status" :class="{ 'vip-active': authStore.user.isVip }">
            <h3>{{ authStore.user.isVip ? 'VIP会员' : '普通会员' }}</h3>
            <p v-if="authStore.user.isVip">
              {{ authStore.user.vipType === 'monthly' ? '月卡会员' : '年卡会员' }}
              <br>
              到期时间: {{ vipExpiryDate ? vipExpiryDate.toLocaleDateString() : '永久' }}
              <br>
              剩余天数: {{ vipDaysLeft }}天
            </p>
            <p v-else>升级会员享受更多权益</p>
          </div>
          
          <button v-if="!authStore.user.isVip" class="upgrade-vip-btn" @click="openVipModal">
            立即升级
          </button>
          <button v-else class="renew-vip-btn" @click="openVipModal">
            续费会员
          </button>
        </div>
        
        <!-- 会员权益 -->
        <div class="vip-benefits">
          <h3>会员权益</h3>
          <ul>
            <li><strong>免费贺卡</strong>: 月卡和年卡用户定制香水贺卡免费</li>
            <li><strong>大师咨询</strong>: 获得大师1v1咨询指导搭配定制香水服务</li>
            <li><strong>订单加急</strong>: 月卡和年卡用户订单加急优先处理</li>
            <li><strong>节日礼物</strong>: 年卡用户每年可获得圣诞节礼物和生日礼物</li>
          </ul>
        </div>
      </div>
    </div>
    
    <!-- 会员购买模态框 -->
    <div class="modal-overlay" v-if="showVipModal" @click="closeVipModal">
      <div class="modal-content" @click.stop>
        <div class="modal-header">
          <h3>{{ showPaymentImage ? '请完成支付' : '选择会员套餐' }}</h3>
          <button class="close-btn" @click="closeVipModal">&times;</button>
        </div>
        
        <div class="modal-body">
          <!-- 套餐选择界面 -->
          <div v-if="!showPaymentImage" class="vip-packages">
            <div class="vip-package" :class="{ 'selected': selectedVipPackage === 'monthly' }" @click="selectVipPackage('monthly')">
              <div class="package-header">
                <h4>月卡会员</h4>
                <span class="package-price">¥{{ vipPrices.monthly }}/月</span>
              </div>
              <div class="package-benefits">
                <ul>
                  <li>贺卡免费</li>
                  <li>大师咨询</li>
                  <li>订单加急</li>
                </ul>
              </div>
              <button class="select-package-btn">选择月卡</button>
            </div>
            
            <div class="vip-package yearly" :class="{ 'selected': selectedVipPackage === 'yearly' }" @click="selectVipPackage('yearly')">
              <div class="package-header">
                <h4>年卡会员</h4>
                <span class="package-price">¥{{ vipPrices.yearly }}/年</span>
                <span class="package-saving">节省 ¥160</span>
              </div>
              <div class="package-benefits">
                <ul>
                  <li>贺卡免费</li>
                  <li>大师咨询</li>
                  <li>订单加急</li>
                  <li>节日礼物</li>
                </ul>
              </div>
              <button class="select-package-btn">选择年卡</button>
            </div>
          </div>
          
          <!-- 收款图片和支付按钮界面 -->
          <div v-else class="payment-section">
            <div class="payment-info">
              <h4>您选择的是：{{ selectedVipPackage === 'monthly' ? '月卡会员' : '年卡会员' }}</h4>
              <p>金额：¥{{ selectedVipPackage === 'monthly' ? vipPrices.monthly : vipPrices.yearly }}</p>
              <p>请通过下方二维码完成支付</p>
            </div>
            
            <div class="payment-image">
              <img v-if="selectedVipPackage === 'monthly'" src="../assets/月卡收款.png" alt="月卡收款码" />
              <img v-else-if="selectedVipPackage === 'yearly'" src="../assets/年卡收款.png" alt="年卡收款码" />
            </div>
            
            <div class="payment-actions">
              <button class="payment-btn complete" @click="completePayment">已完成支付</button>
              <button class="payment-btn cancel" @click="cancelPayment">取消支付</button>
            </div>
          </div>
        </div>
      </div>
    </div>
    
    <!-- 隐藏的文件输入 -->
    <input ref="avatarInput" type="file" id="avatar-input" accept="image/*" @change="handleAvatarUpload" style="display: none;">
  </div>
</template>

<style scoped>
.profile-container {
  min-height: 100vh;
  background-color: #f8f9fa;
  padding: 50px 0;
}

.container {
  width: 100%;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

h1 {
  text-align: center;
  color: #333;
  margin-bottom: 40px;
}

.profile-section {
  background-color: white;
  border-radius: 10px;
  box-shadow: 0 2px 15px rgba(0, 0, 0, 0.1);
  padding: 30px;
  margin-bottom: 30px;
}

.section-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 20px;
  padding-bottom: 15px;
  border-bottom: 1px solid #eee;
}

.section-header h2 {
  color: #333;
  margin: 0;
}

.actions {
  display: flex;
  gap: 10px;
}

.edit-btn, .save-btn, .cancel-btn {
  padding: 8px 20px;
  border: none;
  border-radius: 5px;
  cursor: pointer;
  font-weight: 500;
  transition: background-color 0.3s ease;
}

.edit-btn {
  background-color: #6a11cb;
  color: white;
}

.edit-btn:hover {
  background-color: #5a11b0;
}

.save-btn {
  background-color: #28a745;
  color: white;
}

.save-btn:hover {
  background-color: #218838;
}

.cancel-btn {
  background-color: #6c757d;
  color: white;
}

.cancel-btn:hover {
  background-color: #5a6268;
}

.profile-info {
  display: flex;
  gap: 30px;
  align-items: flex-start;
}

.avatar-section {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 15px;
}

.avatar-preview {
  width: 120px;
  height: 120px;
  border-radius: 50%;
  background-color: #6a11cb;
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 3rem;
  font-weight: bold;
  background-size: cover;
  background-position: center;
  margin-bottom: 10px;
}

.upload-btn {
  padding: 8px 15px;
  background-color: #6a11cb;
  color: white;
  border: none;
  border-radius: 5px;
  cursor: pointer;
  font-size: 0.9rem;
  transition: background-color 0.3s ease;
}

.upload-btn:hover {
  background-color: #5a11b0;
}

.user-info-form {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.form-group {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.form-group label {
  font-weight: 500;
  color: #555;
}

.form-input, .form-textarea {
  padding: 10px;
  border: 1px solid #ddd;
  border-radius: 5px;
  font-size: 1rem;
  transition: border-color 0.3s ease;
}

.form-input:focus, .form-textarea:focus {
  outline: none;
  border-color: #6a11cb;
}

.form-textarea {
  resize: vertical;
}

.form-value {
  padding: 10px;
  background-color: #f8f9fa;
  border-radius: 5px;
  border: 1px solid #eee;
  min-height: 20px;
}

/* 会员信息样式 */
.vip-info {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 30px;
}

.vip-status {
  flex: 1;
  padding: 20px;
  border-radius: 10px;
  background-color: #f8f9fa;
  border: 2px solid #eee;
  transition: all 0.3s ease;
}

.vip-status.vip-active {
  border-color: #ffd700;
  background-color: #fffaf0;
}

.vip-status h3 {
  margin-top: 0;
  color: #333;
}

.vip-status p {
  margin-bottom: 0;
  color: #555;
  line-height: 1.6;
}

.upgrade-vip-btn, .renew-vip-btn {
  padding: 12px 30px;
  border: none;
  border-radius: 5px;
  font-size: 1rem;
  font-weight: 500;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.upgrade-vip-btn {
  background-color: #ffd700;
  color: #333;
}

.upgrade-vip-btn:hover {
  background-color: #ffc107;
}

.renew-vip-btn {
  background-color: #28a745;
  color: white;
}

.renew-vip-btn:hover {
  background-color: #218838;
}

/* 会员权益 */
.vip-benefits {
  margin-top: 30px;
}

.vip-benefits h3 {
  margin-bottom: 15px;
  color: #333;
}

.vip-benefits ul {
  list-style-type: none;
  padding: 0;
  margin: 0;
}

.vip-benefits li {
  padding: 10px 0;
  border-bottom: 1px solid #eee;
  color: #555;
  line-height: 1.6;
}

/* 模态框样式 */
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: rgba(0, 0, 0, 0.5);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
}

.modal-content {
  background-color: white;
  border-radius: 10px;
  width: 90%;
  max-width: 600px;
  box-shadow: 0 5px 25px rgba(0, 0, 0, 0.15);
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px;
  border-bottom: 1px solid #eee;
}

.modal-header h3 {
  margin: 0;
  color: #333;
}

.close-btn {
  background: none;
  border: none;
  font-size: 1.5rem;
  cursor: pointer;
  color: #999;
  padding: 0;
  width: 30px;
  height: 30px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
  transition: background-color 0.3s ease;
}

.close-btn:hover {
  background-color: #f0f0f0;
}

.modal-body {
  padding: 20px;
}

/* 套餐选择样式 */
.vip-packages {
  display: flex;
  gap: 20px;
  justify-content: center;
}

.vip-package {
  flex: 1;
  padding: 20px;
  border: 2px solid #eee;
  border-radius: 10px;
  cursor: pointer;
  transition: all 0.3s ease;
  text-align: center;
}

.vip-package:hover {
  border-color: #6a11cb;
  transform: translateY(-5px);
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

/* 新增：选中套餐样式 */
.vip-package.selected {
  border-color: #6a11cb;
  box-shadow: 0 0 0 3px rgba(106, 17, 203, 0.1);
}

.vip-package.yearly {
  border-color: #ffd700;
  background-color: #fffaf0;
}

.vip-package.yearly:hover {
  border-color: #ffc107;
}

.vip-package.yearly.selected {
  border-color: #ffc107;
  box-shadow: 0 0 0 3px rgba(255, 193, 7, 0.1);
}

.package-header {
  margin-bottom: 15px;
}

.package-header h4 {
  margin: 0;
  color: #333;
}

.package-price {
  display: block;
  font-size: 1.5rem;
  font-weight: bold;
  color: #6a11cb;
  margin-top: 5px;
}

.package-saving {
  display: inline-block;
  margin-top: 5px;
  padding: 3px 8px;
  background-color: #28a745;
  color: white;
  border-radius: 10px;
  font-size: 0.8rem;
}

.package-benefits {
  margin-bottom: 20px;
}

.package-benefits ul {
  list-style-type: none;
  padding: 0;
  margin: 0;
}

.package-benefits li {
  padding: 5px 0;
  color: #555;
  font-size: 0.9rem;
}

.select-package-btn {
  width: 100%;
  padding: 10px;
  background-color: #6a11cb;
  color: white;
  border: none;
  border-radius: 5px;
  cursor: pointer;
  font-weight: 500;
  transition: background-color 0.3s ease;
}

.select-package-btn:hover {
  background-color: #5a11b0;
}

/* 新增：支付界面样式 */
.payment-section {
  text-align: center;
  padding: 20px 0;
}

.payment-info {
  margin-bottom: 30px;
}

.payment-info h4 {
  font-size: 1.3rem;
  color: #333;
  margin-bottom: 10px;
}

.payment-info p {
  color: #555;
  margin-bottom: 5px;
}

.payment-image {
  margin-bottom: 30px;
  display: flex;
  justify-content: center;
  align-items: center;
}

.payment-image img {
  max-width: 100%;
  max-height: 300px;
  border-radius: 10px;
  box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
}

.payment-actions {
  display: flex;
  gap: 20px;
  justify-content: center;
  margin-top: 30px;
}

.payment-btn {
  padding: 12px 30px;
  border: none;
  border-radius: 5px;
  cursor: pointer;
  font-weight: 500;
  font-size: 1rem;
  transition: background-color 0.3s ease;
}

.payment-btn.complete {
  background-color: #28a745;
  color: white;
}

.payment-btn.complete:hover {
  background-color: #218838;
}

.payment-btn.cancel {
  background-color: #6c757d;
  color: white;
}

.payment-btn.cancel:hover {
  background-color: #5a6268;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .vip-packages {
    flex-direction: column;
  }
  
  .payment-actions {
    flex-direction: column;
  }
  
  .payment-btn {
    width: 100%;
  }
}

/* 响应式设计 */
@media (max-width: 768px) {
  .profile-info {
    flex-direction: column;
    align-items: center;
  }
  
  .user-info-form {
    width: 100%;
  }
  
  .vip-info {
    flex-direction: column;
    gap: 20px;
    align-items: stretch;
  }
  
  .vip-packages {
    flex-direction: column;
  }
  
  .vip-package {
    width: 100%;
  }
}
</style>