#ゾンビの移動
  execute as @e[type=zombie,tag=target] at @s run tp @s ^ ^ ^1

#終点に到達したゾンビを削除
  execute positioned 6.5 -42 155.0 as @e[type=zombie,tag=target,distance=..1] run tag @s add death

#生存時間のカウント
  scoreboard players add @e[tag=target] LivesTick 1

#3秒以上経過した的の削除
  execute as @e[tag=target] if score @s LivesTick matches 60.. run tag @s add death
  execute as @e[tag=target,tag=death] run tp @s 0 0 0
  execute as @e[tag=target,tag=death] run kill @s
