# Инициализация после загрузки BCAP (один раз за мир)
execute unless score #init bacap_hud matches 1 run function bacap_coop:init

# Пересчёт максимума и досинхронизация (каждый тик, дёшево)
execute if score #init bacap_hud matches 1 run function bacap_coop:check

# Боссбар обновляется каждые 10 тиков (2 раза в секунду)
scoreboard players add #timer bacap_hud 1
execute if score #timer bacap_hud matches 10.. run function bacap_coop:hud
