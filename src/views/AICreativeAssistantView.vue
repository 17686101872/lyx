<script setup>
import { ref, reactive, computed } from 'vue'
import { usePerfumeStore } from '../stores/perfume'
import { useAuthStore } from '../stores/auth'

const perfumeStore = usePerfumeStore()
const authStore = useAuthStore()

// 用户输入的感觉关键词
const feelingInput = ref('')
// 推荐结果
const recommendations = ref(null)
// 加载状态
const loading = ref(false)
// 错误信息
const error = ref('')

// 标签分类功能
const tags = ref(['热门', '浪漫', '清新', '木质', '东方', '花香', '果香'])
const selectedTag = ref('')

// 社区功能相关
const posts = ref([
  {
    id: 1,
    username: '香水达人',
    avatar: 'https://i.pravatar.cc/150?img=1',
    feeling: '浪漫',
    title: '约会必备：浪漫玫瑰与温暖琥珀的完美邂逅',
    topNotes: ['玫瑰', '茉莉'],
    middleNotes: ['鸢尾', '紫罗兰'],
    baseNotes: ['香草', '琥珀'],
    description: '这个搭配非常适合约会，充满了浪漫的气息！前调的玫瑰和茉莉营造出浪漫氛围，中调的鸢尾和紫罗兰增添了优雅感，后调的香草和琥珀让整个香气更加持久温暖。',
    likes: 45,
    comments: 12,
    createdAt: '2023-10-15 14:30'
  },
  {
    id: 2,
    username: '清新控',
    avatar: 'https://i.pravatar.cc/150?img=2',
    feeling: '清新',
    title: '夏日清凉配方：柠檬薄荷带来的阳光气息',
    topNotes: ['柠檬', '葡萄柚'],
    middleNotes: ['薄荷', '迷迭香'],
    baseNotes: ['雪松', '麝香'],
    description: '夏天用这个组合，感觉整个人都清爽了！柠檬和葡萄柚带来明亮的开场，薄荷和迷迭香增添了清凉感，雪松和麝香的后调让香气更加持久。',
    likes: 38,
    comments: 8,
    createdAt: '2023-10-14 09:15'
  },
  {
    id: 3,
    username: '木质爱好者',
    avatar: 'https://i.pravatar.cc/150?img=3',
    feeling: '木质',
    title: '森林漫步：从清新柑橘到深邃木质的自然之旅',
    topNotes: ['香柠檬', '橙子'],
    middleNotes: ['雪松', '檀香'],
    baseNotes: ['广藿香', '沉香'],
    description: '喜欢木质调的朋友一定要试试这个搭配，非常有层次感！前调的香柠檬和橙子带来清新感，中调的雪松和檀香展现木质的温暖，后调的广藿香和沉香增添了深度和神秘感。',
    likes: 52,
    comments: 15,
    createdAt: '2023-10-13 16:45'
  },
  {
    id: 4,
    username: '东方香韵',
    avatar: 'https://i.pravatar.cc/150?img=4',
    feeling: '神秘',
    title: '东方秘境：乳香没药与龙涎香的神秘交融',
    topNotes: ['佛手柑', '黑胡椒'],
    middleNotes: ['乳香', '没药'],
    baseNotes: ['龙涎香', '麝香'],
    description: '这款神秘的东方调组合，佛手柑和黑胡椒的辛辣开场，乳香和没药的宗教感，最后以龙涎香和麝香收尾，充满了神秘而深邃的气息。',
    likes: 67,
    comments: 20,
    createdAt: '2023-10-12 20:10'
  },
  {
    id: 5,
    username: '花香迷',
    avatar: 'https://i.pravatar.cc/150?img=5',
    feeling: '优雅',
    title: '优雅女士的秘密：铃兰与依兰的高贵香气',
    topNotes: ['铃兰', '白桃'],
    middleNotes: ['依兰', '晚香玉'],
    baseNotes: ['檀香木', '香草'],
    description: '优雅的花香调，铃兰和白桃的清新，依兰和晚香玉的浓郁，檀香木和香草的温暖，适合优雅的女性在正式场合使用。',
    likes: 41,
    comments: 9,
    createdAt: '2023-10-11 11:30'
  },
  {
    id: 6,
    username: '果香爱好者',
    avatar: 'https://i.pravatar.cc/150?img=6',
    feeling: '活力',
    title: '青春活力：草莓荔枝与覆盆子的甜美盛宴',
    topNotes: ['草莓', '荔枝'],
    middleNotes: ['覆盆子', '牡丹'],
    baseNotes: ['焦糖', '麝香'],
    description: '充满活力的果香型，草莓和荔枝的甜美，覆盆子和牡丹的清新，焦糖和麝香的温暖，适合年轻活泼的女孩使用。',
    likes: 35,
    comments: 7,
    createdAt: '2023-10-10 15:45'
  },
  {
    id: 7,
    username: '温暖守护者',
    avatar: 'https://i.pravatar.cc/150?img=7',
    feeling: '温暖',
    title: '冬日暖阳：肉桂丁香与香草琥珀的温馨拥抱',
    topNotes: ['肉桂', '丁香'],
    middleNotes: ['肉豆蔻', '肉桂皮'],
    baseNotes: ['香草', '琥珀'],
    description: '寒冷冬日里的温暖选择，前调的肉桂和丁香带来辛辣温暖，中调的肉豆蔻和肉桂皮增添了深度，后调的香草和琥珀让整个香气更加柔和持久，仿佛被温暖的阳光包围。',
    likes: 29,
    comments: 5,
    createdAt: '2023-10-09 13:20'
  },
  {
    id: 8,
    username: '海洋探索者',
    avatar: 'https://i.pravatar.cc/150?img=8',
    feeling: '海洋',
    title: '海洋气息：海藻与海盐的清新海风体验',
    topNotes: ['柠檬', '薄荷'],
    middleNotes: ['海藻', '薰衣草'],
    baseNotes: ['海盐', '雪松'],
    description: '仿佛置身于海边的清新气息，前调的柠檬和薄荷带来明亮的开场，中调的海藻和薰衣草展现海洋的清新，后调的海盐和雪松让整个香气更加干净持久，适合喜欢海洋调的朋友。',
    likes: 32,
    comments: 8,
    createdAt: '2023-10-08 09:45'
  }
])

// 新帖子表单
const newPost = reactive({
  feeling: '',
  title: '',
  topNotes: [],
  middleNotes: [],
  baseNotes: [],
  description: ''
})

// 控制发布窗口
const showPostModal = ref(false)

// 打开发布窗口
const openPostModal = () => {
  if (!authStore.isAuthenticated) {
    alert('请先登录后再发布灵感！')
    return
  }
  showPostModal.value = true
}

// 关闭发布窗口
const closePostModal = () => {
  showPostModal.value = false
  resetNewPost()
}

// 重置新帖子表单
const resetNewPost = () => {
  newPost.feeling = ''
  newPost.title = ''
  newPost.topNotes = []
  newPost.middleNotes = []
  newPost.baseNotes = []
  newPost.description = ''
}

// 添加/移除香料到新帖子
const toggleNote = (noteType, note) => {
  const index = newPost[noteType].indexOf(note)
  if (index === -1) {
    newPost[noteType].push(note)
  } else {
    newPost[noteType].splice(index, 1)
  }
}

// 发布新帖子
const publishPost = () => {
  if (!newPost.title || !newPost.feeling || !newPost.topNotes.length || !newPost.middleNotes.length || !newPost.baseNotes.length) {
    alert('请填写完整的帖子信息，包括标题！')
    return
  }
  
  const post = {
    id: posts.value.length + 1,
    username: authStore.user.username,
    avatar: authStore.user.avatar,
    title: newPost.title,
    feeling: newPost.feeling,
    topNotes: [...newPost.topNotes],
    middleNotes: [...newPost.middleNotes],
    baseNotes: [...newPost.baseNotes],
    description: newPost.description,
    likes: 0,
    comments: 0,
    createdAt: new Date().toLocaleString('zh-CN', { year: 'numeric', month: '2-digit', day: '2-digit', hour: '2-digit', minute: '2-digit' })
  }
  
  posts.value.unshift(post)
  closePostModal()
  alert('发布成功！')
}

// 点赞帖子
const likePost = (postId) => {
  const post = posts.value.find(p => p.id === postId)
  if (post) {
    post.likes++
  }
}

// 帖子排序选项
const sortOption = ref('latest') // 'latest' or 'popular'

// 搜索关键词
const searchKeyword = ref('')

// 收藏的帖子ID
const savedPosts = ref(new Set())

// 评论相关功能
const comments = ref([
  { id: 1, postId: 1, username: '用户A', avatar: '', content: '这个搭配很有趣！', createdAt: '2023-10-15 15:00' },
  { id: 2, postId: 1, username: '用户B', avatar: '', content: '我也喜欢这样的组合', createdAt: '2023-10-15 15:30' },
  { id: 3, postId: 2, username: '用户C', avatar: '', content: '夏天用这个应该很棒', createdAt: '2023-10-14 10:00' }
])

// 新评论内容
const newComments = ref({}) // postId -> comment content

// 获取帖子的评论
const getPostComments = (postId) => {
  return comments.value.filter(comment => comment.postId === postId)
}

// 发表评论
const submitComment = (postId) => {
  if (!authStore.isAuthenticated) {
    alert('请先登录后再评论！')
    return
  }
  
  const content = newComments.value[postId]
  if (!content || !content.trim()) {
    alert('请输入评论内容！')
    return
  }
  
  const comment = {
    id: comments.value.length + 1,
    postId: postId,
    username: authStore.user.username,
    avatar: authStore.user.avatar,
    content: content.trim(),
    createdAt: new Date().toLocaleString('zh-CN', { year: 'numeric', month: '2-digit', day: '2-digit', hour: '2-digit', minute: '2-digit' })
  }
  
  comments.value.push(comment)
  
  // 更新帖子的评论数
  const post = posts.value.find(p => p.id === postId)
  if (post) {
    post.comments++
  }
  
  // 清空评论输入
  newComments.value[postId] = ''
}

// 切换评论区显示
const showComments = ref({}) // postId -> boolean
const toggleComments = (postId) => {
  showComments.value[postId] = !showComments.value[postId]
}

// 收藏/取消收藏帖子
const toggleSavePost = (postId) => {
  if (!authStore.isAuthenticated) {
    alert('请先登录后再收藏！')
    return
  }
  
  if (savedPosts.value.has(postId)) {
    savedPosts.value.delete(postId)
  } else {
    savedPosts.value.add(postId)
  }
}

// 检查帖子是否已收藏
const isPostSaved = (postId) => {
  return savedPosts.value.has(postId)
}

// 过滤和排序后的帖子
const filteredAndSortedPosts = computed(() => {
  let filtered = [...posts.value]
  
  // 标签过滤
  if (selectedTag.value && selectedTag.value !== '热门') {
    filtered = filtered.filter(post => 
      post.feeling.includes(selectedTag.value) ||
      post.topNotes.some(note => note.includes(selectedTag.value)) ||
      post.middleNotes.some(note => note.includes(selectedTag.value)) ||
      post.baseNotes.some(note => note.includes(selectedTag.value))
    )
  }
  
  // 搜索过滤
  if (searchKeyword.value.trim()) {
    const keyword = searchKeyword.value.trim().toLowerCase()
    filtered = filtered.filter(post => 
      post.feeling.toLowerCase().includes(keyword) ||
      post.description.toLowerCase().includes(keyword) ||
      post.username.toLowerCase().includes(keyword) ||
      post.topNotes.some(note => note.toLowerCase().includes(keyword)) ||
      post.middleNotes.some(note => note.toLowerCase().includes(keyword)) ||
      post.baseNotes.some(note => note.toLowerCase().includes(keyword))
    )
  }
  
  // 排序
  if (sortOption.value === 'popular') {
    filtered.sort((a, b) => (b.likes + b.comments * 2) - (a.likes + a.comments * 2))
  } else { // latest
    filtered.sort((a, b) => new Date(b.createdAt) - new Date(a.createdAt))
  }
  
  return filtered
})

// 切换标签
const toggleTag = (tag) => {
  if (selectedTag.value === tag) {
    selectedTag.value = ''
  } else {
    selectedTag.value = tag
  }
}

// 感觉与香料的匹配规则
const feelingToNotes = {
  // 情绪类
  '浪漫': {
    description: '营造浪漫氛围，适合约会或特殊场合',
    top: ['玫瑰', '茉莉', '晚香玉'],
    middle: ['鸢尾', '紫罗兰', '百合'],
    base: ['香草', '琥珀', '沉香']
  },
  '清新': {
    description: '清爽宜人，适合春夏季节或日常办公',
    top: ['柠檬', '香柠檬', '橙子'],
    middle: ['茉莉', '铃兰', '小苍兰'],
    base: ['雪松', '檀香', '麝香']
  },
  '温暖': {
    description: '温馨舒适，适合秋冬季节或晚间使用',
    top: ['肉桂', '丁香', '橙子'],
    middle: ['玫瑰', '香草', '巧克力'],
    base: ['琥珀', '沉香', '檀香']
  },
  '神秘': {
    description: '深邃迷人，适合晚宴或重要场合',
    top: ['黑加仑', '迷迭香', '薄荷'],
    middle: ['鸢尾', '紫罗兰', '晚香玉'],
    base: ['广藿香', '沉香', '麝香']
  },
  '活力': {
    description: '充满活力，适合运动或户外活动',
    top: ['柠檬', '葡萄柚', '橙子'],
    middle: ['薄荷', '迷迭香', '罗勒'],
    base: ['雪松', '香根草', '麝香']
  },
  '优雅': {
    description: '优雅高贵，适合正式场合或商务活动',
    top: ['香柠檬', '橙花油', '苦橙叶'],
    middle: ['玫瑰', '茉莉', '鸢尾'],
    base: ['雪松', '檀香', '琥珀']
  },
  '甜美': {
    description: '甜美可爱，适合年轻女性或休闲场合',
    top: ['桃子', '梨', '苹果'],
    middle: ['玫瑰', '茉莉', '铃兰'],
    base: ['香草', '焦糖', '蜂蜜']
  },
  '成熟': {
    description: '成熟稳重，适合成熟女性或正式场合',
    top: ['香柠檬', '橙子', '黑加仑'],
    middle: ['玫瑰', '晚香玉', '鸢尾'],
    base: ['广藿香', '沉香', '琥珀']
  },
  '木质': {
    description: '木质调为主，适合中性或喜欢自然的人',
    top: ['柠檬', '香柠檬', '橙子'],
    middle: ['雪松', '檀香', '香根草'],
    base: ['广藿香', '沉香', '麝香']
  },
  '海洋': {
    description: '海洋气息，适合夏季或喜欢清新感的人',
    top: ['柠檬', '葡萄柚', '橙子'],
    middle: ['模拟海风', '模拟水', '茉莉'],
    base: ['雪松', '檀香', '麝香']
  }
}

// 推荐按钮点击事件
const getRecommendation = () => {
  if (!feelingInput.value.trim()) {
    error.value = '请输入您想要的感觉'
    return
  }
  
  loading.value = true
  error.value = ''
  recommendations.value = null
  
  // 模拟AI思考延迟
  setTimeout(() => {
    const normalizedFeeling = feelingInput.value.trim().toLowerCase()
    let matchedFeeling = null
    
    // 查找匹配的感觉
    for (const [feeling, notes] of Object.entries(feelingToNotes)) {
      if (feeling.toLowerCase().includes(normalizedFeeling) || normalizedFeeling.includes(feeling.toLowerCase())) {
        matchedFeeling = feeling
        break
      }
    }
    
    if (matchedFeeling) {
      recommendations.value = {
        feeling: matchedFeeling,
        ...feelingToNotes[matchedFeeling]
      }
    } else {
      // 如果没有直接匹配，尝试使用模糊匹配或推荐默认组合
      error.value = '没有找到完全匹配的感觉，为您推荐一个经典组合'
      recommendations.value = {
        feeling: '经典',
        description: '经典的香水组合，适合各种场合',
        top: ['柠檬', '玫瑰', '茉莉'],
        middle: ['铃兰', '鸢尾', '紫罗兰'],
        base: ['香草', '琥珀', '雪松']
      }
    }
    
    loading.value = false
  }, 1500)
}

// 将推荐的香料添加到定制中
const addRecommendationToCustomization = () => {
  if (recommendations.value) {
    // 重置当前选择
    perfumeStore.resetCustomization()
    
    // 添加推荐的香料
    recommendations.value.top.forEach(note => perfumeStore.addNote('top', note))
    recommendations.value.middle.forEach(note => perfumeStore.addNote('middle', note))
    recommendations.value.base.forEach(note => perfumeStore.addNote('base', note))
    
    // 提示用户
    alert('推荐的香料已添加到定制中！')
  }
}
</script>

<template>
  <div class="ai-assistant-container">
    <div class="ai-assistant-header">
      <h1>AI香料搭配创意助手</h1>
      <p>告诉我们您想要的感觉，让AI为您推荐完美的香料组合</p>
    </div>
    
    <div class="ai-assistant-main">
      <div class="input-section">
        <div class="feeling-input-group">
          <input 
            type="text" 
            v-model="feelingInput"
            placeholder="请输入您想要的感觉（例如：浪漫、清新、温暖、神秘）"
            class="feeling-input"
          />
          <button 
            @click="getRecommendation"
            :disabled="loading"
            class="recommend-btn"
          >
            {{ loading ? '推荐中...' : '获取推荐' }}
          </button>
        </div>
        
        <div class="suggested-feelings">
          <span class="suggestion-label">热门感觉：</span>
          <button 
            v-for="feeling in Object.keys(feelingToNotes)" 
            :key="feeling"
            @click="feelingInput = feeling"
            class="feeling-tag"
          >
            {{ feeling }}
          </button>
        </div>
        
        <p v-if="error" class="error-message">{{ error }}</p>
      </div>
      
      <div v-if="recommendations" class="result-section">
        <div class="result-header">
          <h2>基于"{{ recommendations.feeling }}"的推荐</h2>
          <button 
            @click="addRecommendationToCustomization"
            class="add-to-custom-btn"
          >
            添加到定制
          </button>
        </div>
        
        <div class="result-description">
          <p>{{ recommendations.description }}</p>
        </div>
        
        <div class="notes-container">
          <div class="note-section">
            <h3>前调</h3>
            <div class="note-tags">
              <span v-for="note in recommendations.top" :key="note" class="note-tag">
                {{ note }}
              </span>
            </div>
          </div>
          
          <div class="note-section">
            <h3>中调</h3>
            <div class="note-tags">
              <span v-for="note in recommendations.middle" :key="note" class="note-tag">
                {{ note }}
              </span>
            </div>
          </div>
          
          <div class="note-section">
            <h3>后调</h3>
            <div class="note-tags">
              <span v-for="note in recommendations.base" :key="note" class="note-tag">
                {{ note }}
              </span>
            </div>
          </div>
        </div>
      </div>
    </div>
    
    <!-- 分享社区部分 -->
    <div class="community-section">
      <div class="community-header">
        <h2>香料搭配灵感社区</h2>
        <button @click="openPostModal" class="publish-btn">发布灵感</button>
      </div>
      
      <!-- 标签分类功能 -->
      <div class="tags-container">
        <span class="tags-label">分类标签：</span>
        <div class="tag-options">
          <button 
            v-for="tag in tags" 
            :key="tag" 
            @click="toggleTag(tag)" 
            class="tag-option"
            :class="{ 'selected': selectedTag.value === tag }"
          >
            {{ tag }}
          </button>
        </div>
      </div>
      
      <!-- 搜索和排序功能 -->
      <div class="community-controls">
        <div class="search-box">
          <input type="text" v-model="searchKeyword" placeholder="搜索灵感、感觉或香料..." class="search-input">
        </div>
        
        <div class="sort-options">
          <label for="sort">排序方式：</label>
          <select id="sort" v-model="sortOption" class="sort-select">
            <option value="latest">最新发布</option>
            <option value="popular">最受欢迎</option>
          </select>
        </div>
      </div>
      
      <div class="posts-container">
        <div v-for="post in filteredAndSortedPosts" :key="post.id" class="post-card">
          <div class="post-header">
            <div class="user-info">
              <div class="user-avatar" :style="{ backgroundImage: post.avatar ? `url(${post.avatar})` : 'none' }">
                <span v-if="!post.avatar">{{ post.username.charAt(0).toUpperCase() }}</span>
              </div>
              <div>
                <div class="username">{{ post.username }}</div>
                <div class="post-time">{{ post.createdAt }}</div>
              </div>
            </div>
            
            <button @click="toggleSavePost(post.id)" class="save-btn" :class="{ 'saved': isPostSaved(post.id) }">
              <span class="icon">{{ isPostSaved(post.id) ? '⭐' : '☆' }}</span>
            </button>
          </div>
          
          <div class="post-content">
            <h3 class="post-title">{{ post.title }}</h3>
            <h4 class="post-feeling">基于"{{ post.feeling }}"的搭配</h4>
            <p v-if="post.description" class="post-description">{{ post.description }}</p>
            
            <div class="post-notes">
              <div class="note-group">
                <h4>前调</h4>
                <div class="note-tags">
                  <span v-for="note in post.topNotes" :key="note" class="note-tag">{{ note }}</span>
                </div>
              </div>
              
              <div class="note-group">
                <h4>中调</h4>
                <div class="note-tags">
                  <span v-for="note in post.middleNotes" :key="note" class="note-tag">{{ note }}</span>
                </div>
              </div>
              
              <div class="note-group">
                <h4>后调</h4>
                <div class="note-tags">
                  <span v-for="note in post.baseNotes" :key="note" class="note-tag">{{ note }}</span>
                </div>
              </div>
            </div>
          </div>
          
          <div class="post-actions">
            <button @click="likePost(post.id)" class="action-btn like-btn">
              <span class="icon">❤️</span>
              <span>{{ post.likes }}</span>
            </button>
            <button @click="toggleComments(post.id)" class="action-btn comment-btn">
              <span class="icon">💬</span>
              <span>{{ post.comments }}</span>
            </button>
          </div>
          
          <!-- 评论区 -->
          <div v-if="showComments[post.id]" class="comments-section">
            <div class="comments-list">
              <div v-for="comment in getPostComments(post.id)" :key="comment.id" class="comment-item">
                <div class="comment-avatar" :style="{ backgroundImage: comment.avatar ? `url(${comment.avatar})` : 'none' }">
                  <span v-if="!comment.avatar">{{ comment.username.charAt(0).toUpperCase() }}</span>
                </div>
                <div class="comment-content">
                  <div class="comment-header">
                    <span class="comment-username">{{ comment.username }}</span>
                    <span class="comment-time">{{ comment.createdAt }}</span>
                  </div>
                  <div class="comment-text">{{ comment.content }}</div>
                </div>
              </div>
            </div>
            
            <div class="comment-input-section">
              <textarea 
                v-model="newComments[post.id]" 
                placeholder="写下您的评论..." 
                class="comment-input"
                rows="2"
              ></textarea>
              <button @click="submitComment(post.id)" class="submit-comment-btn">发送</button>
            </div>
          </div>
        </div>
        
        <div v-if="filteredAndSortedPosts.length === 0" class="no-posts">
          <p>没有找到匹配的灵感，请尝试其他搜索关键词。</p>
        </div>
      </div>
    </div>
    
    <!-- 发布窗口模态框 -->
    <div v-if="showPostModal" class="modal-overlay" @click="closePostModal">
      <div class="modal-content" @click.stop>
        <div class="modal-header">
          <h3>发布香料搭配灵感</h3>
          <button @click="closePostModal" class="close-btn">&times;</button>
        </div>
        
        <div class="modal-body">
          <div class="form-group">
            <label for="title">帖子标题</label>
            <input type="text" id="title" v-model="newPost.title" placeholder="例如：约会必备：浪漫玫瑰与温暖琥珀的完美邂逅" class="form-input">
          </div>
          
          <div class="form-group">
            <label for="feeling">想要的感觉</label>
            <input type="text" id="feeling" v-model="newPost.feeling" placeholder="例如：浪漫、清新、温暖" class="form-input">
          </div>
          
          <div class="form-group">
            <label>选择香料</label>
            
            <div class="note-selection">
              <div class="note-type">
                <h4>前调</h4>
                <div class="note-options">
                  <button v-for="note in ['柠檬', '香柠檬', '橙子', '葡萄柚', '桃子', '梨', '苹果', '黑加仑', '薄荷']" 
                          :key="note" 
                          @click="toggleNote('topNotes', note)" 
                          :class="['note-option', { 'selected': newPost.topNotes.includes(note) }]">
                    {{ note }}
                  </button>
                </div>
              </div>
              
              <div class="note-type">
                <h4>中调</h4>
                <div class="note-options">
                  <button v-for="note in ['玫瑰', '茉莉', '铃兰', '紫罗兰', '鸢尾', '晚香玉', '薄荷', '迷迭香', '罗勒', '雪松', '檀香', '香根草', '模拟海风', '模拟水']" 
                          :key="note" 
                          @click="toggleNote('middleNotes', note)" 
                          :class="['note-option', { 'selected': newPost.middleNotes.includes(note) }]">
                    {{ note }}
                  </button>
                </div>
              </div>
              
              <div class="note-type">
                <h4>后调</h4>
                <div class="note-options">
                  <button v-for="note in ['香草', '琥珀', '沉香', '广藿香', '麝香', '雪松', '檀香', '香根草', '焦糖', '蜂蜜']" 
                          :key="note" 
                          @click="toggleNote('baseNotes', note)" 
                          :class="['note-option', { 'selected': newPost.baseNotes.includes(note) }]">
                    {{ note }}
                  </button>
                </div>
              </div>
            </div>
          </div>
          
          <div class="form-group">
            <label for="description">灵感描述（可选）</label>
            <textarea id="description" v-model="newPost.description" placeholder="分享您的创作灵感和使用场景..." class="form-textarea" rows="4"></textarea>
          </div>
        </div>
        
        <div class="modal-footer">
          <button @click="closePostModal" class="cancel-btn">取消</button>
          <button @click="publishPost" class="confirm-btn">发布</button>
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.ai-assistant-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 2rem;
}

.ai-assistant-header {
  text-align: center;
  margin-bottom: 3rem;
}

.ai-assistant-header h1 {
  font-size: 2.5rem;
  color: var(--text-primary);
  margin-bottom: 0.5rem;
}

.ai-assistant-header p {
  font-size: 1.2rem;
  color: var(--text-secondary);
}

.ai-assistant-main {
  display: flex;
  flex-direction: column;
  gap: 2rem;
}

.input-section {
  background-color: var(--bg-secondary);
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.feeling-input-group {
  display: flex;
  gap: 1rem;
  margin-bottom: 1.5rem;
}

.feeling-input {
  flex: 1;
  padding: 0.75rem 1rem;
  font-size: 1.1rem;
  border: 1px solid var(--border-color);
  border-radius: 4px;
  transition: border-color 0.3s ease;
}

.feeling-input:focus {
  outline: none;
  border-color: var(--accent-primary);
}

.recommend-btn {
  padding: 0.75rem 1.5rem;
  font-size: 1.1rem;
  background-color: var(--accent-primary);
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.recommend-btn:hover:not(:disabled) {
  background-color: #5a0fb8;
}

.recommend-btn:disabled {
  opacity: 0.7;
  cursor: not-allowed;
}

.suggested-feelings {
  display: flex;
  flex-wrap: wrap;
  gap: 0.5rem;
  align-items: center;
}

.suggestion-label {
  color: var(--text-secondary);
  font-weight: 500;
}

.feeling-tag {
  padding: 0.5rem 1rem;
  background-color: var(--bg-tertiary);
  color: var(--text-primary);
  border: 1px solid var(--border-color);
  border-radius: 20px;
  cursor: pointer;
  font-size: 0.9rem;
  transition: all 0.3s ease;
}

.feeling-tag:hover {
  background-color: var(--accent-primary);
  color: white;
  border-color: var(--accent-primary);
}

.error-message {
  color: #d9534f;
  margin-top: 1rem;
  font-size: 0.9rem;
}

.result-section {
  background-color: var(--bg-secondary);
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.result-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 1rem;
}

.result-header h2 {
  font-size: 1.8rem;
  color: var(--text-primary);
}

.add-to-custom-btn {
  padding: 0.5rem 1rem;
  background-color: var(--accent-secondary);
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.add-to-custom-btn:hover {
  background-color: #2068d4;
}

.result-description {
  margin-bottom: 2rem;
  padding: 1rem;
  background-color: var(--bg-primary);
  border-radius: 4px;
  border-left: 4px solid var(--accent-primary);
}

.result-description p {
  color: var(--text-secondary);
  font-size: 1.1rem;
  line-height: 1.6;
}

.notes-container {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 1.5rem;
}

.note-section h3 {
  font-size: 1.3rem;
  color: var(--text-primary);
  margin-bottom: 1rem;
  padding-bottom: 0.5rem;
  border-bottom: 2px solid var(--accent-primary);
}

.note-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 0.5rem;
}

.note-tag {
  padding: 0.5rem 1rem;
  background-color: var(--bg-primary);
  color: var(--accent-primary);
  border: 1px solid var(--accent-primary);
  border-radius: 20px;
  font-size: 0.9rem;
  transition: all 0.3s ease;
}

.note-tag:hover {
  background-color: var(--accent-primary);
  color: white;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .feeling-input-group {
    flex-direction: column;
  }
  
  .result-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 1rem;
  }
  
  .notes-container {
    grid-template-columns: 1fr;
  }
}

/* 社区部分样式 */
.community-section {
  margin-top: 3rem;
  padding: 2rem;
  background-color: var(--bg-secondary);
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.community-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 2rem;
}

.community-header h2 {
  font-size: 2rem;
  color: var(--text-primary);
  margin: 0;
}

.publish-btn {
  padding: 0.75rem 1.5rem;
  background-color: var(--accent-primary);
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 1rem;
  transition: background-color 0.3s ease;
}

.publish-btn:hover {
  background-color: #5a0fb8;
}

.posts-container {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
  gap: 1.5rem;
}

.post-card {
  background-color: var(--bg-primary);
  border: 1px solid var(--border-color);
  border-radius: 8px;
  padding: 1.5rem;
  transition: box-shadow 0.3s ease;
}

.post-card:hover {
  box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

.post-header {
  margin-bottom: 1rem;
}

.post-header .user-info {
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.post-header .user-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  background-color: var(--accent-primary);
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
  background-size: cover;
  background-position: center;
}

.post-header .username {
  font-weight: 500;
  color: var(--text-primary);
}

.post-header .post-time {
  font-size: 0.8rem;
  color: var(--text-secondary);
}

.post-content {
  margin-bottom: 1.5rem;
}

.post-title {
  font-size: 1.35rem;
  color: var(--text-primary);
  margin-bottom: 0.5rem;
  line-height: 1.4;
  font-weight: 600;
}

.post-feeling {
  font-size: 1rem;
  color: var(--text-secondary);
  margin-bottom: 0.75rem;
  font-weight: 500;
  padding-bottom: 0.5rem;
  border-bottom: 1px solid var(--border-color);
  display: inline-block;
}

.post-description {
  color: var(--text-secondary);
  margin-bottom: 1.25rem;
  line-height: 1.5;
}

.post-notes {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.note-group h4 {
  font-size: 1rem;
  color: var(--text-primary);
  margin-bottom: 0.75rem;
  padding-bottom: 0.25rem;
  border-bottom: 1px solid var(--border-color);
}

.note-group .note-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 0.5rem;
}

.note-group .note-tag {
  padding: 0.4rem 0.8rem;
  background-color: var(--bg-tertiary);
  color: var(--accent-primary);
  border: 1px solid var(--accent-primary);
  border-radius: 16px;
  font-size: 0.8rem;
}

.post-actions {
  display: flex;
  gap: 1rem;
  padding-top: 1rem;
  border-top: 1px solid var(--border-color);
}

.action-btn {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  padding: 0.5rem 1rem;
  background: none;
  border: 1px solid var(--border-color);
  border-radius: 20px;
  color: var(--text-primary);
  cursor: pointer;
  font-size: 0.9rem;
  transition: all 0.3s ease;
}

.action-btn:hover {
  background-color: var(--bg-tertiary);
  border-color: var(--accent-primary);
  color: var(--accent-primary);
}

.action-btn .icon {
  font-size: 1rem;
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
  background-color: var(--bg-primary);
  border-radius: 8px;
  width: 90%;
  max-width: 800px;
  max-height: 90vh;
  overflow-y: auto;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.2);
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 1.5rem;
  border-bottom: 1px solid var(--border-color);
}

.modal-header h3 {
  margin: 0;
  color: var(--text-primary);
}

.close-btn {
  background: none;
  border: none;
  font-size: 1.5rem;
  cursor: pointer;
  color: var(--text-secondary);
  padding: 0;
  width: 30px;
  height: 30px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 4px;
  transition: background-color 0.3s ease;
}

.close-btn:hover {
  background-color: var(--bg-secondary);
}

.modal-body {
  padding: 1.5rem;
}

.form-group {
  margin-bottom: 1.5rem;
}

.form-group label {
  display: block;
  margin-bottom: 0.5rem;
  font-weight: 500;
  color: var(--text-primary);
}

.form-input, .form-textarea {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid var(--border-color);
  border-radius: 4px;
  font-size: 1rem;
  transition: border-color 0.3s ease;
  box-sizing: border-box;
}

.form-input:focus, .form-textarea:focus {
  outline: none;
  border-color: var(--accent-primary);
}

.form-textarea {
  resize: vertical;
  min-height: 100px;
}

.note-selection {
  display: flex;
  flex-direction: column;
  gap: 1.5rem;
}

.note-type h4 {
  color: var(--text-primary);
  margin-bottom: 1rem;
  padding-bottom: 0.25rem;
  border-bottom: 1px solid var(--border-color);
}

.note-options {
  display: flex;
  flex-wrap: wrap;
  gap: 0.75rem;
}

.note-option {
  padding: 0.5rem 1rem;
  background-color: var(--bg-tertiary);
  border: 1px solid var(--border-color);
  border-radius: 20px;
  cursor: pointer;
  font-size: 0.9rem;
  transition: all 0.3s ease;
}

.note-option:hover {
  background-color: var(--bg-secondary);
  border-color: var(--accent-primary);
}

.note-option.selected {
  background-color: var(--accent-primary);
  color: white;
  border-color: var(--accent-primary);
}

.modal-footer {
  display: flex;
  justify-content: flex-end;
  gap: 1rem;
  padding: 1.5rem;
  border-top: 1px solid var(--border-color);
}

.cancel-btn {
  padding: 0.75rem 1.5rem;
  background-color: var(--bg-tertiary);
  color: var(--text-primary);
  border: 1px solid var(--border-color);
  border-radius: 4px;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.cancel-btn:hover {
  background-color: var(--bg-secondary);
}

.confirm-btn {
  padding: 0.75rem 1.5rem;
  background-color: var(--accent-primary);
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.confirm-btn:hover {
  background-color: #5a0fb8;
}

/* 标签分类样式 */
.tags-container {
  display: flex;
  align-items: center;
  gap: 1rem;
  margin-bottom: 1.5rem;
  flex-wrap: wrap;
}

.tags-label {
  font-weight: 500;
  color: var(--text-primary);
  font-size: 0.95rem;
}

.tag-options {
  display: flex;
  gap: 0.75rem;
  flex-wrap: wrap;
}

.tag-option {
  padding: 0.5rem 1rem;
  border: 1px solid var(--border-color);
  border-radius: 20px;
  background-color: var(--bg-primary);
  color: var(--text-primary);
  cursor: pointer;
  font-size: 0.9rem;
  transition: all 0.3s ease;
}

.tag-option:hover {
  background-color: var(--bg-tertiary);
  border-color: var(--accent-primary);
  color: var(--accent-primary);
}

.tag-option.selected {
  background-color: var(--accent-primary);
  color: white;
  border-color: var(--accent-primary);
}

/* 社区控制部分样式 */
.community-controls {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 2rem;
  gap: 1rem;
  flex-wrap: wrap;
}

.search-box {
  flex: 1;
  min-width: 250px;
}

.search-input {
  width: 100%;
  padding: 0.75rem 1rem;
  border: 1px solid var(--border-color);
  border-radius: 25px;
  font-size: 1rem;
  transition: border-color 0.3s ease;
}

.search-input:focus {
  outline: none;
  border-color: var(--accent-primary);
}

.sort-options {
  display: flex;
  align-items: center;
  gap: 0.75rem;
}

.sort-options label {
  color: var(--text-primary);
  font-weight: 500;
}

.sort-select {
  padding: 0.5rem 1rem;
  border: 1px solid var(--border-color);
  border-radius: 4px;
  background-color: var(--bg-primary);
  color: var(--text-primary);
  font-size: 1rem;
  cursor: pointer;
  transition: border-color 0.3s ease;
}

.sort-select:focus {
  outline: none;
  border-color: var(--accent-primary);
}

/* 帖子卡片增强样式 */
.post-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.save-btn {
  background: none;
  border: none;
  cursor: pointer;
  font-size: 1.2rem;
  color: var(--text-secondary);
  transition: all 0.3s ease;
  padding: 0.5rem;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
}

.save-btn:hover {
  background-color: var(--bg-tertiary);
  color: #ffd700;
}

.save-btn.saved {
  color: #ffd700;
}

/* 评论区样式 */
.comments-section {
  margin-top: 1.5rem;
  padding-top: 1.5rem;
  border-top: 1px solid var(--border-color);
}

.comments-list {
  margin-bottom: 1.5rem;
  max-height: 250px;
  overflow-y: auto;
}

.comment-item {
  display: flex;
  gap: 0.75rem;
  margin-bottom: 1rem;
}

.comment-avatar {
  width: 32px;
  height: 32px;
  border-radius: 50%;
  background-color: var(--accent-primary);
  color: white;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
  font-size: 0.8rem;
  background-size: cover;
  background-position: center;
  flex-shrink: 0;
}

.comment-content {
  flex: 1;
}

.comment-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 0.25rem;
}

.comment-username {
  font-weight: 500;
  color: var(--text-primary);
  font-size: 0.9rem;
}

.comment-time {
  font-size: 0.75rem;
  color: var(--text-secondary);
}

.comment-text {
  color: var(--text-primary);
  line-height: 1.5;
  font-size: 0.95rem;
}

.comment-input-section {
  display: flex;
  gap: 0.75rem;
}

.comment-input {
  flex: 1;
  padding: 0.75rem;
  border: 1px solid var(--border-color);
  border-radius: 4px;
  resize: vertical;
  font-size: 0.95rem;
  transition: border-color 0.3s ease;
  min-height: 60px;
}

.comment-input:focus {
  outline: none;
  border-color: var(--accent-primary);
}

.submit-comment-btn {
  padding: 0.75rem 1.5rem;
  background-color: var(--accent-primary);
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 0.95rem;
  transition: background-color 0.3s ease;
  align-self: flex-end;
}

.submit-comment-btn:hover {
  background-color: #5a0fb8;
}

/* 无帖子提示 */
.no-posts {
  grid-column: 1 / -1;
  text-align: center;
  padding: 3rem;
  color: var(--text-secondary);
  background-color: var(--bg-primary);
  border-radius: 8px;
  border: 2px dashed var(--border-color);
}

/* 社区部分响应式设计 */
@media (max-width: 768px) {
  .community-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 1rem;
  }
  
  .community-controls {
    flex-direction: column;
    align-items: stretch;
  }
  
  .search-box {
    min-width: auto;
  }
  
  .sort-options {
    justify-content: flex-end;
  }
  
  .posts-container {
    grid-template-columns: 1fr;
  }
  
  .comment-input-section {
    flex-direction: column;
  }
  
  .submit-comment-btn {
    align-self: flex-end;
  }
  
  .modal-content {
    width: 95%;
    margin: 1rem;
  }
  
  .note-options {
    gap: 0.5rem;
  }
  
  .note-option {
    padding: 0.4rem 0.75rem;
    font-size: 0.85rem;
  }
}
</style>