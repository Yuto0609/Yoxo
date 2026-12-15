#空気でなければ終了
  execute unless block ~ ~ ~ #yoxo:like_air run return 0

#接触判定
  execute positioned ~-0.75 ~-0.75 ~-0.75 as @e[tag=target,dx=0.5,dy=0.5,dz=0.5] run damage @s 1 generic

#演出
  particle end_rod ~ ~ ~ 0 0 0 0.1 2 force

#スコア追加
  scoreboard players add # Counter 1

#スコアが256になるまでループ
  execute if score # Counter matches ..256 positioned ^ ^ ^0.5 run function yoxo:system/weapon/2/loop
