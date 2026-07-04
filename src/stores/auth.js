import { defineStore } from 'pinia'

const API_BASE_URL = import.meta.env.VITE_API_URL || '/api'
const api = {
  async post(url, data) {
    console.log('=== API 请求 ===')
    console.log('URL:', API_BASE_URL + url)
    console.log('数据:', data)
    
    const response = await fetch(API_BASE_URL + url, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
      },
      credentials: 'include',
      body: JSON.stringify(data)
    })
    
    console.log('响应状态:', response.status)
    const responseText = await response.text()
    console.log('响应文本:', responseText)
    
    try {
      const jsonData = JSON.parse(responseText)
      console.log('解析后的JSON:', jsonData)
      return jsonData
    } catch (e) {
      console.error('JSON解析失败:', e)
      throw new Error('响应不是有效的JSON格式')
    }
  }
}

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
      console.log('=== initAuth ===')
      console.log('localStorage user:', userJson)
      if (userJson) {
        try {
          this.user = JSON.parse(userJson)
          console.log('用户状态初始化成功:', this.user)
        } catch (e) {
          console.error('解析用户数据失败:', e)
          localStorage.removeItem('user')
        }
      } else {
        console.log('localStorage 中没有用户数据')
      }
    },
    
    // 注册用户
    async register(username, email, password) {
      this.isLoading = true
      this.error = null
      
      try {
        console.log('=== 开始注册 ===')
        // 调用后端注册接口
        const registerFetch = await fetch(API_BASE_URL + '/user/register', {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
          body: JSON.stringify({
            userAccount: username,
            userName: username,
            userPassword: password,
            checkPassword: password
          })
        })
        
        const responseText = await registerFetch.text()
        console.log('注册接口响应:', responseText)
        const response = JSON.parse(responseText)
        
        if (response.code !== 0) {
          throw new Error(response.message || '注册失败')
        }
        
        // 注册成功后自动登录
        const loginFetch = await fetch(API_BASE_URL + '/user/login', {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
          body: JSON.stringify({
            userAccount: username,
            userPassword: password
          })
        })
        
        const loginText = await loginFetch.text()
        console.log('登录接口响应:', loginText)
        const loginResponse = JSON.parse(loginText)
        
        if (loginResponse.code !== 0) {
          throw new Error(loginResponse.message || '登录失败')
        }
        
        // 用户数据直接在 response.data 中
        const backendUser = loginResponse.data
        console.log('后端用户数据:', backendUser)
        
        this.user = {
          id: backendUser.id,
          username: backendUser.userName,
          email: email,
          avatar: backendUser.userAvatar || '',
          bio: backendUser.userProfile || '',
          isVip: backendUser.isVip || false,
          vipType: backendUser.vipType || '',
          vipExpires: backendUser.vipExpireTime || null
        }
        localStorage.setItem('user', JSON.stringify(this.user))
        console.log('用户数据已保存到localStorage')
        
        return true
      } catch (error) {
        console.error('注册失败:', error)
        this.error = error.message || '注册失败'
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
        console.log('=== 开始登录 ===')
        console.log('账号:', email)
        console.log('密码:', password)
        
        // 直接使用fetch调用后端接口
        const fetchResponse = await fetch(API_BASE_URL + '/user/login', {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json',
          },
          credentials: 'include',
          body: JSON.stringify({
            userAccount: email,
            userPassword: password
          })
        })
        
        console.log('HTTP状态码:', fetchResponse.status)
        const responseText = await fetchResponse.text()
        console.log('原始响应文本:', responseText)
        
        const response = JSON.parse(responseText)
        console.log('解析后的响应:', response)
        console.log('response.code:', response.code)
        console.log('response.data:', response.data)
        
        // 后端返回结构: { code, data, message }
        if (!response) {
          throw new Error('响应为空')
        }
        
        // 检查状态码
        if (response.code !== 0) {
          throw new Error(response.message || '登录失败')
        }
        
        // 用户数据直接在 response.data 中
        const backendUser = response.data
        console.log('backendUser:', backendUser)
        
        if (!backendUser || !backendUser.id) {
          throw new Error('未获取到用户信息')
        }
        
        this.user = {
          id: backendUser.id,
          username: backendUser.userName,
          email: email,
          avatar: backendUser.userAvatar || '',
          bio: backendUser.userProfile || '',
          isVip: backendUser.isVip || false,
          vipType: backendUser.vipType || '',
          vipExpires: backendUser.vipExpireTime || null
        }
        
        console.log('用户数据已保存:', this.user)
        localStorage.setItem('user', JSON.stringify(this.user))
        console.log('localStorage 已更新')
        
        return true
      } catch (error) {
        console.error('登录失败:', error)
        this.error = error.message || '登录失败'
        return false
      } finally {
        this.isLoading = false
      }
    },
    
    // 登出用户
    async logout() {
      try {
        await api.post('/user/logout')
      } catch (error) {
        console.error('登出失败:', error)
      }
      this.user = null
      localStorage.removeItem('user')
    },
    
    // 获取用户信息
    getUserInfo() {
      return this.user
    },
    
    // 更新用户信息
    updateUserInfo(updates) {
      if (!this.user) return false
      
      try {
        // 更新store中的用户信息
        this.user = { ...this.user, ...updates }
        
        // 更新localStorage中的用户信息
        const users = JSON.parse(localStorage.getItem('users') || '[]')
        const userIndex = users.findIndex(u => u.id === this.user.id)
        
        if (userIndex !== -1) {
          users[userIndex] = { ...users[userIndex], ...updates }
          localStorage.setItem('users', JSON.stringify(users))
        }
        
        localStorage.setItem('user', JSON.stringify(this.user))
        return true
      } catch (error) {
        this.error = error.message
        return false
      }
    },
    
    // 购买会员
    purchaseVip(type) {
      if (!this.user) return false
      
      try {
        const now = new Date()
        let expires = new Date()
        
        if (type === 'monthly') {
          expires.setMonth(expires.getMonth() + 1)
        } else if (type === 'yearly') {
          expires.setFullYear(expires.getFullYear() + 1)
        } else {
          throw new Error('无效的会员类型')
        }
        
        const updates = {
          isVip: true,
          vipType: type,
          vipExpires: expires.toISOString()
        }
        
        return this.updateUserInfo(updates)
      } catch (error) {
        this.error = error.message
        return false
      }
    },
    
    // 检查会员是否过期
    checkVipExpiry() {
      if (!this.user || !this.user.isVip || !this.user.vipExpires) {
        return true // 非会员或无过期时间，视为过期
      }
      
      const now = new Date()
      const expiry = new Date(this.user.vipExpires)
      
      if (now > expiry) {
        // 会员已过期，更新状态
        this.updateUserInfo({
          isVip: false,
          vipType: '',
          vipExpires: null
        })
        return true
      }
      
      return false
    }
  }
})