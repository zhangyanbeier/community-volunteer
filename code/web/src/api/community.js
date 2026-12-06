import request from '@/utils/request'

export function pageCommunities(params) {
  return request.get('/communities', { params })
}

export function getCommunity(id) {
  return request.get(`/communities/${id}`)
}

export function createCommunity(data) {
  return request.post('/communities', data)
}

export function updateCommunity(id, data) {
  return request.put(`/communities/${id}`, data)
}

export function deleteCommunity(id) {
  return request.delete(`/communities/${id}`)
}
