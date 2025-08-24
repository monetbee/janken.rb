# janken/janken.rb

# ---- 定数 ----
JANKEN     = { 0 => "グー", 1 => "チョキ", 2 => "パー" }.freeze
DIRECTIONS = { 0 => "上",   1 => "右",   2 => "下",   3 => "左" }.freeze

# ---- 入力ヘルパー ----
def ask_int(prompt, valid_range)
  loop do
    puts prompt
    print "> "
    n = Integer(STDIN.gets&.chomp || "") rescue nil
    return n if n && valid_range.include?(n)
    puts "不正な値です。#{valid_range.min}~#{valid_range.max} の数字を入力してください。"
  end
end

def ask_janken
  ask_int("じゃんけん…（0:グー  1:チョキ  2:パー  3:終了）", 0..3)
end

def ask_direction(role_label)
  ask_int("あっち向いてホイ！（#{role_label}） 0:上 1:右 2:下 3:左", 0..3)
end

# ---- じゃんけん勝敗 ----
def janken_result(player, cpu)
  return :draw if player == cpu
  win = (player == 0 && cpu == 1) || (player == 1 && cpu == 2) || (player == 2 && cpu == 0)
  win ? :win : :lose
end

# ---- メインループ ----
loop do
  # じゃんけん
  player = ask_janken
  break if player == 3

  cpu = rand(0..2)
  puts "あなた：#{JANKEN[player]} / 相手：#{JANKEN[cpu]}"

  case janken_result(player, cpu)
  when :draw
    puts "あいこで…"
    next
  when :win
    puts "勝ち！ → 攻撃（指を差す方向を決める）"
    attack_dir = ask_direction("攻撃（あなた）")
    cpu_face   = rand(0..3)
    puts "あなた：#{DIRECTIONS[attack_dir]} / 相手（顔）：#{DIRECTIONS[cpu_face]}"
    if attack_dir == cpu_face
      puts "決着！あなたの勝ち！"
      break
    else
      puts "決まらず…もう一度じゃんけんへ"
      next
    end
  when :lose
    puts "負け… → 防御（顔の向きを決める）"
    defense_face = ask_direction("防御（あなた）")
    cpu_attack   = rand(0..3)
    puts "相手（指）：#{DIRECTIONS[cpu_attack]} / あなた：#{DIRECTIONS[defense_face]}"
    if cpu_attack == defense_face
      puts "決着！相手の勝ち…"
      break
    else
      puts "決まらず…もう一度じゃんけんへ"
      next
    end
  end
end

puts "ゲーム終了"
