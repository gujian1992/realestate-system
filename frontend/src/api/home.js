import request from './request'

export const homeApi = {
  // 获取首页统计数据
  getStatistics() {
    return request.get('/home/statistics')
  },
  
  // 获取系统信息
  getSystemInfo() {
    return request.get('/home/info')
  }
}