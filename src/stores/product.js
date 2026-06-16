import { defineStore } from 'pinia'
import api from '../utils/api'

export const useProductStore = defineStore('product', {
  state: () => ({
    products: [],
    cart: [],
    reviews: []
  }),
  
  getters: {
    // 获取产品总数
    productCount: (state) => state.products.length,
    
    // 获取购物车总数
    cartCount: (state) => state.cart.reduce((sum, item) => sum + item.quantity, 0),
    
    // 获取购物车总价
    cartTotal: (state) => {
      return state.cart.reduce((sum, item) => {
        const product = state.products.find(p => p.id === item.productId)
        return sum + (product ? product.price * item.quantity : 0)
      }, 0)
    }
  },
  
  actions: {
    // 获取产品列表
    async getProducts() {
      try {
        const response = await api.get('/product/list')
        if (response.code === 0) {
          this.products = response.data || []
        }
        return response
      } catch (error) {
        console.error('获取产品列表失败:', error)
        throw error
      }
    },
    
    // 获取单个产品
    async getProduct(productId) {
      try {
        const response = await api.get(`/product/${productId}`)
        return response
      } catch (error) {
        console.error('获取产品详情失败:', error)
        throw error
      }
    },
    
    // 获取产品评价
    async getProductReviews(productId) {
      try {
        const response = await api.get('/review/list', {
          params: { productId }
        })
        if (response.code === 0) {
          this.reviews = response.data || []
        }
        return response
      } catch (error) {
        console.error('获取产品评价失败:', error)
        throw error
      }
    },
    
    // 添加到购物车
    async addToCart(data) {
      try {
        const response = await api.post('/cart/add', data)
        if (response.code === 0) {
          await this.getCart()
        }
        return response
      } catch (error) {
        console.error('添加购物车失败:', error)
        throw error
      }
    },
    
    // 获取购物车
    async getCart() {
      try {
        const response = await api.get('/cart/list')
        if (response.code === 0) {
          this.cart = response.data || []
        }
        return response
      } catch (error) {
        console.error('获取购物车失败:', error)
        throw error
      }
    },
    
    // 更新购物车数量
    async updateCart(data) {
      try {
        const response = await api.post('/cart/update', data)
        if (response.code === 0) {
          await this.getCart()
        }
        return response
      } catch (error) {
        console.error('更新购物车失败:', error)
        throw error
      }
    },
    
    // 删除购物车项
    async removeCartItem(cartId) {
      try {
        const response = await api.post('/cart/delete', { id: cartId })
        if (response.code === 0) {
          await this.getCart()
        }
        return response
      } catch (error) {
        console.error('删除购物车项失败:', error)
        throw error
      }
    },
    
    // 清空购物车
    async clearCart() {
      try {
        const response = await api.post('/cart/clear')
        if (response.code === 0) {
          this.cart = []
        }
        return response
      } catch (error) {
        console.error('清空购物车失败:', error)
        throw error
      }
    },
    
    // 添加评价
    async addReview(data) {
      try {
        const response = await api.post('/review/add', data)
        return response
      } catch (error) {
        console.error('添加评价失败:', error)
        throw error
      }
    },
    
    // 创建订单
    async createOrder(data) {
      try {
        const response = await api.post('/order/create', data)
        if (response.code === 0) {
          await this.clearCart()
        }
        return response
      } catch (error) {
        console.error('创建订单失败:', error)
        throw error
      }
    },
    
    // 获取订单列表
    async getOrders() {
      try {
        const response = await api.get('/order/list')
        return response
      } catch (error) {
        console.error('获取订单列表失败:', error)
        throw error
      }
    },
    
    // 获取订单详情
    async getOrder(orderId) {
      try {
        const response = await api.get(`/order/${orderId}`)
        return response
      } catch (error) {
        console.error('获取订单详情失败:', error)
        throw error
      }
    }
  }
})