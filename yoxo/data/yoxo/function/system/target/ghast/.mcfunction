
#重複防止
  execute if entity @e[type=ghast,tag=type_ghast,distance=..1] run return 0

#クリーパーの配置
  summon ghast ~ ~ ~ {attributes:[{id:"scale",base:1}],Tags:["this","target","type_ghast"],NoAI:1b,NoGravity:1b,Silent:1b,Rotation:[180f,0f],Glowing:1b,Team:"target"}

#難易度に応じたスケールの設定
  execute if score @p[tag=ingame] Difficulty matches 1 run data modify entity @n[type=ghast,tag=this,distance=..1] attributes[{id:"scale"}].base set value 2
  execute if score @p[tag=ingame] Difficulty matches 2 run data modify entity @n[type=ghast,tag=this,distance=..1] attributes[{id:"scale"}].base set value 1
  execute if score @p[tag=ingame] Difficulty matches 3 run data modify entity @n[type=ghast,tag=this,distance=..1] attributes[{id:"scale"}].base set value 0.5
  execute if score @p[tag=ingame] Difficulty matches 4 run data modify entity @n[type=ghast,tag=this,distance=..1] attributes[{id:"scale"}].base set value 0.5
  tag @n[type=ghast,tag=this,distance=..16] remove this