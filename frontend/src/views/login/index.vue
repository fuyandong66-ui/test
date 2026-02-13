<template>
  <div class="login-container">
    <div class="login-form-wrapper">
      <div class="login-logo">
        <h2>场地预约管理系统</h2>
      </div>
      <el-form
        ref="loginFormRef"
        :model="loginForm"
        :rules="loginRules"
        label-position="top"
        class="login-form"
      >
        <el-form-item label="用户名" prop="username">
          <el-input
            v-model="loginForm.username"
            placeholder="请输入用户名"
            prefix-icon="User"
            clearable
            @keyup.enter="handleLogin"
          />
        </el-form-item>
        <el-form-item label="密码" prop="password">
          <el-input
            v-model="loginForm.password"
            type="password"
            placeholder="请输入密码"
            prefix-icon="Lock"
            show-password
            @keyup.enter="handleLogin"
          />
        </el-form-item>
        <el-form-item>
          <el-checkbox v-model="loginForm.rememberMe">记住我</el-checkbox>
          <el-link type="primary" :underline="false" class="forget-password">忘记密码?</el-link>
        </el-form-item>
        <el-form-item>
          <el-button
            type="primary"
            class="login-button"
            :loading="loading"
            @click="handleLogin"
          >
            登录
          </el-button>
        </el-form-item>
      </el-form>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { login } from '@/api/auth'

// 路由实例
const router = useRouter()

// 登录表单引用
const loginFormRef = ref()

// 加载状态
const loading = ref(false)

// 登录表单
const loginForm = reactive({
  username: '',
  password: '',
  rememberMe: false
})

// 登录表单规则
const loginRules = reactive({
  username: [
    { required: true, message: '请输入用户名', trigger: 'blur' },
    { min: 3, max: 20, message: '用户名长度在 3 到 20 个字符', trigger: 'blur' }
  ],
  password: [
    { required: true, message: '请输入密码', trigger: 'blur' },
    { min: 6, max: 20, message: '密码长度在 6 到 20 个字符', trigger: 'blur' }
  ]
})

// 处理登录
const handleLogin = async () => {
  // 表单验证
  if (!loginFormRef.value) return
  await loginFormRef.value.validate(async (valid, fields) => {
    if (valid) {
      try {
        loading.value = true
        // 调用登录接口
        const response = await login(loginForm)
        // 保存token
        localStorage.setItem('token', response.data)
        // 如果记住我，则保存用户名和密码
        if (loginForm.rememberMe) {
          localStorage.setItem('username', loginForm.username)
          localStorage.setItem('password', loginForm.password)
        } else {
          localStorage.removeItem('username')
          localStorage.removeItem('password')
        }
        // 提示登录成功
        ElMessage.success('登录成功')
        // 跳转到首页
        router.push('/')
      } catch (error) {
        ElMessage.error(error.response?.data?.message || '登录失败')
      } finally {
        loading.value = false
      }
    } else {
      console.log('表单验证失败:', fields)
    }
  })
}

// 初始化表单
const initForm = () => {
  // 如果记住了用户名和密码，则自动填充
  const username = localStorage.getItem('username')
  const password = localStorage.getItem('password')
  if (username && password) {
    loginForm.username = username
    loginForm.password = password
    loginForm.rememberMe = true
  }
}

// 页面加载时初始化表单
initForm()
</script>

<style lang="scss" scoped>
.login-container {
  height: 100vh;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  display: flex;
  justify-content: center;
  align-items: center;
}

.login-form-wrapper {
  width: 400px;
  background: #fff;
  border-radius: 10px;
  padding: 30px;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
}

.login-logo {
  text-align: center;
  margin-bottom: 30px;
  h2 {
    color: #333;
    font-weight: 600;
  }
}

.login-form {
  .el-form-item {
    margin-bottom: 25px;
  }
}

.login-button {
  width: 100%;
  height: 40px;
  font-size: 16px;
}

.forget-password {
  float: right;
}

// 响应式设计
@media (max-width: 768px) {
  .login-form-wrapper {
    width: 90%;
    padding: 20px;
  }
}
</style>