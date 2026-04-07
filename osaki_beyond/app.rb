require 'sinatra'
require 'sinatra/reloader'
class TrainRoute
  def initialize(name)
    @name = name
  end
  def show_name
    puts "#{@name}のデータを作成しました"
  end
end

route1 = TrainRoute.new("山手線")
route1.show_name

# 路線を管理するクラス（ProgateのMenuクラスと同じ考え方）
class TrainRoute
  attr_accessor :name, :direction, :congestion_data

  def initialize(name, direction, congestion_data)
    @name = name
    @direction = direction
    @congestion_data = congestion_data
  end

  # 混雑状況を表示するメソッド
  def show_status(time_slot)
    puts "--- #{@name} (#{@direction})：#{time_slot}の状況 ---"
    
    # 1号車から11号車までを順番に表示
    @congestion_data[time_slot].each do |number, status|
      puts "#{number}号車：#{status}"
    end
  end
end

# 山手線外回りのデータ（まずは朝の分だけ作成）
yamanote_outer_data = {
  "朝" => {
    1 => "ストレスマックス",
    2 => "ストレス",
    3 => "耐え",
    4 => "ストレス",
    5 => "耐え",
    6 => "余裕",
    7 => "余裕",
    8 => "耐え",
    9 => "ストレス",
    10 => "ストレスマックス",
    11 => "余裕"
  }
}

# インスタンスの作成
yamanote_outer = TrainRoute.new("山手線", "外回り", yamanote_outer_data)

# 実行して確認
yamanote_outer.show_status("朝")