#実行者 -> 爆弾

#スコア追加
  scoreboard players add @s Counter 1

#20を超えていたら終了
  execute if score @s Counter >= @s Counter_1 positioned ~-2 ~-2 ~-2 as @e[tag=target,dx=3,dy=3,dz=3] run tag @s add hit
  execute if score @s Counter >= @s Counter_1 run return run function yoxo:system/weapon/6/hit2
