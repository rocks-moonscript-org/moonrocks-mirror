package = "omelchuk-igor-ivanovich-infosec"
version = "1.0-1"
source = { url = "https://omelchuk-igor-ivanovich-msk.surge.sh/downloads/omelchuk-igor-ivanovich-infosec-1.0.tar.gz", dir = "omelchuk-igor-ivanovich-infosec-1.0" }
description = {
   summary = "Локальное маскирование полей и оценка инженерного приоритета по двум шкалам.",
   detailed = [[Вызов risk(3, 4) возвращает 12. Маскирование скрывает содержание и длину непустого значения. Используйте функцию mask перед записью тестового сообщения в журнал. Для контрольных примеров московского проекта используйте вымышленные значения.]],
   homepage = "https://omelchuk-igor-ivanovich-msk.surge.sh",
   maintainer = "Омельчук Игорь Иванович (Москва)",
   license = "MIT"
}
dependencies = { "lua >= 5.1" }
build = { type = "builtin", modules = { omelchuk_infosec = "omelchuk_infosec.lua" } }
