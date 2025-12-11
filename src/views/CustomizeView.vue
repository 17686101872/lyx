<template>
  <div class="customize-container">
    <h1 class="page-title">定制您的专属香水</h1>
    
    <!-- 步骤导航 -->
    <div class="steps-navigation">
      <div 
        v-for="(step, index) in steps" 
        :key="index"
        class="step-item"
        :class="{ 
          active: currentStep === index, 
          completed: currentStep > index 
        }"
      >
        <span class="step-number">{{ index + 1 }}</span>
        <span class="step-name">{{ step.name }}</span>
      </div>
    </div>
    
    <!-- 步骤内容 -->
    <div class="step-content">
      <!-- 步骤1：选择香水浓度 -->
      <div v-show="currentStep === 0" class="step">
        <h2 class="step-title">选择香水浓度</h2>
        <div class="concentration-options">
          <div 
            v-for="option in perfumeStore.concentrationOptions" 
            :key="option.id"
            class="concentration-card"
            :class="{ selected: perfumeStore.concentration === option.id }"
            @click="selectConcentration(option.id)"
          >
            <div class="concentration-icon">{{ option.icon }}</div>
            <h3 class="concentration-name">{{ option.name }}</h3>
            <p class="concentration-desc">{{ option.description }}</p>
          </div>
        </div>
      </div>
      
      <!-- 步骤2：选择香料 -->
      <div v-show="currentStep === 1" class="step">
        <h2 class="step-title">选择香料</h2>
        <div class="step-description">
          <p>请为您的香水定制前调、中调、后调。每种调都需要至少选择1种香料，最多可选择6种香料。香料的选择不受香型分类限制。</p>
        </div>
        
        <!-- 香料类型选择 -->
        <div class="note-tabs">
          <button 
            v-for="(noteType, index) in noteTypes" 
            :key="index"
            class="note-tab"
            :class="{ active: activeNoteType === noteType.key }"
            @click="activeNoteType = noteType.key"
          >
            {{ noteType.label }}
          </button>
        </div>
        
        <!-- 香料选择区域 -->
        <div class="note-selection">
          <!-- 前调 -->
          <div class="note-section" v-show="activeNoteType === 'top'">
            <h3 class="note-section-title">前调</h3>
            <div class="note-buttons">
              <button 
                v-for="category in Object.keys(perfumeStore.noteCategories || {})" 
                :key="category + '-top'"
                class="category-toggle"
                :class="{ active: visibleCategories.value?.top?.[category] }"
                :style="{ 
                  backgroundColor: visibleCategories.value?.top?.[category] ? perfumeStore.noteCategories[category].color : '#e0e0e0',
                  color: visibleCategories.value?.top?.[category] ? 'white' : '#666'
                }"
                @click="toggleCategory(category, 'top')"
              >
                {{ perfumeStore.noteCategories[category].name }}
              </button>
            </div>
            
            <!-- 按香型分类显示香料 -->
            <div class="notes-by-category">
              <div 
                v-for="category in Object.keys(perfumeStore.noteCategories || {})" 
                :key="category + '-container-top'"
                class="category-section"
                v-show="visibleCategories.value?.top?.[category] || visibleCategories.value?.top?.[category] === undefined"
              >
                <h4 class="category-title" :style="{ color: perfumeStore.noteCategories[category].color }">{{ perfumeStore.noteCategories[category].name }}</h4>
                <div class="notes-grid">
                  <button
                    v-for="note in (perfumeStore.availableNotes?.[category] || [])"
                    :key="note + '-top-' + category"
                    class="note-button"
                    :class="{ 
                      selected: perfumeStore.notes.top.includes(note),
                      disabled: !perfumeStore.notes.top.includes(note) && perfumeStore.notes.top.length >= 6
                    }"
                    :style="{ 
                      backgroundColor: perfumeStore.notes.top.includes(note) ? perfumeStore.noteCategories[category].color : perfumeStore.noteCategories[category].color + '20',
                      borderColor: perfumeStore.noteCategories[category].color
                    }"
                    @click="toggleNote('top', note)"
                  >
                    {{ note }}
                  </button>
                </div>
              </div>
            </div>
            <p class="note-count">{{ perfumeStore.notes.top.length }}/6</p>
          </div>
          
          <!-- 中调 -->
          <div class="note-section" v-show="activeNoteType === 'middle'">
            <h3 class="note-section-title">中调</h3>
            <div class="note-buttons">
              <button 
                v-for="category in Object.keys(perfumeStore.noteCategories || {})" 
                :key="category + '-middle'"
                class="category-toggle"
                :class="{ active: visibleCategories.value?.middle?.[category] }"
                :style="{ 
                  backgroundColor: visibleCategories.value?.middle?.[category] ? perfumeStore.noteCategories[category].color : '#e0e0e0',
                  color: visibleCategories.value?.middle?.[category] ? 'white' : '#666'
                }"
                @click="toggleCategory(category, 'middle')"
              >
                {{ perfumeStore.noteCategories[category].name }}
              </button>
            </div>
            
            <!-- 按香型分类显示香料 -->
            <div class="notes-by-category">
              <div 
                v-for="category in Object.keys(perfumeStore.noteCategories || {})" 
                :key="category + '-container-middle'"
                class="category-section"
                v-show="visibleCategories.value?.middle?.[category] || visibleCategories.value?.middle?.[category] === undefined"
              >
                <h4 class="category-title" :style="{ color: perfumeStore.noteCategories[category].color }">{{ perfumeStore.noteCategories[category].name }}</h4>
                <div class="notes-grid">
                  <button
                    v-for="note in (perfumeStore.availableNotes?.[category] || [])"
                    :key="note + '-middle-' + category"
                    class="note-button"
                    :class="{ 
                      selected: perfumeStore.notes.middle.includes(note),
                      disabled: !perfumeStore.notes.middle.includes(note) && perfumeStore.notes.middle.length >= 6
                    }"
                    :style="{ 
                      backgroundColor: perfumeStore.notes.middle.includes(note) ? perfumeStore.noteCategories[category].color : perfumeStore.noteCategories[category].color + '20',
                      borderColor: perfumeStore.noteCategories[category].color
                    }"
                    @click="toggleNote('middle', note)"
                  >
                    {{ note }}
                  </button>
                </div>
              </div>
            </div>
            <p class="note-count">{{ perfumeStore.notes.middle.length }}/6</p>
          </div>
          
          <!-- 后调 -->
          <div class="note-section" v-show="activeNoteType === 'base'">
            <h3 class="note-section-title">后调</h3>
            <div class="note-buttons">
              <button 
                v-for="category in Object.keys(perfumeStore.noteCategories || {})" 
                :key="category + '-base'"
                class="category-toggle"
                :class="{ active: visibleCategories.value?.base?.[category] }"
                :style="{ 
                  backgroundColor: visibleCategories.value?.base?.[category] ? perfumeStore.noteCategories[category].color : '#e0e0e0',
                  color: visibleCategories.value?.base?.[category] ? 'white' : '#666'
                }"
                @click="toggleCategory(category, 'base')"
              >
                {{ perfumeStore.noteCategories[category].name }}
              </button>
            </div>
            
            <!-- 按香型分类显示香料 -->
            <div class="notes-by-category">
              <div 
                v-for="category in Object.keys(perfumeStore.noteCategories || {})" 
                :key="category + '-container-base'"
                class="category-section"
                v-show="visibleCategories.value?.base?.[category] || visibleCategories.value?.base?.[category] === undefined"
              >
                <h4 class="category-title" :style="{ color: perfumeStore.noteCategories[category].color }">{{ perfumeStore.noteCategories[category].name }}</h4>
                <div class="notes-grid">
                  <button
                    v-for="note in (perfumeStore.availableNotes?.[category] || [])"
                    :key="note + '-base-' + category"
                    class="note-button"
                    :class="{ 
                      selected: perfumeStore.notes.base.includes(note),
                      disabled: !perfumeStore.notes.base.includes(note) && perfumeStore.notes.base.length >= 6
                    }"
                    :style="{ 
                      backgroundColor: perfumeStore.notes.base.includes(note) ? perfumeStore.noteCategories[category].color : perfumeStore.noteCategories[category].color + '20',
                      borderColor: perfumeStore.noteCategories[category].color
                    }"
                    @click="toggleNote('base', note)"
                  >
                    {{ note }}
                  </button>
                </div>
              </div>
            </div>
            <p class="note-count">{{ perfumeStore.notes.base.length }}/6</p>
          </div>
        </div>
      </div>
      
      <!-- 步骤3：选择容量 -->
      <div v-show="currentStep === 2" class="step">
        <h2 class="step-title">选择容量</h2>
        <div class="volume-options">
          <div 
            v-for="option in perfumeStore.volumeOptions" 
            :key="option.value"
            class="volume-card"
            :class="{ selected: perfumeStore.volume === option.value }"
            @click="perfumeStore.setVolume(option.value)"
          >
            <div class="volume-value">{{ option.label }}</div>
            <div class="volume-bottle" :style="{ width: getVolumeBottleWidth(option.value) }"></div>
          </div>
        </div>
      </div>
      
      <!-- 步骤4：选择香水瓶样式 -->
      <div v-show="currentStep === 3" class="step">
        <h2 class="step-title">选择香水瓶样式</h2>
        <div class="bottle-options">
          <div 
            v-for="style in perfumeStore.bottleStyles" 
            :key="style.id"
            class="bottle-card"
            :class="{ selected: perfumeStore.bottleStyle === style.id }"
            @click="perfumeStore.setBottleStyle(style.id)"
          >
            <div class="bottle-preview">
              <!-- 使用导入的SVG图片展示不同的香水瓶样式 -->
              <img :src="style.image" alt="{{ style.name }}" width="100" height="150" />
            </div>
            <div class="bottle-name">{{ style.name }}</div>
          </div>
        </div>
      </div>
      
      <!-- 步骤5：贺卡选择 -->
      <div v-show="currentStep === 4" class="step">
        <h2 class="step-title">贺卡选择</h2>
        
        <div class="card-option">
          <label class="checkbox-label">
            <input 
              type="checkbox" 
              v-model="perfumeStore.greetingCard.need"
              @change="handleCardNeedChange"
            />
            <span class="checkbox-text">需要贺卡</span>
          </label>
        </div>
        
        <div v-if="perfumeStore.greetingCard.need" class="card-details">
          <h3>选择贺卡样式</h3>
          <div class="card-styles">
            <div 
              v-for="style in perfumeStore.cardStyles" 
              :key="style.id"
              class="card-style-option"
              :class="{ selected: perfumeStore.greetingCard.style === style.id }"
              @click="perfumeStore.setGreetingCard({ style: style.id })"
            >
              <div class="card-preview" :class="'card-' + style.id">
                <!-- 贺卡预览 -->
                <img v-if="style.id === 'rectangle'" src="@/assets/矩形贺卡.png" alt="矩形贺卡" class="card-image">
                <img v-else-if="style.id === 'heart'" src="@/assets/心形贺卡.png" alt="心形贺卡" class="card-image">
                <img v-else-if="style.id === 'circle'" src="@/assets/圆形贺卡.png" alt="圆形贺卡" class="card-image">
                <img v-else-if="style.id === 'special'" src="@/assets/高级贺卡.png" alt="高级贺卡" class="card-image">
              </div>
              <div class="card-style-name">{{ style.name }}</div>
              <div class="card-price">+¥{{ style.price }}</div>
            </div>
          </div>
          
          <div class="card-content">
            <h3>填写贺卡内容</h3>
            <textarea 
              v-model="perfumeStore.greetingCard.content"
              placeholder="请输入您想表达的祝福语..."
              maxlength="200"
            ></textarea>
            <p class="char-count">{{ perfumeStore.greetingCard.content.length }}/200</p>
          </div>
        </div>
      </div>
    </div>
    
    <!-- 操作按钮 -->
    <div class="action-buttons">
      <button 
        class="btn btn-secondary" 
        v-if="currentStep > 0"
        @click="prevStep"
      >
        上一步
      </button>
      
      <button 
        class="btn btn-primary" 
        :disabled="!canProceed"
        @click="nextStep"
      >
        {{ currentStep === steps.length - 1 ? '前往结算' : '下一步' }}
      </button>
    </div>
    
    <!-- 价格预览 -->
    <div class="price-preview">
      <h3>价格明细</h3>
      <div class="price-breakdown">
        <div class="price-item">
          <span class="price-label">基础香料价格</span>
          <span class="price-value">¥{{ perfumeStore.priceBreakdown.basePrice }}</span>
        </div>
        <div class="price-item">
          <span class="price-label">容量系数 (×{{ perfumeStore.priceBreakdown.volumeMultiplier }})</span>
          <span class="price-value">¥{{ perfumeStore.priceBreakdown.volumePrice }}</span>
        </div>
        <div class="price-item">
          <span class="price-label">浓度系数 (×{{ perfumeStore.priceBreakdown.concentrationMultiplier }})</span>
          <span class="price-value">¥{{ perfumeStore.priceBreakdown.concentrationPrice }}</span>
        </div>
        <div class="price-item">
          <span class="price-label">贺卡价格</span>
          <span class="price-value">¥{{ perfumeStore.priceBreakdown.cardPrice }}</span>
        </div>
        <div class="price-item subtotal">
          <span class="price-label">小计</span>
          <span class="price-value">¥{{ perfumeStore.priceBreakdown.subtotal }}</span>
        </div>
        <div class="price-item">
          <span class="price-label">运费</span>
          <span class="price-value">¥{{ perfumeStore.priceBreakdown.shippingFee }}</span>
        </div>
        <div class="price-item total">
          <span class="price-label">预估总价</span>
          <span class="price-value">¥{{ perfumeStore.calculatePrice }}</span>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { usePerfumeStore } from '../stores/perfume'
import { useAuthStore } from '../stores/auth'

const router = useRouter()
const perfumeStore = usePerfumeStore()
const authStore = useAuthStore()

// 当前步骤
const currentStep = ref(0)

// 步骤定义
const steps = [
  { name: '选择浓度', key: 'concentration' },
  { name: '选择香料', key: 'notes' },
  { name: '选择容量', key: 'volume' },
  { name: '选择瓶型', key: 'bottle' },
  { name: '贺卡选择', key: 'card' }
]

// 香料类型
const noteTypes = [
  { key: 'top', label: '前调' },
  { key: 'middle', label: '中调' },
  { key: 'base', label: '后调' }
]

// 当前激活的香料类型
const activeNoteType = ref('top')

// 显示的香调类别 - 确保包含top、middle和base三个调
const visibleCategories = ref({
  top: {},
  middle: {},
  base: {}
})

// 确保visibleCategories对象结构完整性的辅助函数
function ensureVisibleCategoriesStructure() {
  if (!visibleCategories.value) {
    visibleCategories.value = { top: {}, middle: {}, base: {} }
  } else {
    if (!visibleCategories.value.top) visibleCategories.value.top = {}
    if (!visibleCategories.value.middle) visibleCategories.value.middle = {}
    if (!visibleCategories.value.base) visibleCategories.value.base = {}
  }
}

// 选择香水浓度
function selectConcentration(concentration) {
  perfumeStore.setConcentration(concentration)
}

// 切换香料
function toggleNote(noteType, note) {
  if (perfumeStore.notes[noteType].includes(note)) {
    perfumeStore.removeNote(noteType, note)
  } else if (perfumeStore.notes[noteType].length < 6) {
    perfumeStore.addNote(noteType, note)
  }
}

// 切换香调类别显示
function toggleCategory(category, noteType) {
  // 确保visibleCategories对象结构完整性
  ensureVisibleCategoriesStructure()
  
  // 确保noteType是有效的（top、middle或base）
  if (!['top', 'middle', 'base'].includes(noteType)) {
    console.warn(`Invalid noteType: ${noteType}`)
    return
  }
  
  // 安全地切换类别显示状态
  visibleCategories.value[noteType][category] = !visibleCategories.value[noteType][category]
}

// 获取所有可用于某一调的香料
function getAllNotesForType(noteType) {
  // 确保visibleCategories对象结构完整性
  ensureVisibleCategoriesStructure()
  
  // 确保noteType是有效的（top、middle或base）
  if (!['top', 'middle', 'base'].includes(noteType)) {
    console.warn(`Invalid noteType: ${noteType}`)
    return []
  }
  
  // 确保noteType对应的对象存在并初始化所有类别为可见
  const categories = Object.keys(perfumeStore.noteCategories || {})
  categories.forEach(cat => {
    if (typeof visibleCategories.value[noteType][cat] === 'undefined') {
      visibleCategories.value[noteType][cat] = true
    }
  })
  
  // 如果没有筛选条件，显示所有香料
  const hasVisibleFilters = Object.values(visibleCategories.value[noteType]).some(v => v)
  
  let allNotes = []
  for (const [category, notes] of Object.entries(perfumeStore.availableNotes)) {
    // 如果有筛选条件且当前类别未选中，则跳过
    if (hasVisibleFilters && !visibleCategories.value[noteType][category]) {
      continue
    }
    allNotes = [...allNotes, ...notes]
  }
  
  return allNotes
}

// 获取香料所属类别的颜色
function getCategoryColor(note) {
  for (const [category, notes] of Object.entries(perfumeStore.availableNotes)) {
    if (notes.includes(note)) {
      return perfumeStore.noteCategories[category].color
    }
  }
  return '#999'
}

// 根据容量获取香水瓶宽度
function getVolumeBottleWidth(volume) {
  const baseWidth = 80
  const scale = volume / 100
  return `${baseWidth * (0.5 + scale * 0.5)}px`
}

// 处理贺卡需求变化
function handleCardNeedChange() {
  if (!perfumeStore.greetingCard.need) {
    perfumeStore.setGreetingCard({ style: null, content: '' })
  }
}

// 检查是否可以继续下一步
const canProceed = computed(() => {
  switch (currentStep.value) {
    case 0:
      return !!perfumeStore.concentration
    case 1:
      // 每个调（前调、中调、后调）都至少选择1种香料，每种调最多6种
      return perfumeStore.notes.top.length >= 1 && 
             perfumeStore.notes.top.length <= 6 &&
             perfumeStore.notes.middle.length >= 1 && 
             perfumeStore.notes.middle.length <= 6 &&
             perfumeStore.notes.base.length >= 1 && 
             perfumeStore.notes.base.length <= 6
    case 2:
      return !!perfumeStore.volume
    case 3:
      return !!perfumeStore.bottleStyle
    case 4:
      // 如果需要贺卡，必须选择样式
      return !perfumeStore.greetingCard.need || !!perfumeStore.greetingCard.style
    default:
      return true
  }
})

// 上一步
function prevStep() {
  if (currentStep.value > 0) {
    currentStep.value--
  }
}

// 下一步
function nextStep() {
  if (currentStep.value < steps.length - 1) {
    currentStep.value++
  } else {
    // 最后一步，前往结算
    if (!authStore.isAuthenticated) {
      // 保存当前定制信息，然后跳转到登录页
      localStorage.setItem('pendingCustomization', JSON.stringify({
        concentration: perfumeStore.concentration,
        notes: perfumeStore.notes,
        volume: perfumeStore.volume,
        bottleStyle: perfumeStore.bottleStyle,
        greetingCard: perfumeStore.greetingCard
      }))
      router.push('/login')
    } else {
      router.push('/checkout')
    }
  }
}

// 初始化时设置所有香调类别为可见
onMounted(() => {
  // 确保visibleCategories对象结构完整性
  ensureVisibleCategoriesStructure()
  
  // 初始化所有香调类别为可见
  const categories = Object.keys(perfumeStore.noteCategories || {})
  categories.forEach(category => {
    // 强制设置所有类别为可见
    visibleCategories.value.top[category] = true
    visibleCategories.value.middle[category] = true
    visibleCategories.value.base[category] = true
  })
  
  // 立即执行一次完整的安全检查，确保花香调等类别被正确设置
  ensureVisibleCategoriesStructure()
  const freshCategories = Object.keys(perfumeStore.noteCategories || {})
  freshCategories.forEach(category => {
    // 明确设置花香调为可见
    if (category === 'floral') {
      visibleCategories.value.top[category] = true
      visibleCategories.value.middle[category] = true
      visibleCategories.value.base[category] = true
    }
    // 确保其他类别也被正确设置
    if (typeof visibleCategories.value.top[category] === 'undefined') {
      visibleCategories.value.top[category] = true
    }
    if (typeof visibleCategories.value.middle[category] === 'undefined') {
      visibleCategories.value.middle[category] = true
    }
    if (typeof visibleCategories.value.base[category] === 'undefined') {
      visibleCategories.value.base[category] = true
    }
  })
  
  // 在组件挂载后再次执行检查，确保状态稳定
  setTimeout(() => {
    ensureVisibleCategoriesStructure()
    const timeoutCategories = Object.keys(perfumeStore.noteCategories || {})
    timeoutCategories.forEach(category => {
      if (typeof visibleCategories.value.top[category] === 'undefined') {
        visibleCategories.value.top[category] = true
      }
      if (typeof visibleCategories.value.middle[category] === 'undefined') {
        visibleCategories.value.middle[category] = true
      }
      if (typeof visibleCategories.value.base[category] === 'undefined') {
        visibleCategories.value.base[category] = true
      }
    })
  }, 100)
  
  // 尝试恢复未完成的定制
  const pendingCustomization = localStorage.getItem('pendingCustomization')
  if (pendingCustomization) {
    try {
      const data = JSON.parse(pendingCustomization)
      perfumeStore.concentration = data.concentration
      perfumeStore.notes = data.notes
      perfumeStore.volume = data.volume
      perfumeStore.bottleStyle = data.bottleStyle
      perfumeStore.greetingCard = data.greetingCard
      localStorage.removeItem('pendingCustomization')
    } catch (e) {
      console.error('Failed to restore pending customization', e)
    }
  }
})
</script>

<style scoped>
.customize-container {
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

/* 步骤导航 */
.steps-navigation {
  display: flex;
  justify-content: space-between;
  margin-bottom: 40px;
  position: relative;
}

.steps-navigation::before {
  content: '';
  position: absolute;
  top: 20px;
  left: 0;
  right: 0;
  height: 2px;
  background-color: #e0e0e0;
  z-index: 0;
}

.step-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  position: relative;
  z-index: 1;
  cursor: pointer;
}

.step-number {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background-color: #e0e0e0;
  color: #666;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
  transition: all 0.3s ease;
}

.step-name {
  margin-top: 10px;
  font-size: 14px;
  color: #666;
}

.step-item.active .step-number {
  background-color: #6a11cb;
  color: white;
}

.step-item.active .step-name {
  color: #6a11cb;
  font-weight: bold;
}

.step-item.completed .step-number {
  background-color: #2575fc;
  color: white;
}

/* 步骤内容 */
.step-content {
  min-height: 400px;
}

.step-title {
  font-size: 1.8rem;
  color: #333;
  margin-bottom: 30px;
  text-align: center;
}

/* 香水浓度选择 */
.concentration-options {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
  gap: 20px;
}

.concentration-card {
  border: 2px solid #e0e0e0;
  border-radius: 10px;
  padding: 20px;
  cursor: pointer;
  transition: all 0.3s ease;
  text-align: center;
}

.concentration-card:hover {
  border-color: #6a11cb;
  box-shadow: 0 4px 15px rgba(106, 17, 203, 0.1);
}

.concentration-card.selected {
  border-color: #6a11cb;
  background-color: #f8f0ff;
}

.concentration-icon {
  font-size: 3rem;
  margin-bottom: 15px;
}

.concentration-name {
  font-size: 1.2rem;
  font-weight: bold;
  margin-bottom: 10px;
  color: #333;
}

.concentration-desc {
  color: #666;
  font-size: 0.9rem;
  line-height: 1.5;
}

/* 香料选择 */
.step-description {
  text-align: center;
  color: #666;
  margin-bottom: 20px;
  padding: 15px;
  background-color: #f9f9f9;
  border-radius: 8px;
}

.note-tabs {
  display: flex;
  justify-content: center;
  gap: 10px;
  margin-bottom: 30px;
}

.note-tab {
  padding: 10px 20px;
  border: 1px solid #ddd;
  background-color: white;
  border-radius: 20px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.note-tab:hover {
  background-color: #f5f5f5;
}

.note-tab.active {
  background-color: #6a11cb;
  color: white;
  border-color: #6a11cb;
}

.note-selection {
  display: flex;
  flex-direction: column;
  gap: 40px;
}

.note-section {
  background-color: #fafafa;
  border-radius: 10px;
  padding: 20px;
}

.note-section-title {
  font-size: 1.3rem;
  color: #333;
  margin-bottom: 15px;
}

.note-buttons {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  margin-bottom: 20px;
}

.category-toggle {
  padding: 6px 12px;
  border: none;
  border-radius: 15px;
  font-size: 0.8rem;
  cursor: pointer;
  transition: all 0.3s ease;
  font-weight: bold;
}

.category-toggle:hover {
  opacity: 0.8;
  transform: translateY(-1px);
}

.category-toggle.active {
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.2);
}

.notes-by-category {
  margin-top: 20px;
}

.category-section {
  margin-bottom: 30px;
  padding: 15px;
  background-color: white;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
}

.category-title {
  font-size: 1.1rem;
  font-weight: bold;
  margin-bottom: 15px;
  padding-bottom: 8px;
  border-bottom: 2px solid currentColor;
}

.notes-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(100px, 1fr));
  gap: 10px;
  margin-bottom: 10px;
}

.note-button {
  padding: 12px 15px;
  border: 2px solid;
  border-radius: 20px;
  background-color: white;
  cursor: pointer;
  transition: all 0.3s ease;
  font-size: 0.9rem;
  font-weight: 500;
  position: relative;
  overflow: hidden;
}

.note-button:hover:not(.disabled) {
  transform: translateY(-2px);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.note-button.selected {
  color: white;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
  font-weight: bold;
  transform: scale(1.05);
}

.note-button.selected::after {
  content: '✓';
  position: absolute;
  right: 8px;
  top: 50%;
  transform: translateY(-50%);
  font-weight: bold;
}

.note-button.disabled {
  opacity: 0.5;
  cursor: not-allowed;
  transform: none;
}

.note-count {
  text-align: right;
  color: #666;
  font-size: 0.9rem;
}

/* 容量选择 */
.volume-options {
  display: flex;
  justify-content: center;
  gap: 30px;
  flex-wrap: wrap;
}

.volume-card {
  text-align: center;
  cursor: pointer;
  padding: 20px;
  border-radius: 10px;
  transition: all 0.3s ease;
}

.volume-card:hover {
  transform: translateY(-5px);
}

.volume-card.selected {
  background-color: #f8f0ff;
}

.volume-value {
  font-size: 1.5rem;
  font-weight: bold;
  color: #333;
  margin-bottom: 10px;
}

.volume-bottle {
  height: 150px;
  background-color: #e0e0e0;
  border-radius: 5px 5px 0 0;
  margin: 0 auto;
  position: relative;
}

.volume-bottle::after {
  content: '';
  position: absolute;
  bottom: -10px;
  left: 50%;
  transform: translateX(-50%);
  width: 20px;
  height: 20px;
  background-color: #ccc;
  border-radius: 50%;
}

/* 香水瓶样式选择 */
.bottle-options {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
  gap: 30px;
  justify-items: center;
}

.bottle-card {
  text-align: center;
  cursor: pointer;
  padding: 20px;
  border-radius: 10px;
  transition: all 0.3s ease;
}

.bottle-card:hover {
  background-color: #f9f9f9;
}

.bottle-card.selected {
  background-color: #f8f0ff;
}

.bottle-preview {
  margin-bottom: 15px;
}

.bottle-name {
  font-size: 1rem;
  color: #333;
}

/* 贺卡选择 */
.card-option {
  margin-bottom: 30px;
  text-align: center;
}

.checkbox-label {
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  font-size: 1.2rem;
  gap: 10px;
}

.checkbox-text {
  color: #333;
}

.card-details {
  background-color: #f9f9f9;
  border-radius: 10px;
  padding: 30px;
}

.card-details h3 {
  color: #333;
  margin-bottom: 20px;
  text-align: center;
}

.card-styles {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(120px, 1fr));
  gap: 20px;
  margin-bottom: 30px;
}

.card-style-option {
  text-align: center;
  cursor: pointer;
  padding: 15px;
  border-radius: 10px;
  transition: all 0.3s ease;
}

.card-style-option:hover {
  background-color: #f0f0f0;
}

.card-style-option.selected {
  background-color: #f8f0ff;
}

.card-preview {
  margin-bottom: 10px;
  display: flex;
  justify-content: center;
  align-items: center;
  height: 80px;
}

.card-image {
  max-width: 100%;
  max-height: 100%;
  object-fit: contain;
  border-radius: 5px;
}

.card-style-name {
  font-size: 0.9rem;
  color: #333;
  margin-bottom: 5px;
}

.card-price {
  font-size: 0.8rem;
  color: #6a11cb;
  font-weight: bold;
}

.card-content textarea {
  width: 100%;
  height: 120px;
  padding: 15px;
  border: 1px solid #ddd;
  border-radius: 5px;
  resize: none;
  font-size: 1rem;
}

.char-count {
  text-align: right;
  color: #666;
  font-size: 0.9rem;
  margin-top: 5px;
}

/* 操作按钮 */
.action-buttons {
  display: flex;
  justify-content: space-between;
  margin-top: 40px;
  padding: 20px 0;
}

.btn {
  padding: 12px 30px;
  border: none;
  border-radius: 25px;
  font-size: 1rem;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
}

.btn-primary {
  background-color: #6a11cb;
  color: white;
}

.btn-primary:hover:not(:disabled) {
  background-color: #2575fc;
  transform: translateY(-2px);
  box-shadow: 0 4px 15px rgba(106, 17, 203, 0.3);
}

.btn-primary:disabled {
  background-color: #ccc;
  cursor: not-allowed;
}

.btn-secondary {
  background-color: #f5f5f5;
  color: #333;
  border: 1px solid #ddd;
}

.btn-secondary:hover {
  background-color: #e0e0e0;
}

/* 价格预览 */
.price-preview {
  margin-top: 30px;
  padding: 20px;
  background-color: #f8f0ff;
  border-radius: 10px;
}

.price-preview h3 {
  text-align: center;
  margin-top: 0;
  margin-bottom: 20px;
  color: #6a11cb;
}

.price-breakdown {
  display: flex;
  flex-direction: column;
  gap: 10px;
  margin-bottom: 15px;
}

.price-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 8px 0;
  border-bottom: 1px solid #e0e0e0;
}

.price-item:last-child {
  border-bottom: none;
}

.price-label {
  font-size: 0.9rem;
  color: #666;
}

.price-value {
  font-size: 0.9rem;
  font-weight: 500;
  color: #333;
}

.price-item.subtotal {
  font-weight: bold;
  padding-top: 15px;
  border-top: 1px solid #ddd;
}

.price-item.total {
  font-weight: bold;
  padding-top: 15px;
  border-top: 2px solid #6a11cb;
}

.price-item.total .price-label {
  font-size: 1.1rem;
  color: #333;
}

.price-item.total .price-value {
  font-size: 1.5rem;
  color: #6a11cb;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .steps-navigation {
    flex-direction: column;
    align-items: center;
  }
  
  .steps-navigation::before {
    display: none;
  }
  
  .step-item {
    flex-direction: row;
    margin-bottom: 15px;
  }
  
  .step-name {
    margin-top: 0;
    margin-left: 15px;
  }
  
  .action-buttons {
    flex-direction: column;
    gap: 15px;
  }
  
  .btn {
    width: 100%;
  }
}
</style>