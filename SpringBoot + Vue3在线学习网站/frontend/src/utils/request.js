import axios from 'axios'
import { ElMessage } from 'element-plus'

const service = axios.create({
    baseURL: 'http://localhost:9090/api',
    timeout: 10000
})

// 请求拦截器
service.interceptors.request.use(
    config => {
        const token = localStorage.getItem('satoken')
        if (token) {
            config.headers['satoken'] = token
        }
        return config
    },
    error => {
        ElMessage.error('请求发送失败')
        return Promise.reject(error)
    }
)

// 响应拦截器（核心！必须是这个格式）
service.interceptors.response.use(
    response => {
        const res = response.data
        if (res.code === 200 || res.code === '200') {
            return res // ✅ 直接返回完整响应，前端用 res.data 拿数据
        } else {
            ElMessage.error(res.msg || '请求失败')
            return Promise.reject(res)
        }
    },
    error => {
        ElMessage.error(error.message || '网络错误')
        return Promise.reject(error)
    }
)

export default service