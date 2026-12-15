
#ゾンビの配置
  summon zombie -17.5 -17.5 131.0 {attributes:[{id:"scale",base:1},{id:"fall_damage_multiplier",base:0.0d}],equipment:{head:{id:"stone_button"}},Tags:["this","target","type_creeper"],NoAI:1b,NoGravity:1b,Silent:1b,Rotation:[180f,0f],Glowing:1b,Team:"target"}


  execute as @n[type=zombie,tag=this] run rotate @s facing 6.5 -41.5 155.0

  tag @n[type=zombie,tag=this,distance=..128] remove this