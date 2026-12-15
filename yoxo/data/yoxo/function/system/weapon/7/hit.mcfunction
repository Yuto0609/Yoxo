#ダメージ
  execute as @e[tag=target,tag=hit,tag=!already_hit,distance=..128] run damage @s 1 generic

#次の的を探す
  execute as @n[tag=target,tag=!hit,distance=..16] run tag @s add next_disc_target
  execute if entity @n[tag=next_disc_target,distance=..128] run tag @s add already_hit
  execute if entity @n[tag=next_disc_target,distance=..128] run rotate @s facing entity @n[tag=next_disc_target,distance=..128] eyes
  execute if entity @n[tag=next_disc_target,distance=..128] run scoreboard players add @s Counter_1 1
  tag @n[tag=next_disc_target,distance=..128] remove next_disc_target

#タグ外し
  tag @e[tag=target,tag=hit,distance=..128] remove hit