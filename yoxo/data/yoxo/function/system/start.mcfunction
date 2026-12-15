#メニューを閉じる
  function yoxo:system/menu/close

#メニュー看板の撤去
  setblock 23 -18 129 air

#開始タグの付与
  tag @s add ingame

#難易度によって時刻変化
  execute if score @s Difficulty matches 1 run time set day
  execute if score @s Difficulty matches 2 run time set noon
  execute if score @s Difficulty matches 3 run time set night
  execute if score @s Difficulty matches 4 run time set midnight
  execute if score @s Difficulty matches 5 run time set day

#スコアの初期化
  scoreboard players set @s Score 0
  scoreboard players set @s GameTick -160
