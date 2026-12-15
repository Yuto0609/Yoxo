#実行者 -> 弾丸

#空気でなければ停止
  execute unless block ~ ~ ~ #yoxo:like_air run return run function yoxo:system/weapon/4/hit

#接触判定
  execute positioned ~-0.75 ~-0.75 ~-0.75 as @e[tag=target,dx=0,dy=0,dz=0] positioned ~0.5 ~0.5 ~0.5 as @e[tag=target,dx=0,dy=0,dz=0] run tag @s add hit
  execute if entity @e[tag=hit] run return run function yoxo:system/weapon/4/hit

#演出
  particle flame ~ ~ ~ 0 0 0 1000 1 force
  particle minecraft:dust{color:[0.9,0.6,0.0],scale:1} ~ ~ ~ 0 0 0 0 1 force
  particle electric_spark ~ ~ ~ 0 0 0 0 1 force

#tp
  tp @s ^ ^ ^0.5

#ループ
  scoreboard players add @s Counter_1 1
  execute if score @s Counter_1 matches ..16 at @s run return run function yoxo:system/weapon/4/loop
  execute if score @s Counter_1 matches 17.. run scoreboard players set @s Counter_1 0

#スコア追加
  scoreboard players add @s Counter 1

#16を超えていたら終了
  execute if score @s Counter matches 16.. run kill @s