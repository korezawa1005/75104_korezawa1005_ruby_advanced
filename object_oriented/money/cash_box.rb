# 100円硬貨の在庫を管理するクラス
require './object_oriented/money/coin'

class CashBox

  def initialize(quantity)
    @number_of_100yen = [Coin::ONE_HUNDRED] * quantity
  end

  def add(coin)
    @number_of_100yen.push(coin)
  end

  def size
    @number_of_100yen.length
  end

  def pop
    @number_of_100yen.pop
  end

  def not_have_change?
    size < 4
  end

  def take_out_change
    coins = []
    4.times do
      coins.push(pop)
    end
    coins
  end

  private # 以下のsizeメソッド・popメソッドは他所から呼び出す必要がないのでprivateメソッドに変更します。

  def size
    @number_of_100yen.length
  end

  def pop
    @number_of_100yen.pop
  end
end
