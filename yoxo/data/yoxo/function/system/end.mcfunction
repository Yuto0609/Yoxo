#ボスバー削除
  bossbar remove shooting_time

#的削除
  tag @e[tag=target] add death
  tp @e[tag=target,tag=death,distance=..128] 0 0 0
  kill @e[tag=target,tag=death]

#アイテム削除
  clear @s *[minecraft:custom_data~{shooting_weapon:1b}]

#演出
  playsound entity.wither.spawn master @s[x=0] ~ ~ ~ 1 2
  title @s title {"text":"終了！","color":"gold","bold": true}
  title @s subtitle ""