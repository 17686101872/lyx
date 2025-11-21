import { defineStore } from 'pinia'

export const useAuthStore = defineStore('auth', {
  state: () => ({
    user: null,
    isLoading: false,
    error: null
  }),
  
  getters: {
    isAuthenticated: (state) => !!state.user
  },
  
  actions: {
    // 初始化用户状态
    initAuth() {
      const userJson = localStorage.getItem('user')
      if (userJson) {
        try {
          this.user = JSON.parse(userJson)
        } catch (e) {
          localStorage.removeItem('user')
        }
      }
    },
    
    // 注册用户
    async register(username, email, password) {
      this.isLoading = true
      this.error = null
      
      try {
        // 模拟API调用延迟
        await new Promise(resolve => setTimeout(resolve, 500))
        
        // 检查用户是否已存在
        const users = JSON.parse(localStorage.getItem('users') || '[]')
        const existingUser = users.find(user => user.email === email)
        
        if (existingUser) {
          throw new Error('该邮箱已被注册')
        }
        
        // 创建新用户
        const newUser = {
          id: Date.now().toString(),
          username,
          email,
          password // 实际应用中应该加密存储
        }
        
        // 保存用户到localStorage
        users.push(newUser)
        localStorage.setItem('users', JSON.stringify(users))
        
        // 自动登录新用户
        this.user = {
          id: newUser.id,
          username: newUser.username,
          email: newUser.email
        }
        localStorage.setItem('user', JSON.stringify(this.user))
        
        return true
      } catch (error) {
        this.error = error.message
        return false
      } finally {
        this.isLoading = false
      }
    },
    
    // 登录用户
    async login(email, password) {
      this.isLoading = true
      this.error = null
      
      try {
        // 模拟API调用延迟
        await new Promise(resolve => setTimeout(resolve, 500))
        
        // 从localStorage获取用户
        const users = JSON.parse(localStorage.getItem('users') || '[]')
        const user = users.find(user => user.email === email && user.password === password)
        
        if (!user) {
          throw new Error('邮箱或密码错误')
        }
        
        // 保存用户信息（不包含密码）
        this.user = {
          id: user.id,
          username: user.username,
          email: user.email
        }
        localStorage.setItem('user', JSON.stringify(this.user))
        
        return true
      } catch (error) {
        this.error = error.message
        return false
      } finally {
        this.isLoading = false
      }
    },
    
    // 登出用户
    logout() {
      this.user = null
      localStorage.removeItem('user')
    },
    
    // 获取用户信息
    getUserInfo() {
      return this.user
    }
  }
})