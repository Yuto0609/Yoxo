#スコアボード定義
  scoreboard objectives add PlayerID dummy
  scoreboard objectives add MobID dummy
  scoreboard objectives add ID dummy
  scoreboard objectives add WeaponID dummy
  scoreboard objectives add Num dummy
  scoreboard objectives add UUID dummy
  scoreboard objectives add Difficulty dummy
  scoreboard objectives add MenuIndex dummy
  scoreboard objectives add UseCarrotStick minecraft.used:minecraft.carrot_on_a_stick
  scoreboard objectives add UseItem dummy
  scoreboard objectives add UsingItem dummy
  scoreboard objectives add Score dummy
  scoreboard objectives add GameTick dummy
  scoreboard objectives add SpwanerTick dummy
  scoreboard objectives add LivesTick dummy
  scoreboard objectives add CoolTime dummy
  scoreboard objectives add TargetCount dummy
  scoreboard objectives add Counter dummy
  scoreboard objectives add Counter_1 dummy

  scoreboard players set #0 Num 0
  scoreboard players set #1 Num 1
  scoreboard players set #2 Num 2
  scoreboard players set #10 Num 10
  scoreboard players set #20 Num 20
  scoreboard players set #60 Num 60
  scoreboard players set #100 Num 100

  #ゲーム時間
  scoreboard players set #EndTick GameTick 2400

#チーム定義
  team add target
  team modify target color red

#看板設置
  function yoxo:system/set_sign

#チャンクロード
  forceload add 0 0

#スポーン地点
  setworldspawn 23 -18 128

#データ設定
  function yoxo:system/description

#リロードメッセージ
  tellraw @a [{"text":"Reloaded!"}]