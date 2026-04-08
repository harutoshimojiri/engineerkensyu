require 'webrick'
require 'json'

PORT = 4567
BASE_DIR = File.dirname(__FILE__)

# サーバーの設定
server = WEBrick::HTTPServer.new(
  Port: PORT, 
  DocumentRoot: BASE_DIR
)

# 1. トップページ (index.html) を表示する設定
server.mount_proc('/') do |req, res|
  if req.path == '/'
    res.status = 200
    res['Content-Type'] = 'text/html; charset=utf-8'
    res.body = File.read(File.join(BASE_DIR, 'index.html'))
  else
    # /style.css など、ファイル名でアクセスされた場合は404にしてWEBrickの標準機能に任せる
    res.status = 404
  end
end

# 2. 計算ロジック
server.mount_proc('/calculate') do |req, res|
  body = JSON.parse(req.body)
  hh, mm = body['train'].split(':').map(&:to_i)
  train_min = hh * 60 + mm
  
  walk_min = body['walk_min'].to_i
  task_min = body['tasks'].sum { |t| t['min'].to_i }
  
  start_min = train_min - walk_min - task_min
  sh = (start_min / 60) % 24
  sm = start_min % 60

  res['Content-Type'] = 'application/json'
  res.body = JSON.generate({
    ok: true,
    start_time: format('%02d:%02d', sh, sm),
    total_min: walk_min + task_min
  })
end

# ★ ここが重要！ style.css を読み込めるようにする魔法の1行
server.mount('/style.css', WEBrick::HTTPServlet::FileHandler, File.join(BASE_DIR, 'style.css'))

trap('INT') { server.shutdown }
server.start