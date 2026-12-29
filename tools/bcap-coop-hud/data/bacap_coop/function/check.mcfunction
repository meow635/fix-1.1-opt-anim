# У всех онлайн-игроков должен быть числовой счётчик BCAP (0, если ещё не начислен)
execute as @a unless score @s bac_advancements matches ..2147483647 run scoreboard players set @s bac_advancements 0

# Максимум выполненных достижений среди игроков в сети — для боссбара и поиска рассинхрона
scoreboard players set #completed bacap_hud 0
execute as @a if score @s bac_advancements matches 1.. run scoreboard players operation #completed bacap_hud > @s bac_advancements

# Досинхронизация нужна только в Cooperative Mode и когда есть игроки
execute unless score coop bac_settings matches 1 run return 0
execute unless entity @a run return 0

scoreboard players set #need_sync bacap_hud 0

# Новый игрок (ещё ни разу не синхронизировался)
execute if entity @a[tag=!bacap_coop_synced] run scoreboard players set #need_sync bacap_hud 1

# Вернувшийся игрок: BCAP ставит bac_quit >= 1 при выходе; ловим раньше его ten_second_timer
execute if entity @a[scores={bac_quit=1..}] run scoreboard players set #need_sync bacap_hud 1

# Рассинхрон после нового прогресса: общий максимум вырос, а кто-то отстал
# (проверка только при росте максимума, чтобы не запускать coop_update каждый тик)
execute if score #completed bacap_hud > #synced bacap_hud as @a unless score @s bac_advancements = #completed bacap_hud run scoreboard players set #need_sync bacap_hud 1

execute if score #need_sync bacap_hud matches 1 run function bacap_coop:sync
