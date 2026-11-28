<template>
  <div class="login-page">
    <canvas ref="canvasRef" class="ai-canvas"></canvas>

    <div class="glow-orb glow-orb--1"></div>
    <div class="glow-orb glow-orb--2"></div>
    <div class="glow-orb glow-orb--3"></div>

    <section class="hero-panel">
      <div class="hero-inner">
        <div class="brand-row">
          <div class="logo-mark">
            <div class="logo-ring"></div>
            <el-icon :size="28"><Cpu /></el-icon>
          </div>
          <span class="brand-name">AI 智能仓库管理系统</span>
        </div>

        <div class="hero-title">
          <h1>
            <span class="title-line">AI 驱动</span>
            <span class="title-line accent">智慧仓储新时代</span>
          </h1>
          <p class="hero-desc">
            基于大语言模型的智能仓储管理平台，AI 辅助完成入库审核、库存预测、异常预警与数据分析，让仓库管理更高效、更精准。
          </p>
        </div>

        <div class="feature-cards">
          <div class="feature-card">
            <div class="fc-icon"><el-icon><TrendCharts /></el-icon></div>
            <div class="fc-body">
              <strong>AI 智能分析</strong>
              <span>实时库存趋势预测与异常检测</span>
            </div>
          </div>
          <div class="feature-card">
            <div class="fc-icon"><el-icon><ChatDotRound /></el-icon></div>
            <div class="fc-body">
              <strong>自然语言交互</strong>
              <span>对话式查询库存、生成报表</span>
            </div>
          </div>
          <div class="feature-card">
            <div class="fc-icon"><el-icon><MagicStick /></el-icon></div>
            <div class="fc-body">
              <strong>智能流程自动化</strong>
              <span>AI 辅助入库出库审核审批</span>
            </div>
          </div>
        </div>

        <div class="stats-row">
          <div class="stat-item">
            <span class="stat-num">99.7<small>%</small></span>
            <span class="stat-label">库存准确率</span>
          </div>
          <div class="stat-divider"></div>
          <div class="stat-item">
            <span class="stat-num">&lt;30<small>ms</small></span>
            <span class="stat-label">AI 响应延迟</span>
          </div>
          <div class="stat-divider"></div>
          <div class="stat-item">
            <span class="stat-num">24<small>h</small></span>
            <span class="stat-label">智能监控在线</span>
          </div>
        </div>
      </div>
    </section>

    <section class="form-panel">
      <div class="login-card">
        <div class="card-header">
          <el-icon :size="22" class="header-icon"><Key /></el-icon>
          <div>
            <h2>欢迎回来</h2>
            <p>登录 AI 智能管理后台</p>
          </div>
        </div>

        <div class="role-switch">
          <button
            type="button"
            :class="{ active: form.username === 'admin' }"
            @click="fillDemo('admin')"
          >
            <span class="rs-dot"></span>
            <div>
              <strong>管理员</strong>
              <small>系统配置 · 全局数据</small>
            </div>
          </button>
          <button
            type="button"
            :class="{ active: form.username === 'keeper' }"
            @click="fillDemo('keeper')"
          >
            <span class="rs-dot"></span>
            <div>
              <strong>仓管员</strong>
              <small>入库出库 · 盘点预警</small>
            </div>
          </button>
        </div>

        <el-form
          ref="formRef"
          :model="form"
          :rules="rules"
          class="login-form"
          @keyup.enter="submit"
        >
          <el-form-item prop="username">
            <el-input
              v-model="form.username"
              size="large"
              placeholder="请输入账号"
              prefix-icon="User"
            />
          </el-form-item>
          <el-form-item prop="password">
            <el-input
              v-model="form.password"
              size="large"
              type="password"
              show-password
              placeholder="请输入密码"
              prefix-icon="Lock"
            />
          </el-form-item>
          <el-button
            class="submit-btn"
            type="primary"
            size="large"
            :loading="loading"
            @click="submit"
          >
            <template v-if="!loading">
              <el-icon><Right /></el-icon>
              <span>登 录</span>
            </template>
            <template v-else>正在验证身份...</template>
          </el-button>
        </el-form>

        <div class="card-footer">
          <span class="footer-hint">演示账号</span>
          <div class="footer-tags">
            <el-tag effect="plain" round>admin / 123456</el-tag>
            <el-tag effect="plain" round>keeper / 123456</el-tag>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<script setup>
import { reactive, ref, onMounted, onUnmounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { useAuthStore } from '../store/auth'

const router = useRouter()
const auth = useAuthStore()
const formRef = ref()
const loading = ref(false)
const canvasRef = ref(null)

const form = reactive({ username: '', password: '' })
const rules = {
  username: [{ required: true, message: '请输入账号', trigger: 'blur' }],
  password: [{ required: true, message: '请输入密码', trigger: 'blur' }]
}

const fillDemo = (username) => {
  form.username = username
  form.password = '123456'
}

const submit = async () => {
  await formRef.value.validate()
  loading.value = true
  try {
    await auth.signIn(form)
    router.push('/dashboard')
  } catch (error) {
    ElMessage.error(error.message || '登录失败，请检查账号和密码')
  } finally {
    loading.value = false
  }
}

let animId = null
onMounted(() => {
  const canvas = canvasRef.value
  if (!canvas) return
  const ctx = canvas.getContext('2d')
  const particles = []
  const count = 80
  let w, h

  const resize = () => {
    w = canvas.width = canvas.offsetWidth
    h = canvas.height = canvas.offsetHeight
  }
  resize()
  window.addEventListener('resize', resize)

  for (let i = 0; i < count; i++) {
    particles.push({
      x: Math.random() * w,
      y: Math.random() * h,
      vx: (Math.random() - 0.5) * 0.4,
      vy: (Math.random() - 0.5) * 0.4,
      r: Math.random() * 2 + 0.5
    })
  }

  const draw = () => {
    ctx.clearRect(0, 0, w, h)
    for (let i = 0; i < particles.length; i++) {
      const p = particles[i]
      p.x += p.vx
      p.y += p.vy
      if (p.x < 0 || p.x > w) p.vx *= -1
      if (p.y < 0 || p.y > h) p.vy *= -1

      ctx.beginPath()
      ctx.arc(p.x, p.y, p.r, 0, Math.PI * 2)
      ctx.fillStyle = 'rgba(0, 212, 255, 0.5)'
      ctx.fill()

      for (let j = i + 1; j < particles.length; j++) {
        const q = particles[j]
        const dx = p.x - q.x
        const dy = p.y - q.y
        const dist = Math.sqrt(dx * dx + dy * dy)
        if (dist < 120) {
          ctx.beginPath()
          ctx.moveTo(p.x, p.y)
          ctx.lineTo(q.x, q.y)
          ctx.strokeStyle = `rgba(0, 212, 255, ${0.08 * (1 - dist / 120)})`
          ctx.stroke()
        }
      }
    }
    animId = requestAnimationFrame(draw)
  }
  draw()
})

onUnmounted(() => {
  if (animId) cancelAnimationFrame(animId)
})
</script>

<style scoped>
.login-page {
  position: relative;
  height: 100vh;
  display: grid;
  grid-template-columns: 1fr 1fr;
  background: #f0f5ff;
  overflow: hidden;
  font-family: "Microsoft YaHei", "PingFang SC", sans-serif;
}

.ai-canvas {
  position: absolute;
  inset: 0;
  width: 100%;
  height: 100%;
  pointer-events: none;
  z-index: 0;
}

.glow-orb {
  position: absolute;
  border-radius: 50%;
  filter: blur(120px);
  pointer-events: none;
  z-index: 0;
  animation: orbFloat 12s ease-in-out infinite;
}
.glow-orb--1 {
  width: 500px;
  height: 500px;
  top: -120px;
  left: -80px;
  background: rgba(59, 130, 246, 0.18);
  animation-delay: 0s;
}
.glow-orb--2 {
  width: 400px;
  height: 400px;
  bottom: -100px;
  right: 10%;
  background: rgba(124, 58, 237, 0.14);
  animation-delay: -4s;
}
.glow-orb--3 {
  width: 350px;
  height: 350px;
  top: 40%;
  left: 45%;
  background: rgba(0, 212, 255, 0.12);
  animation-delay: -8s;
}

@keyframes orbFloat {
  0%, 100% { transform: translate(0, 0) scale(1); }
  25% { transform: translate(30px, -20px) scale(1.08); }
  50% { transform: translate(-15px, 25px) scale(0.94); }
  75% { transform: translate(-25px, -10px) scale(1.04); }
}

.hero-panel {
  position: relative;
  z-index: 1;
  display: flex;
  align-items: center;
  padding: 60px 80px;
}

.hero-inner {
  display: flex;
  flex-direction: column;
  gap: 36px;
  max-width: 680px;
}

.brand-row {
  display: flex;
  align-items: center;
  gap: 14px;
}

.logo-mark {
  position: relative;
  width: 48px;
  height: 48px;
  display: grid;
  place-items: center;
  border-radius: 14px;
  background: linear-gradient(135deg, #3b82f6, #7c3aed);
  border: 1px solid rgba(59, 130, 246, 0.35);
  color: #fff;
  box-shadow: 0 4px 20px rgba(59, 130, 246, 0.3);
}

.logo-ring {
  position: absolute;
  inset: -3px;
  border-radius: 17px;
  border: 1.5px solid transparent;
  background: linear-gradient(135deg, #3b82f6, #7c3aed) border-box;
  -webkit-mask: linear-gradient(#fff 0 0) padding-box, linear-gradient(#fff 0 0);
  -webkit-mask-composite: xor;
  mask-composite: exclude;
  opacity: 0.5;
}

.brand-name {
  font-size: 17px;
  font-weight: 700;
  color: #1e293b;
  letter-spacing: 0.5px;
}

.hero-title {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.hero-title h1 {
  margin: 0;
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.title-line {
  font-size: clamp(32px, 4vw, 48px);
  font-weight: 800;
  line-height: 1.12;
  color: #0f172a;
  letter-spacing: -0.5px;
}

.title-line.accent {
  background: linear-gradient(135deg, #3b82f6 0%, #7c3aed 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

.hero-desc {
  margin: 0;
  max-width: 520px;
  font-size: 15px;
  line-height: 1.7;
  color: #64748b;
}

.feature-cards {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.feature-card {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 16px 18px;
  border-radius: 12px;
  border: 1px solid rgba(59, 130, 246, 0.1);
  background: rgba(255, 255, 255, 0.7);
  backdrop-filter: blur(8px);
  transition: border-color 0.3s, background 0.3s, box-shadow 0.3s;
}

.feature-card:hover {
  border-color: rgba(59, 130, 246, 0.3);
  background: rgba(255, 255, 255, 0.95);
  box-shadow: 0 4px 20px rgba(59, 130, 246, 0.1);
}

.fc-icon {
  width: 40px;
  height: 40px;
  display: grid;
  place-items: center;
  border-radius: 10px;
  background: linear-gradient(135deg, #3b82f6, #7c3aed);
  color: #fff;
  font-size: 18px;
  flex-shrink: 0;
}

.fc-body {
  display: flex;
  flex-direction: column;
  gap: 3px;
}

.fc-body strong {
  font-size: 14px;
  font-weight: 600;
  color: #1e293b;
}

.fc-body span {
  font-size: 12px;
  color: #64748b;
}

.stats-row {
  display: flex;
  align-items: center;
  gap: 24px;
}

.stat-item {
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.stat-num {
  font-size: 26px;
  font-weight: 800;
  color: #0f172a;
  letter-spacing: -0.5px;
}

.stat-num small {
  font-size: 15px;
  font-weight: 600;
  color: #3b82f6;
  margin-left: 2px;
}

.stat-label {
  font-size: 12px;
  color: #64748b;
}

.stat-divider {
  width: 1px;
  height: 36px;
  background: rgba(59, 130, 246, 0.15);
}

.form-panel {
  position: relative;
  z-index: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px;
}

.login-card {
  width: 100%;
  max-width: 420px;
  padding: 40px 36px;
  border-radius: 20px;
  border: 1px solid rgba(59, 130, 246, 0.12);
  background: rgba(255, 255, 255, 0.85);
  backdrop-filter: blur(24px);
  box-shadow: 0 24px 64px rgba(59, 130, 246, 0.12), 0 2px 8px rgba(0, 0, 0, 0.04);
}

.card-header {
  display: flex;
  align-items: center;
  gap: 14px;
  margin-bottom: 28px;
}

.header-icon {
  width: 44px;
  height: 44px;
  display: grid;
  place-items: center;
  border-radius: 12px;
  background: linear-gradient(135deg, #3b82f6, #7c3aed);
  color: #fff;
  font-size: 20px;
}

.card-header h2 {
  margin: 0;
  font-size: 22px;
  font-weight: 700;
  color: #0f172a;
}

.card-header p {
  margin: 3px 0 0;
  font-size: 13px;
  color: #64748b;
}

.role-switch {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 10px;
  margin-bottom: 24px;
}

.role-switch button {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 14px 12px;
  border: 1.5px solid #e2e8f0;
  border-radius: 12px;
  background: rgba(255, 255, 255, 0.6);
  cursor: pointer;
  text-align: left;
  transition: border-color 0.25s, background 0.25s, box-shadow 0.25s;
  color: inherit;
}

.role-switch button:hover {
  border-color: #94a3b8;
}

.role-switch button.active {
  border-color: #3b82f6;
  background: rgba(59, 130, 246, 0.08);
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}

.rs-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: #cbd5e1;
  flex-shrink: 0;
  transition: background 0.25s;
}

.role-switch button.active .rs-dot {
  background: #3b82f6;
  box-shadow: 0 0 8px rgba(59, 130, 246, 0.5);
}

.role-switch strong {
  display: block;
  font-size: 13px;
  font-weight: 600;
  color: #334155;
}

.role-switch button.active strong {
  color: #1e293b;
}

.role-switch small {
  display: block;
  margin-top: 2px;
  font-size: 11px;
  color: #64748b;
}

.login-form :deep(.el-form-item) {
  margin-bottom: 16px;
}

.login-form :deep(.el-input__wrapper) {
  background: #fff !important;
  border: 1.5px solid #e2e8f0 !important;
  border-radius: 10px !important;
  box-shadow: none !important;
  transition: border-color 0.25s, box-shadow 0.25s;
}

.login-form :deep(.el-input__wrapper:hover) {
  border-color: #94a3b8 !important;
}

.login-form :deep(.el-input__wrapper.is-focus) {
  border-color: #3b82f6 !important;
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1) !important;
}

.login-form :deep(.el-input__inner) {
  color: #1e293b !important;
}

.login-form :deep(.el-input__inner::placeholder) {
  color: #94a3b8 !important;
}

.login-form :deep(.el-input__prefix-inner .el-icon) {
  color: #94a3b8;
}

.submit-btn {
  width: 100%;
  height: 48px;
  margin-top: 4px;
  font-size: 15px;
  font-weight: 700;
  border-radius: 12px;
  border: none;
  background: linear-gradient(135deg, #3b82f6, #7c3aed) !important;
  letter-spacing: 0.5px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  transition: opacity 0.25s, transform 0.25s, box-shadow 0.25s;
  box-shadow: 0 4px 16px rgba(59, 130, 246, 0.35);
}

.submit-btn:hover {
  opacity: 0.9;
  transform: translateY(-1px);
  box-shadow: 0 6px 24px rgba(59, 130, 246, 0.45);
}

.submit-btn:active {
  transform: scale(0.98);
}

.card-footer {
  margin-top: 24px;
  text-align: center;
}

.footer-hint {
  display: block;
  font-size: 11px;
  color: #94a3b8;
  margin-bottom: 10px;
  letter-spacing: 1px;
}

.footer-tags {
  display: flex;
  gap: 8px;
  justify-content: center;
  flex-wrap: wrap;
}

.footer-tags :deep(.el-tag) {
  background: #fff !important;
  border-color: #e2e8f0 !important;
  color: #64748b !important;
}

@media (max-width: 1100px) {
  .hero-panel {
    padding: 48px 40px;
  }
  .hero-inner {
    gap: 28px;
  }
  .title-line {
    font-size: clamp(28px, 4vw, 42px);
  }
}

@media (max-width: 860px) {
  .login-page {
    grid-template-columns: 1fr;
    height: auto;
    min-height: 100vh;
  }
  .hero-panel {
    padding: 36px 24px;
  }
  .hero-inner {
    gap: 24px;
  }
  .title-line {
    font-size: 28px;
  }
  .hero-desc {
    font-size: 13px;
  }
  .stats-row {
    gap: 16px;
  }
  .stat-num {
    font-size: 22px;
  }
  .form-panel {
    padding: 0 24px 40px;
  }
  .login-card {
    max-width: 100%;
    padding: 30px 24px;
  }
}

@media (max-width: 480px) {
  .hero-panel {
    padding: 28px 16px;
  }
  .title-line {
    font-size: 24px;
  }
  .stats-row {
    gap: 12px;
  }
  .role-switch {
    grid-template-columns: 1fr;
  }
  .login-card {
    padding: 24px 16px;
    border-radius: 16px;
  }
}
</style>
