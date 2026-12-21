#ID振り分け
  function yoxo:system/id

#メニュー動作
  execute if entity @e[type=interaction,tag=menu_interaction] run function yoxo:system/menu/check

#ゲーム開始判定
  execute as @a[tag=ingame] at @s run function yoxo:system/gametick

#右クリ検知
  execute as @a if score @s UsingItem matches 1.. at @s run function yoxo:system/weapon/

#回復
  effect give @a saturation infinite 1 true
  effect give @a regeneration infinite 1 true

#スコアリセット等
  scoreboard players reset @a[scores={UseCarrotStick=1..}] UseCarrotStick
  scoreboard players reset @a[scores={UsingItem=1..}] UsingItem
  scoreboard players remove @a[scores={CoolTime=1..}] CoolTime 1

#タグ外し忘れ等の検知
  execute if entity @a[tag=Found] run tellraw @a [{"text":"[Yoxo]","color":"gold"},{"text":" Foundタグが残っているプレイヤーがいます。","color":"red"}]
  tag @a[tag=Found] remove Found

#アイテムドロップ対策
  execute as @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{shooting_weapon:1b}}}}] run data modify entity @s PickupDelay set value 0