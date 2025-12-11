import { defineStore } from 'pinia'

export const usePerfumeStore = defineStore('perfume', {
  state: () => ({
    // 香水浓度类型
    concentration: null,
    // 香料选择
    notes: {
      top: [],
      middle: [],
      base: []
    },
    // 容量
    volume: null,
    // 香水瓶样式
    bottleStyle: null,
    // 贺卡信息
    greetingCard: {
      need: false,
      style: null,
      content: ''
    },
    // 订单信息
    orderInfo: {
      address: '',
      phone: '',
      name: ''
    },
    // 总价
    totalPrice: 0,
    // 所有可选的香料数据
    availableNotes: {
      // 花香调
      floral: ['茉莉', '铃兰', '洋甘菊', '天竺葵', '鸢尾', '紫罗兰', '紫丁香', '晚香玉', '小苍兰', '玫瑰', '百合', '牡丹'],
      // 果香调
      fruity: ['桃子', '梨', '苹果', '菠萝', '芒果', '百香果', '蓝莓', '树莓', '黑加仑'],
      // 美食调
      gourmand: ['焦糖', '巧克力', '香草', '蜂蜜', '咖啡'],
      // 柑橘调
      citrus: ['柠檬', '香柠檬', '橙子', '橘子', '葡萄柚', '橙花油', '苦橙叶', '柠檬马鞭草'],
      // 绿叶调
      green: ['迷迭香', '薄荷', '百里香', '白松香', '紫罗兰叶', '叶醇', '女贞醛'],
      // 水生调
      aquatic: ['模拟海风', '模拟水', '模拟空气'],
      // 皮革调
      leather: ['烟草味', '烟熏感', '土壤气息', '海狸香', '金合欢', '苏合香', '劳丹脂'],
      // 木质调
      woody: ['雪松', '橡木', '松木', '沉香', '檀香', '香根草', '广藿香'],
      // 东方调
      oriental: ['香草', '琥珀', '树脂', '动物香', '肉桂', '丁香'],
      // 西普调
      chypre: ['香柠檬', '橡木苔'],
      // 芳香调
      aromatic: ['鼠尾草', '迷迭香', '牛至', '罗勒', '薰衣草'],
      // 馥奇调
      fougere: ['香豆素']
    },
    // 香型分类信息
    noteCategories: {
      floral: { name: '花香调', color: '#FF6B9D' },
      fruity: { name: '果香调', color: '#FFA500' },
      gourmand: { name: '美食调', color: '#D2B48C' },
      citrus: { name: '柑橘调', color: '#FFD700' },
      green: { name: '绿叶调', color: '#4CAF50' },
      aquatic: { name: '水生调', color: '#03A9F4' },
      leather: { name: '皮革调', color: '#8B4513' },
      woody: { name: '木质调', color: '#795548' },
      oriental: { name: '东方调', color: '#E91E63' },
      chypre: { name: '西普调', color: '#9C27B0' },
      aromatic: { name: '芳香调', color: '#3F51B5' },
      fougere: { name: '馥奇调', color: '#2196F3' }
    },
    // 香水浓度选项
    concentrationOptions: [
      {
        id: 'parfum',
        name: '香水（Parfum）',
        description: '香料浓度一般在20%-30%之间，香味持久，适合在特殊场合使用。',
        icon: '💎'
      },
      {
        id: 'edp',
        name: '淡香水（Eau de Parfum, EDP）',
        description: '香料浓度约为15%-20%，香味浓郁且持久，适合日常使用。',
        icon: '🌸'
      },
      {
        id: 'edt',
        name: '淡香精（Eau de Toilette, EDT）',
        description: '香料浓度约为5%-15%，清新淡雅，适合夏季或日常办公环境。',
        icon: '🍃'
      },
      {
        id: 'edc',
        name: '古龙水（Eau de Cologne, EDC）',
        description: '香料浓度一般在3%-5%之间，香味轻盈，适合随时喷洒，通常男性使用较多。',
        icon: '🍊'
      },
      {
        id: 'fraiche',
        name: '香氛（Eau Fraîche）',
        description: '香料浓度低于3%，味道非常清淡，适合运动或休闲时使用。',
        icon: '💧'
      }
    ],
    // 容量选项
    volumeOptions: [
      { value: 5, label: '5ml', multiplier: 5 },
      { value: 10, label: '10ml', multiplier: 9 },
      { value: 30, label: '30ml', multiplier: 24 },
      { value: 50, label: '50ml', multiplier: 35 },
      { value: 100, label: '100ml', multiplier: 60 }
    ],
    // 香水瓶样式选项
    bottleStyles: [
      { id: 'classic', name: '经典方形', image: '/bottle1.svg' },
      { id: 'elegant', name: '优雅曲线', image: '/bottle2.svg' },
      { id: 'modern', name: '现代简约', image: '/bottle3.svg' },
      { id: 'luxury', name: '奢华钻石', image: '/bottle4.svg' },
      { id: 'minimal', name: '极简扁平', image: '/bottle5.svg' },
      { id: 'vintage', name: '复古风情', image: '/bottle6.svg' }
    ],
    // 贺卡样式选项
    cardStyles: [
      { id: 'rectangle', name: '矩形贺卡', price: 5 },
      { id: 'heart', name: '心形贺卡', price: 5 },
      { id: 'circle', name: '圆形贺卡', price: 5 },
      { id: 'special', name: '特色贺卡', price: 10 }
    ]
  }),
  
  getters: {
    // 获取所有可用于某一调的香料
    getAvailableNotesByType: (state) => (noteType) => {
      return state.notes[noteType] || []
    },
    
    // 计算总香料数量
    totalNotesCount: (state) => {
      return state.notes.top.length + state.notes.middle.length + state.notes.base.length
    },
    
    // 详细价格计算（用于价格明细展示）
    priceBreakdown: (state) => {
      // 基础价格：每种香料5元
      const basePrice = state.totalNotesCount * 5
      
      // 容量乘数
      const volumeMultiplier = state.volume ? 
        state.volumeOptions.find(v => v.value === state.volume)?.multiplier || 1 : 1
      const volumePrice = basePrice * volumeMultiplier
      
      // 浓度系数
      let concentrationMultiplier = 1
      switch (state.concentration) {
        case 'parfum':
          concentrationMultiplier = 0.25
          break
        case 'edp':
          concentrationMultiplier = 0.175
          break
        case 'edt':
          concentrationMultiplier = 0.15
          break
        case 'edc':
          concentrationMultiplier = 0.05
          break
        case 'fraiche':
          concentrationMultiplier = 0.03
          break
      }
      const concentrationPrice = volumePrice * concentrationMultiplier
      
      // 贺卡价格
      const cardPrice = state.greetingCard.need ? 
        (state.greetingCard.style === 'special' ? 10 : 5) : 0
      
      // 小计
      const subtotal = concentrationPrice + cardPrice
      
      // 运费
      const shippingFee = subtotal < 50 ? 10 : 0
      
      // 最终价格
      const finalPrice = Math.floor(subtotal + shippingFee)
      
      return {
        basePrice,
        volumeMultiplier,
        volumePrice,
        concentrationMultiplier,
        concentrationPrice,
        cardPrice,
        subtotal,
        shippingFee,
        finalPrice
      }
    },
    
    // 计算最终价格
    calculatePrice: (state) => {
      return state.priceBreakdown.finalPrice
    }
  },
  
  actions: {
    // 设置香水浓度
    setConcentration(concentration) {
      this.concentration = concentration
    },
    
    // 添加香料
    addNote(noteType, note) {
      if (this.notes[noteType].length < 6) {
        this.notes[noteType].push(note)
        this.totalPrice = this.calculatePrice
      }
    },
    
    // 移除香料
    removeNote(noteType, note) {
      const index = this.notes[noteType].indexOf(note)
      if (index > -1) {
        this.notes[noteType].splice(index, 1)
        this.totalPrice = this.calculatePrice
      }
    },
    
    // 设置容量
    setVolume(volume) {
      this.volume = volume
      this.totalPrice = this.calculatePrice
    },
    
    // 设置香水瓶样式
    setBottleStyle(style) {
      this.bottleStyle = style
    },
    
    // 设置贺卡信息
    setGreetingCard(info) {
      this.greetingCard = { ...this.greetingCard, ...info }
      this.totalPrice = this.calculatePrice
    },
    
    // 设置订单信息
    setOrderInfo(info) {
      this.orderInfo = { ...this.orderInfo, ...info }
    },
    
    // 重置定制信息
    resetCustomization() {
      this.concentration = null
      this.notes = {
        top: [],
        middle: [],
        base: []
      }
      this.volume = null
      this.bottleStyle = null
      this.greetingCard = {
        need: false,
        style: null,
        content: ''
      }
      this.orderInfo = {
        address: '',
        phone: '',
        name: ''
      }
      this.totalPrice = 0
    },
    
    // 创建订单
    createOrder() {
      const order = {
        id: Date.now().toString(),
        date: new Date().toLocaleString(),
        concentration: this.concentration,
        notes: this.notes,
        volume: this.volume,
        bottleStyle: this.bottleStyle,
        greetingCard: this.greetingCard,
        orderInfo: this.orderInfo,
        totalPrice: this.calculatePrice,
        status: '待接单' // 初始状态为待接单
      }
      
      // 从localStorage获取现有订单
      const orders = JSON.parse(localStorage.getItem('orders') || '[]')
      orders.push(order)
      
      // 保存到localStorage
      localStorage.setItem('orders', JSON.stringify(orders))
      
      // 重置定制信息
      this.resetCustomization()
      
      return order
    }
  }
})