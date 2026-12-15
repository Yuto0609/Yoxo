#実行者 -> 弾丸

#空気でなければ停止
  execute unless block ~ ~ ~ #yoxo:like_air positioned ~-2 ~-2 ~-2 as @e[tag=target,dx=5,dy=5,dz=5] run tag @s add hit
  execute unless block ~ ~ ~ #yoxo:like_air run return run function yoxo:system/weapon/3/hit

#接触判定
  execute positioned ~-1 ~-1 ~-1 if entity @e[tag=target,dx=1,dy=1,dz=1] positioned ~-2 ~-2 ~-2 as @e[tag=target,dx=5,dy=5,dz=5] run tag @s add hit
  execute if entity @e[tag=hit] run return run function yoxo:system/weapon/3/hit

#演出
  particle cloud ~ ~0.5 ~ 0.1 0.1 0.1 0.1 3 force

#tp
  tp @s ^ ^ ^1

#スコア追加
  scoreboard players add @s Counter 1

#256を超えていたら終了
  execute if score @s Counter matches 128.. positioned ~-2 ~-2 ~-2 as @e[tag=target,dx=5,dy=5,dz=5] run tag @s add hit
  execute if score @s Counter matches 128.. run return run function yoxo:system/weapon/3/hit
