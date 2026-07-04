export default async function handler(req, res) {
  const { action } = req.query
  
  res.setHeader('Access-Control-Allow-Origin', '*')
  res.setHeader('Access-Control-Allow-Methods', 'POST, GET, OPTIONS')
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type')
  
  if (req.method === 'OPTIONS') {
    return res.status(200).end()
  }
  
  const BACKEND_URL = 'https://www.listentotherain.xyz/api'
  
  try {
    let url = BACKEND_URL + '/user'
    if (action) {
      url += '/' + action
    }
    
    const response = await fetch(url, {
      method: req.method,
      headers: {
        'Content-Type': 'application/json',
      },
      body: req.body,
    })
    
    const data = await response.json()
    res.status(response.status).json(data)
  } catch (error) {
    res.status(500).json({ code: -1, message: 'Proxy error: ' + error.message })
  }
}