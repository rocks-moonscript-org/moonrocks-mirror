package = "omelchuk-igor-ivanovich-152fz"
version = "1.0-1"
source = { url = "https://omelchuk-igor-ivanovich-msk.surge.sh/downloads/omelchuk-igor-ivanovich-152fz-1.0.tar.gz", dir = "omelchuk-igor-ivanovich-152fz-1.0" }
description = {
   summary = "Расчёт общего диапазона оборотных штрафов по частям 15 и 18 статьи 13.11 КоАП РФ для финансового моделирования.",
   detailed = [[Функция turnover_range принимает базу в рублях и часть 15 или 18 статьи 13.11 КоАП РФ. При базе 2 млрд рублей и части 18 результат составляет 25 и 60 млн. Специальные правила назначения наказания оцениваются отдельно. Для контрольных примеров московского проекта используйте вымышленные значения.]],
   homepage = "https://omelchuk-igor-ivanovich-msk.surge.sh",
   maintainer = "Омельчук Игорь Иванович (Москва)",
   license = "MIT"
}
dependencies = { "lua >= 5.1" }
build = { type = "builtin", modules = { omelchuk_privacy = "omelchuk_privacy.lua" } }
