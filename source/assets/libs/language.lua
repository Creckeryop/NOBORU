--Spanish translation created by SamuEDL
--Vietnamese translation created by nguyenmao2101
--Italian translation created by theHeroGAC and some strings by Rinnegatamante
--French translation created by Samilop "Cimmerian" Iter
--Turkish translation created by @kemalsanli
--PortugueseBR translation created by @rutantan
--SimplifiedChinese translation & Traditional Chinese created by @Qingyu510
--Romanian translation by tmihai20
--Polish translation by tofudd
--German translation by lukrynka
--Japanese translation by kuragehimekurara1
Language = {
	Russian = {
		APP = {
			LIBRARY = "БИБЛИОТЕКА",
			CATALOGS = "КАТАЛОГИ",
			SETTINGS = "НАСТРОЙКИ",
			DOWNLOAD = "ЗАГРУЗКИ",
			HISTORY = "ИСТОРИЯ",
			IMPORT = "ИМПОРТ",
			SEARCH = "Поиск"
		},
		MESSAGE = {
			LOST_CONNECTION = "Соединение потеряно\n\nОжидание подключения...\n\n(Сверните приложение, Зайдите в настройки соединения, нажмите Присоединиться)\n\nНажмите X для отмены всех загрузок и закрытия сообщения\n\nВсе загрузки продолжаться, если соединение восстановится",
			PRESS_TO_UPDATE = "Нажмите X для обновления\nНажмите O для отмены",
			NO_LIBRARY_MANGA = "Нет манги/комиксов.\nЧтобы добавить мангу/комикс, найдите в меню \"КАТАЛОГИ\".\nЗатем нажмите \"Добавить в библиотеку\".",
			NO_HISTORY_MANGA = "Нет манги/комиксов.\nКогда нибудь они здесь появятся",
			NO_CATALOG_MANGA = "Нет манги/комиксов.\nОшибка сервера, соединения либо парсера",
			NO_DOWNLOADING_MANGA = "Нет скачиваемых манги/комиксов",
			NO_CATALOGS = "Нет каталогов.\nНажмите Треугольник и дождитесь загрузки всех каталогов",
			THANK_YOU = "Спасибо за поддержку этого проекта!",
		},
		SETTINGS = {
			Language = "Язык",
			AdvancedChaptersDeletion = "Расширенное удаление глав",
			DonatorsList = "Поддержавшие проект",
			ClearChapters = "Очистить все сохраненные главы",
			ShowNSFW = "Показывать контент для взрослых",
			ClearLibrary = "Очистить библиотеку",
			ClearCache = "Очистить кэш для неотслеживаемых манг",
			ClearAllCache = "Очистить ВЕСЬ кэш",
			ReaderOrientation = "Ориентация читалки по умолчанию",
			ZoomReader = "Масштабирование страниц манги",
			DoubleTapReader = "Включить двойное нажатие для приближения",
			SwapXO = "Сменить раскладку",
			ShowAuthor = "Разработчик",
			ShowVersion = "Версия",
			CheckUpdate = "Проверить на обновления",
			LatestVersion = "Последняя версия : ",
			PleaseWait = "Пожалуйста, подождите",
			FailedToUpdate = "Не получилось обновить приложение",
			NoConnection = "Нет соединения",
			SkipFontLoading = "Пропускать загрузку шрифтов",
			CurrentVersionIs = "Текущая версия:",
			UnzipingVPK = "Извлечение установочного файла",
			ReaderDirection = "Направление чтения манги",
			HideInOffline = "Показывать только загруженные главы в офлайне",
			VersionIsUpToDate = "У вас уже стоит последняя версия",
			Space = "Памяти занято",
			EU = "Европейская",
			JP = "Японская",
			PressAgainToAccept = "Нажмите ещё раз, чтобы подтвердить",
			PressAgainToUpdate = "Нажмите ещё раз, чтобы обновиться до:",
			Reader = "Читалка",
			Controls = "Параметры клавиш",
			Data = "Данные",
			About = "О программе",
			Catalogs = "Каталоги",
			Library = "Библиотека",
			ChangeUI = "Тема",
			PreferredCatalogLanguage = "Предпочитаемый язык",
			LibrarySorting = "Сортировка библиотеки",
			ChapterSorting = "Сортировка глав",
			RefreshLibAtStart = "Обновлять библиотеку при запуске",
			Translators = "Спасибо переводчикам",
			ChangingPageButtons = "Кнопки для смены страницы",
			LeftStickDeadZone = "Мёртвая зона левого джойстика",
			LeftStickSensitivity = "Чувствительность левого джойстика",
			RightStickDeadZone = "Мёртвая зона правого джойстика",
			RightStickSensitivity = "Чувствительность правого джойстика",
			ResetAllSettings = "Сбросить все настройки",
			Other = "Другое",
			SilentDownloads = "Не показывать уведомления связанные с загрузкой",
			Network = "Интернет",
			UseProxy = "Использовать прокси",
			WebServer = "Веб-сервер",
			Servers = "Серверы",
			WebServerPort = "Порт веб-сервера",
			AutoStartWebServer = "Запускать веб-сервер при старте",
			ServerStatus = "Состояние серверов",
			ServersHelp = "How do I use this?",
			ServersHelpText = [[
HOW TO USE NOBORU FROM YOUR PC OR PHONE

With the web server you can see your Library, browse the catalogs
and download chapters to the Vita, and upload comics and PDFs.

1. Connect the Vita and your PC or phone to the same Wi-Fi network.
2. Turn on "Web server" on this screen.
3. Type this address in the browser:
   %s
4. Keep Noboru open and don't let the Vita go to sleep while you use it.
   Tip: turn off auto sleep in the Vita settings.
5. When you are done, turn the server off or close Noboru.

COMMON PROBLEMS
- The page doesn't load: check that both are on the same Wi-Fi, that
  Noboru is still open, that the Vita isn't asleep and that the address
  is typed right (with http:// and the number at the end).
- The address changed: the router gave the Vita a new IP. To keep it,
  reserve it in your router ("static DHCP" or "IP reservation").
- Auto start: when it is on, the server starts every time you open
  Noboru.

Up/Down: scroll     O: close
]],
			ServerConnections = "Соединения",
			ServerUploading = "Загрузка",
			ServerLastImport = "Последний импорт",
			PortInvalid = "Порт должен быть от 1024 до 65535",
			ServerOff = "Выкл",
			ProxyIP = "IP адрес прокси",
			ProxyPort = "Порт",
			UseProxyAuth = "Аунтентификация прокси",
			ProxyAuth = "логин:пароль",
			SkipCacheChapterChecking = "Пропускать проверки целостности кеша при запуске приложения",
			ConnectionTime = "Время подсоединения к серверу",
			InputValue = "Введите значение",
			OpenInBrowser = "Открыть в браузере",
			SaveDataPath = "Место сохранения данных",
			SetPageAsCover = "Установить в качестве обложки манги",
			ResetCover = "Сбросить обложку",
			SupportDev = "Поддержать разработчика",
			PressEdgesToChangePage = "Смена страниц по нажатию на грани страницы",
			DownloadImageToMemory = "Сохранить в память",
			AnimatedGif = "Анимировать Гифки (Экспериментально)",
			LoadSummary = "Загружать краткое описание манги",
		},
		SETTINGS_DESCRIPTION = {
			Servers = "Use Noboru from your PC or phone over Wi-Fi",
			ServersHelp = "Quick guide to using Noboru from your PC or phone",
			WebServer = "Open Noboru in your PC or phone browser",
			WebServerPort = "Change it only if the address doesn't work",
			AutoStartWebServer = "Turn the web server on automatically when Noboru opens",
			Library = "Настройки связанные с отслеживанием манги",
			Catalogs = "Язык, NSFW контент",
			Reader = "Направление чтения, ориентация, масштаб",
			Network = "Время отклика сервера, прокси",
			Data = "Сохранения, кэш, настройки",
			AdvancedChaptersDeletion = "Чтение, удаление",
			DonatorsList = "Список поддержавших проект",
			Other = "Загрузка шрифтов, сортировки глав, уведомления",
			Controls = "Настройки раскладки, кнопки смены страниц, настройка стиков",
			About = "Версия, обновление"
		},
		PAGINGCONTROLS = {
			["LR"] = "L и R триггеры",
			["DPAD"] = "Используя крестовину"
		},
		EXTRA = {
			["DownloadAll"] = "Скачать все главы",
			["RemoveAll"] = "Удалить все главы",
			["CancelAll"] = "Отменить загрузку глав",
			["ClearBookmarks"] = "Очистить закладки",
			["OpenMangaInBrowser"] = "Открыть мангу в браузере"
		},
		THEME = {
			Dark = "Тёмная",
			Light = "Светлая",
			Blue = "Синяя",
			Crimson = "Малиновый"
		},
		NSFW = {
			[true] = "Показывать",
			[false] = "Не показывать"
		},
		YORN = {
			[true] = "Да",
			[false] = "Нет"
		},
		PARSERS = {
			RUS = "Русский",
			ENG = "Английский",
			ESP = "Испанский",
			PRT = "Португальский",
			FRA = "Французский",
			JAP = "Японский",
			DIF = "Разные",
			TUR = "Турецкий",
			ITA = "Итальянский",
			VIE = "Вьетнамский",
			DEU = "Немецкий",
			BRA = "Бразильский",
			POL = "Польский",
			IDN = "Индонезийский",
			CHN = "Китайский",
			ROU = "Румынский",
			KOR = "Корейский",
			RAW = "Оригинал (Непереведенные комиксы)"
		},
		WARNINGS = {
			NO_CHAPTERS = "Главы не найдены"
		},
		READER = {
			PREPARING_PAGES = "Подготовка страниц",
			LOADING_PAGE = "Загрузка страницы",
			LOADING_SEGMENT = "Загрузка сегмента страницы",
			Horizontal = "Горизонтальная",
			Vertical = "Вертикальная",
			Smart = "Умное",
			Height = "По высоте",
			Width = "По ширине",
			LEFT = "Справа налево",
			RIGHT = "Слева направо",
			DOWN = "Сверху вниз",
			Default = "По умолчанию"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "Добавить в библиотеку",
			REMOVE_FROM_LIBRARY = "Удалить из библиотеки",
			PAGE = "Страница : ",
			CONTINUE = "Продолжить",
			START = "Начать чтение",
			DONE = "Прочитано!",
			SUMMARY = "Описание",
			SHRINK = "Скрыть",
			EXPAND = "Раскрыть"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Open this address on your PC or phone (same Wi-Fi):",
			ADDED_TO_LIBRARY = "Добавлено в библиотеку",
			REMOVED_FROM_LIBRARY = "Удалено из библиотеки",
			SEARCHING = 'Поиск "%s"',
			START_DOWNLOAD = "%s: %s\nзагрузка началась!",
			END_DOWNLOAD = "%s: %s\nзагрузка завершена!",
			CANCEL_DOWNLOAD = "%s: %s\nзагрузка прервана!",
			CHAPTER_REMOVE = 'Кэш-глава "%s" удалена!',
			NET_PROBLEM = "Возникли проблемы с интернетом!",
			CHAPTERS_CLEARED = "Сохраненые главы удалены!",
			LIBRARY_CLEARED = "Библиотека очищена!",
			CACHE_CLEARED = "Кэш очищен!",
			DEVELOPER_THING = "Поставь звезду на Github!",
			NEW_UPDATE_AVAILABLE = "Доступно новое обновление",
			NO_SPACE_LEFT = "Недостаточно места",
			REFRESH_COMPLETED = "Обновление выполнено!",
			CATALOG_OFFLINE = "Каталог недоступен, он может не работать",
			IMPORT_COMPLETED = "Импорт завершен!",
			SETTINGS_RESET = "Настройки были сброшены",
			BAD_IMAGE_FOUND = "Обнаружено недопустимое изображение!",
			COVER_SET_COMPLETED = "Обложка обновлена!"
		},
		MODES = {
			Popular = "Популярная",
			Latest = "Последняя",
			Search = "Поиск",
			Alphabet = "Алфавит",
			ByLetter = "По букве",
			ByTag = "По тегу"
		},
		PANEL = {
			BACK = "Назад",
			MODE = "Режим",
			READ = "Читать",
			--MODE_POPULAR = "Режим: Популярность",
			--MODE_LATEST = "Режим: Недавнее",
			--MODE_SEARCHING = 'Режим: Поиск "%s"',
			JUMPTOPAGE = "Страница",
			SEARCH = "Поиск",
			SELECT = "Выбрать",
			CHOOSE = "Сменить выделение",
			IMPORT = "Импортировать",
			CHANGE_SECTION = "Сменить меню",
			UPDATE = "Обновить",
			CANCEL = "Отменить",
			DELETE = "Удалить",
			FOLLOW = "Отслеживать",
			UNFOLLOW = "Не отслеживать"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "Внешняя Память",
			DRIVE = "Раздел",
			FOLDER = "Папка",
			GOBACK = "Вернуться",
			FILE = "Файл",
			UNSUPFILE = "Неподдерживаемый файл"
		}
	},
	English = {
		APP = {
			LIBRARY = "LIBRARY",
			CATALOGS = "CATALOGS",
			SETTINGS = "SETTINGS",
			DOWNLOAD = "DOWNLOADS",
			IMPORT = "IMPORT",
			HISTORY = "HISTORY",
			SEARCH = "Search"
		},
		MESSAGE = {
			LOST_CONNECTION = "Connection is lost\n\nWaiting for connection...\n\n(Minimize application, go Wi-Fi Settings and press Connect)\n\nPress X to cancel all downloads and close message\n\nAll downloads will continue if the network is restored",
			PRESS_TO_UPDATE = "Press X to update\nPress O to cancel",
			NO_LIBRARY_MANGA = "No manga/comics.\nTo add manga/comics, find it in \"CATALOGS\" menu and press \"Add to library\".",
			NO_HISTORY_MANGA = "No manga/comics.\nIt will appear here someday",
			NO_CATALOG_MANGA = "No manga/comics.\nServer, connection or parser error",
			NO_DOWNLOADING_MANGA = "No downloading manga/comics",
			NO_CATALOGS = "No catalogs.\nPress Triangle and wait until all catalogs will be loaded",
			THANK_YOU = "Thank you for supporting this project!",
		},
		SETTINGS = {
			Language = "Language",
			AdvancedChaptersDeletion = "Advanced chapters deletion",
			DonatorsList = "Donators List",
			ClearChapters = "Clear all saved chapters",
			ShowNSFW = "Show NSFW catalogs",
			ClearLibrary = "Clear library",
			ClearCache = "Clear cache of non followed manga",
			ClearAllCache = "Clear all cache",
			ReaderOrientation = "Default reader orientation",
			DoubleTapReader = "Enable double tap zoom",
			ZoomReader = "Reader scaling",
			SwapXO = "Swap X and O",
			ShowAuthor = "Developer",
			ShowVersion = "App version",
			CheckUpdate = "Check for updates",
			SkipFontLoading = "Skip font loading",
			LatestVersion = "Latest version : ",
			PleaseWait = "Please wait",
			FailedToUpdate = "Failed to update app",
			NoConnection = "No connection",
			HideInOffline = "Show only downloaded chapters in offline mode",
			UnzipingVPK = "Extracting vpk to install",
			CurrentVersionIs = "Current version is:",
			Space = "Memory used",
			ReaderDirection = "Manga reading direction",
			VersionIsUpToDate = "Your version is up to date",
			EU = "Europe",
			JP = "Japan",
			PressAgainToAccept = "Press again to accept",
			PressAgainToUpdate = "Press again to update on:",
			Reader = "Reader",
			Controls = "Controls Setup",
			Data = "Data settings",
			About = "About program",
			Catalogs = "Catalogs",
			Library = "Library",
			ChangeUI = "Theme",
			PreferredCatalogLanguage = "Preferred Language",
			LibrarySorting = "Library sorting",
			ChapterSorting = "Chapters sorting",
			RefreshLibAtStart = "Refresh library at startup",
			Translators = "Thanks to translators",
			ChangingPageButtons = "Buttons to change page",
			LeftStickDeadZone = "Left stick deadzone",
			LeftStickSensitivity = "Left stick sensitivity",
			RightStickDeadZone = "Right stick deadzone",
			RightStickSensitivity = "Right stick sensitivity",
			ResetAllSettings = "Reset all settings",
			Other = "Other",
			SilentDownloads = "Don't show downloads notifications",
			Network = "Network",
			UseProxy = "Use proxy",
			WebServer = "Web server",
			Servers = "Servers",
			WebServerPort = "Web server port",
			AutoStartWebServer = "Start web server at launch",
			ServerStatus = "Server status",
			ServersHelp = "How do I use this?",
			ServersHelpText = [[
HOW TO USE NOBORU FROM YOUR PC OR PHONE

With the web server you can see your Library, browse the catalogs
and download chapters to the Vita, and upload comics and PDFs.

1. Connect the Vita and your PC or phone to the same Wi-Fi network.
2. Turn on "Web server" on this screen.
3. Type this address in the browser:
   %s
4. Keep Noboru open and don't let the Vita go to sleep while you use it.
   Tip: turn off auto sleep in the Vita settings.
5. When you are done, turn the server off or close Noboru.

COMMON PROBLEMS
- The page doesn't load: check that both are on the same Wi-Fi, that
  Noboru is still open, that the Vita isn't asleep and that the address
  is typed right (with http:// and the number at the end).
- The address changed: the router gave the Vita a new IP. To keep it,
  reserve it in your router ("static DHCP" or "IP reservation").
- Auto start: when it is on, the server starts every time you open
  Noboru.

Up/Down: scroll     O: close
]],
			ServerConnections = "Connections",
			ServerUploading = "Uploading",
			ServerLastImport = "Last import",
			PortInvalid = "Port must be between 1024 and 65535",
			ServerOff = "Off",
			ProxyIP = "IP address",
			ProxyPort = "Port",
			UseProxyAuth = "Use proxy authentication",
			ProxyAuth = "login:password",
			SkipCacheChapterChecking = "Skip checking cache and saved chapters while loading",
			ConnectionTime = "Connection time for server",
			InputValue = "Input value",
			OpenInBrowser = "Open in browser",
			SaveDataPath = "Save data path",
			SetPageAsCover = "Set page as cover",
			ResetCover = "Reset cover",
			SupportDev = "Support the developer",
			PressEdgesToChangePage = "Change pages by pressing edges of page",
			DownloadImageToMemory = "Download image",
			AnimatedGif = "Animate gif (Experimental)",
			LoadSummary = "Show summary of a manga",
		},
		SETTINGS_DESCRIPTION = {
			Servers = "Use Noboru from your PC or phone over Wi-Fi",
			ServersHelp = "Quick guide to using Noboru from your PC or phone",
			WebServer = "Open Noboru in your PC or phone browser",
			WebServerPort = "Change it only if the address doesn't work",
			AutoStartWebServer = "Turn the web server on automatically when Noboru opens",
			Library = "Settings related to manga tracking",
			Catalogs = "Language, NSFW content",
			Reader = "Read direction, orientation, zoom",
			Network = "Connection timeout, proxy",
			Data = "Saves, cache, settings",
			AdvancedChaptersDeletion = "Read, remove",
			DonatorsList = "List of guys who supported project",
			Other = "Font loading, chapters sorting, notifications",
			Controls = "KeyType, change page buttons, sticks settings",
			About = "Version, update"
		},
		PAGINGCONTROLS = {
			["LR"] = "L and R triggers",
			["DPAD"] = "Using DPad"
		},
		EXTRA = {
			["DownloadAll"] = "Download all chapters",
			["RemoveAll"] = "Remove all chapters",
			["CancelAll"] = "Cancel downloading chapters",
			["ClearBookmarks"] = "Clear bookmarks",
			["OpenMangaInBrowser"] = "Open manga in browser"
		},
		THEME = {
			Dark = "Dark",
			Light = "Light",
			Blue = "Blue",
			Crimson = "Crimson"
		},
		NSFW = {
			[true] = "Show",
			[false] = "Don't show"
		},
		YORN = {
			[true] = "Yes",
			[false] = "No"
		},
		PARSERS = {
			RUS = "Russian",
			ENG = "English",
			ESP = "Spanish",
			PRT = "Portuguese",
			FRA = "French",
			JAP = "Japanese",
			DIF = "Different",
			TUR = "Turkish",
			ITA = "Italian",
			VIE = "Vietnamese",
			DEU = "German",
			BRA = "Brazil",
			POL = "Polish",
			IDN = "Indonesian",
			CHN = "Chinese",
			ROU = "Romanian",
			KOR = "Korean",
			RAW = "Raw (Untranslated manga)"
		},
		WARNINGS = {
			NO_CHAPTERS = "No chapters"
		},
		READER = {
			PREPARING_PAGES = "Preparing pages",
			LOADING_PAGE = "Loading page",
			LOADING_SEGMENT = "Loading segment",
			Horizontal = "Horizontal",
			Vertical = "Vertical",
			Smart = "Smart",
			Height = "Height",
			Width = "Width",
			LEFT = "Right to left",
			RIGHT = "Left to right",
			DOWN = "Up to down",
			Default = "Default"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "Add to library",
			REMOVE_FROM_LIBRARY = "Remove from library",
			PAGE = "Page : ",
			CONTINUE = "Continue",
			START = "Start reading",
			DONE = "Сompleted!",
			SUMMARY = "Summary",
			SHRINK = "Shrink",
			EXPAND = "Read more"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Open this address on your PC or phone (same Wi-Fi):",
			ADDED_TO_LIBRARY = "Added to library",
			REMOVED_FROM_LIBRARY = "Removed from library",
			SEARCHING = 'Searching "%s"',
			START_DOWNLOAD = "%s: %s\ndownloading started!",
			END_DOWNLOAD = "%s: %s\nsuccessfuly downloaded!",
			CANCEL_DOWNLOAD = "%s: %s\ndownload is canceled!",
			CHAPTER_REMOVE = "%s deleted!",
			NET_PROBLEM = "There is problems with connection!",
			CHAPTERS_CLEARED = "All saved chapters are cleared!",
			LIBRARY_CLEARED = "Library cleared!",
			CACHE_CLEARED = "Cache has been cleared!",
			DEVELOPER_THING = "Star app on Github!",
			NEW_UPDATE_AVAILABLE = "New update available",
			NO_SPACE_LEFT = "No space left",
			REFRESH_COMPLETED = "Refresh completed!",
			CATALOG_OFFLINE = "Catalog seems offline, it may not load",
			IMPORT_COMPLETED = "Import completed!",
			SETTINGS_RESET = "Settings have been reset",
			BAD_IMAGE_FOUND = "Bad Image found!",
			COVER_SET_COMPLETED = "Cover was updated!"
		},
		MODES = {
			Popular = "Popular",
			Latest = "Latest",
			Search = "Search",
			Alphabet = "Alphabet",
			ByLetter = "By Letter",
			ByTag = "By Tag"
		},
		PANEL = {
			BACK = "Back",
			MODE = "Mode",
			READ = "Read",
			--MODE_POPULAR = "Mode: Popular",
			--MODE_LATEST = "Mode: Latest",
			--MODE_SEARCHING = 'Mode: Searching "%s"',
			JUMPTOPAGE = "Jump to page",
			SEARCH = "Search",
			SELECT = "Select",
			CHOOSE = "Choose",
			IMPORT = "Import",
			CHANGE_SECTION = "Change section",
			UPDATE = "Refresh",
			CANCEL = "Cancel",
			DELETE = "Delete",
			FOLLOW = "Follow",
			UNFOLLOW = "Unfollow"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "External Memory",
			DRIVE = "Drive",
			FOLDER = "Folder",
			GOBACK = "Go back",
			FILE = "File",
			UNSUPFILE = "Unsupported file"
		}
	},
	Turkish = {
		APP = {
			LIBRARY = "KÜTÜPHANE",
			CATALOGS = "KATALOG",
			SETTINGS = "SEÇENEKLER",
			DOWNLOAD = "İNDİRİLENLER",
			IMPORT = "İÇE AKTAR",
			HISTORY = "GEÇMİŞ",
			SEARCH = "Ara"
		},
		MESSAGE = {
			LOST_CONNECTION = "Bağlantı kesildi\n\nBağlantı için bekleniyor...\n\n(Uygulamayı küçültün, Wi-Fİ seçeneklerine gidin ve ağa bağlanın)\n\nMesajı kapatmak ve bütün indirmeleri iptal etmek için X e basın\n\nAğa bağlanınca tüm indirmeler devam edecek.",
			PRESS_TO_UPDATE = "Güncellemek için X e basın\nVazgeçmek için O ya basın.",
			NO_LIBRARY_MANGA = "Hiç Çizgi Roman veya Manga Yok\nManga veya Çizgi Roman Eklemek İçin,\n\"KATALOGLAR\" Menüsünü Açıp \"Kütüphaneye Ekle\" Seçeneğini Seçin.", 
			NO_HISTORY_MANGA = "Hiç Çizgi Roman veya Manga Yok\nAma bir gün burada olacak.", 
			NO_CATALOG_MANGA = "Hiç Çizgi Roman veya Manga Yok\nSunucu Bağlantısı veya Okuma Hatası.", 
			NO_DOWNLOADING_MANGA = "İndirilen Hiç Çizgi Roman veya Manga Yok", 
			NO_CATALOGS = "Hiç Katalog Yok\nÜçgene basıp tüm kataloglar yüklenene kadar bekleyin.",
			THANK_YOU = "Bu projeyi desteklediğiniz için teşekkür ederim!",
		},
		SETTINGS = {
			Language = "Dil",
			AdvancedChaptersDeletion = "Gelişmiş Bölüm Silme", 
			DonatorsList = "Bağışçı Listesi",
			ClearChapters = "Kaydedilen Tüm Bölümleri Sil", 
			ShowNSFW = "Uygunsuz İçeriği Göster",
			ClearLibrary = "Kütüphaneyi Temizle",
			ClearCache = "Bellekteki Takip Edilmeyen Mangaları Sil",
			ClearAllCache = "Belleği Temizle",
			ReaderOrientation = "Varsayılan Okuyucu Yönü",
			DoubleTapReader = "Çift Tıkla Yakınlaştırmayı Etkinleştir",
			ZoomReader = "Okuyucu Ölçeklendirmesi",
			SwapXO = "Tuş Düzenini Değiştir(X/O)",
			ShowAuthor = "Geliştirici",
			ShowVersion = "Uygulama Sürümü",
			CheckUpdate = "Güncellemeleri Denetle",
			SkipFontLoading = "Font Yüklemesini Atla",
			LatestVersion = "En Son Sürüm : ",
			PleaseWait = "Lütfen Bekleyiniz",
			FailedToUpdate = "Uygulamayı Güncelleme Başarısız Oldu",
			NoConnection = "Bağlantı Yok",
			HideInOffline = "Çevrimdışında Sadece İndirilmiş Bölümleri Göster",
			UnzipingVPK = "Vpk Yüklemek İçin Çıkarılıyor",
			CurrentVersionIs = "Mevcut Sürüm:",
			Space = "Kullanılan Hafıza",
			ReaderDirection = "Manga Okuyucu Yönü",
			VersionIsUpToDate = "En Güncel Sürümü Kullanıyorsunuz",
			EU = "Avrupa",
			JP = "Japonya",
			PressAgainToAccept = "Kabul Etmek İçin Tekrar Basın",
			PressAgainToUpdate = "Güncellemek İçin Tekrar Basın:",
			Reader = "Okuyucu",
			Controls = "Kontrol Seçenekleri",
			Data = "Veri Seçenekleri",
			About = "Program Hakkında",
			Catalogs = "Kataloglar",
			Library = "Kütüphane",
			ChangeUI = "Tema",
			PreferredCatalogLanguage = "Tercih Edilen Dil",
			LibrarySorting = "Kütüphane Sıralama",
			ChapterSorting = "Bölüm Sıralama",
			RefreshLibAtStart = "Başlangıçta Kütüphaneyi Yenile",
			Translators = "Çevirmenlere Teşekkürler",
			ChangingPageButtons = "Sayfayı Çevirmeye Yarayan Tuşlar",
			LeftStickDeadZone = "Sol Çubuk Ölü Alanı",
			LeftStickSensitivity = "Sol Çubuk Hassasiyeti",
			RightStickDeadZone = "Sağ Çubuk Ölü Alanı",
			RightStickSensitivity = "Sağ Çubuk Hassasiyeti",
			ResetAllSettings = "Tüm Seçenekleri Sıfırla",
			Other = "Diğer",
			SilentDownloads = "İndirme Bildirimleri Gösterme",
			Network = "Ağ",
			UseProxy = "Proxy Kullan",
			WebServer = "Web sunucusu",
			Servers = "Servers",
			WebServerPort = "Web server port",
			AutoStartWebServer = "Start web server at launch",
			ServerStatus = "Server status",
			ServersHelp = "How do I use this?",
			ServersHelpText = [[
HOW TO USE NOBORU FROM YOUR PC OR PHONE

With the web server you can see your Library, browse the catalogs
and download chapters to the Vita, and upload comics and PDFs.

1. Connect the Vita and your PC or phone to the same Wi-Fi network.
2. Turn on "Web server" on this screen.
3. Type this address in the browser:
   %s
4. Keep Noboru open and don't let the Vita go to sleep while you use it.
   Tip: turn off auto sleep in the Vita settings.
5. When you are done, turn the server off or close Noboru.

COMMON PROBLEMS
- The page doesn't load: check that both are on the same Wi-Fi, that
  Noboru is still open, that the Vita isn't asleep and that the address
  is typed right (with http:// and the number at the end).
- The address changed: the router gave the Vita a new IP. To keep it,
  reserve it in your router ("static DHCP" or "IP reservation").
- Auto start: when it is on, the server starts every time you open
  Noboru.

Up/Down: scroll     O: close
]],
			ServerConnections = "Connections",
			ServerUploading = "Uploading",
			ServerLastImport = "Last import",
			PortInvalid = "Port must be between 1024 and 65535",
			ServerOff = "Off",
			ProxyIP = "IP Adresi",
			ProxyPort = "Port",
			UseProxyAuth = "Proxy Doğrulamayı Kullan",
			ProxyAuth = "GirişBilgisi:Şifre",
			SkipCacheChapterChecking = "Yükleme Ekranında Bellek ve Bölüm Kontrolünü Atla",
			ConnectionTime = "Server'a Bağlanmak İçin Gereken Zaman",
			InputValue = "Giriş Değeri",
			OpenInBrowser = "Tarayıcıda Aç",
			SaveDataPath = "Kaydetme Yolu",
			SetPageAsCover = "Bu sayfayı Kapak Olarak Ayarla", 
			ResetCover = "Kapağı Sıfırla", 
			SupportDev = "Geliştiriciye Destek Ol", 
			PressEdgesToChangePage = "Sayfaların Kenralarına Basarak Sayfaları Değiştirin", 
			DownloadImageToMemory = "Görseli İndir",
			AnimatedGif = "Gif'i Oynat (Deneysel)",
			LoadSummary = "Manga Özetini Göster", 
		},
		SETTINGS_DESCRIPTION = {
			Servers = "Use Noboru from your PC or phone over Wi-Fi",
			ServersHelp = "Quick guide to using Noboru from your PC or phone",
			WebServer = "Open Noboru in your PC or phone browser",
			WebServerPort = "Change it only if the address doesn't work",
			AutoStartWebServer = "Turn the web server on automatically when Noboru opens",
			Library = "Manga Takibi İle İlgili Ayarlar.", 
			Catalogs = "Dil, Uygunsuz İçerik", 
			Reader = "Okuyucu Yönü, Yön Değiştirme, Yakınlaştırma", 
			Network = "Bağlantı Zaman Aşımı, Proxy",
			Data = "Kayıtlar, Bellek, Seçenekler", 
			AdvancedChaptersDeletion = "Oku, Sil",
			DonatorsList = "Bu Projeyi Destekleyen İnsanların Bir Listesi",
			Other = "Font Yükleniyor, Bölüm Sıralaması, Bildirimler",
			Controls = "AnahtarTipi, Sayfa Butonlarını Değiştir, Çubuk Seçenekleri",
			About = "Sürüm, Güncelleme" 
		},
		PAGINGCONTROLS = {
			["LR"] = "L1 R1 Tuşları",
			["DPAD"] = "DPAD Tuşları"
		},
		EXTRA = {
			["DownloadAll"] = "Tüm Bölümleri İndir",
			["RemoveAll"] = "Tüm Bölümleri Sil",
			["CancelAll"] = "Bölümleri İndirmeyi İptal Et",
			["ClearBookmarks"] = "Yer İmlerini Temizle",
			["OpenMangaInBrowser"] = "Manga'yı Tarayıcıda Aç"
		},
		THEME = {
			Dark = "Karanlık",
			Light = "Aydınlık",
			Blue = "Mavi",
			Crimson = "Kızıl"
		},
		NSFW = {
			[true] = "Göster",
			[false] = "Gösterme"
		},
		YORN = {
			[true] = "Evet",
			[false] = "Hayır"
		},
		PARSERS = {
			RUS = "Rusça",
			ENG = "İnglizce",
			ESP = "İspanyolca",
			PRT = "Portekizce",
			FRA = "Fransızca",
			JAP = "Japonca",
			DIF = "Diğer",
			TUR = "Türkçe",
			ITA = "İtalyanca",
			VIE = "Vietnam Dili",
			DEU = "Almanca",
			BRA = "Brezilya Dili",
			POL = "Lehçe",
			IDN = "Endonezya",
			CHN = "Çin",
			ROU = "Romence",
			KOR = "Korece",
			RAW = "Raw (Çevrilmemiş çizgi romanlar)"
		},
		WARNINGS = {
			NO_CHAPTERS = "Hiç Bölüm Yok"
		},
		READER = {
			PREPARING_PAGES = "Sayfalar Hazırlanıyor",
			LOADING_PAGE = "Sayfalar Yükleniyor",
			LOADING_SEGMENT = "Segment Yükleniyor",
			Horizontal = "Yatay",
			Vertical = "Dikey",
			Smart = "Akıllı Ölçeklendirme",
			Height = "Yüksekliğe Göre",
			Width = "Genişliğe Göre",
			LEFT = "Sola Doğru",
			RIGHT = "Sağa Doğru",
			DOWN = "Aşağı Doğru",
			Default = "Varsayılan"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "Kütüphaneye Ekle",
			REMOVE_FROM_LIBRARY = "Kütüphaneden Sil",
			PAGE = "Sayfa : ",
			CONTINUE = "Devam Et",
			START = "Okumaya Başla",
			DONE = "Tamamlandı!",
			SUMMARY = "Konusu", 
			SHRINK = "Daha Az", 
			EXPAND = "Daha Fazla"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Open this address on your PC or phone (same Wi-Fi):",
			ADDED_TO_LIBRARY = "Kütüphaneye Eklendi",
			REMOVED_FROM_LIBRARY = "Kütüphaneden Silindi",
			SEARCHING = '"%s" Aranıyor',
			START_DOWNLOAD = "%s: %s\nİndirme Başladı!",
			END_DOWNLOAD = "%s: %s\nBaşarılı Bir Şekilde İndirildi!",
			CANCEL_DOWNLOAD = "%s: %s\nİndirme İptal Edildi!",
			CHAPTER_REMOVE = "%s Silindi!",
			NET_PROBLEM = "Bağlantıda Sorunlar Var!",
			CHAPTERS_CLEARED = "Tüm Kaydedilmiş Bölümler Temizlendi!",
			LIBRARY_CLEARED = "Kütüphane Temizlendi!",
			CACHE_CLEARED = "Bellek Temizlendi!",
			DEVELOPER_THING = "Github'da Uygulamayı Yıldızlayın!",
			NEW_UPDATE_AVAILABLE = "Yeni Güncelleme Mevcut",
			NO_SPACE_LEFT = "Hafıza Yetersiz",
			REFRESH_COMPLETED = "Yenileme Tamamlandı",
			CATALOG_OFFLINE = "Catalog seems offline, it may not load",
			IMPORT_COMPLETED = "İçe Aktarma Tamamlandı",
			SETTINGS_RESET = "Seçenekler Sıfırlandı",
			BAD_IMAGE_FOUND = "Kötü Görüntü bulundu!",
			COVER_SET_COMPLETED = "Kapak Güncellendi!"
		},
		MODES = {
			Popular = "Popüler",
			Latest = "En Yeni",
			Search = "Ara",
			Alphabet = "Alfabetik",
			ByLetter = "Harflerle",
			ByTag = "Tag'a Göre"
		},
		PANEL = {
			BACK = "Geri",
			MODE = "Mod",
			READ = "Oku", 
			--MODE_POPULAR = "Mod: Önce En Popüler",
			--MODE_LATEST = "Mod: Önce En Yeni",
			--MODE_SEARCHING = 'Mod:"%s" Aranıyor',
			JUMPTOPAGE = "Sayfaya Atla",
			SEARCH = "Ara",
			SELECT = "Seç",
			CHOOSE = "Seç",
			IMPORT = "İçe Aktar",
			CHANGE_SECTION = "Kategoriyi Değiştir",
			UPDATE = "Yenile",
			CANCEL = "Vazgeç",
			DELETE = "Sil",
			FOLLOW = "Takip Et",
			UNFOLLOW = "Takibi Bırak"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "Taşınabilir Bellek",
			DRIVE = "Cihaz Hafızası",
			FOLDER = "Klasör",
			GOBACK = "Geri Dön",
			FILE = "Dosya",
			UNSUPFILE = "Desteklenmeyen Dosya"
		}
	},
	Vietnamese = {
		APP = {
			LIBRARY = "Thư viện",
			CATALOGS = "Danh mục",
			SETTINGS = "Cài đặt",
			DOWNLOAD = "Tải xuống",
			IMPORT = "Thêm truyện",
			HISTORY = "Lịch sử",
			SEARCH = "Tìm kiếm"
		},
		MESSAGE = {
			LOST_CONNECTION = "Mất kết nối\n\nĐang đợi mạng...\n\n(Hãy chạy ẩn ứng dụng, đi đến cài đặt và tiến hành kết nối mạng)\n\nNhấn X để hủy tất cả tiến trình tải và tắt thông báo\n\nCác tiến trình tải sẽ tự động tiếp tục khi có kết nối mạng",
			PRESS_TO_UPDATE = "Nhấn X để cập nhật\nNhấn O để hủy bỏ",
			NO_LIBRARY_MANGA = "Không có truyện nào.\nĐể thêm truyện, tìm ở phần \"Danh Mục\" và chọn \"Thêm vào thư viện\".", 
			NO_HISTORY_MANGA = "Không có truyện nào.\nNó sẽ xuất hiện khi bạn bắt đầu sử dụng",
			NO_CATALOG_MANGA = "Không có truyện nào.\nCó lỗi kết nối hoặc trình xử lý",
			NO_DOWNLOADING_MANGA = "Không có truyện đang tải nào",
			NO_CATALOGS = "Không có danh mục nào.\nNhấn nút tam giác và đợi đến khi các danh mục được cập nhật",
			THANK_YOU = "Cảm ơn vì sự hỗ trợ của bạn!",
		},
		SETTINGS = {
			Language = "Ngôn ngữ",
			AdvancedChaptersDeletion = "Xóa chương nâng cao",
			DonatorsList = "Danh sách người ủng hộ",
			ClearChapters = "Clear all saved chapters",
			ShowNSFW = "Nội dung người lớn",
			ClearLibrary = "Xóa lịch sử",
			ClearCache = "Xóa dữ liệu tạm",
			ClearAllCache = "Xóa tất cả dữ liệu",
			ReaderOrientation = "Trình đọc mặc định",
			ZoomReader = "Thay đổi kích thước",
			DoubleTapReader = "Kích hoạt tính năng chạm hai lần để thu phóng",
			SwapXO = "Chuyển đổi phím chọn",
			ShowAuthor = "Tác giả",
			ShowVersion = "Phiên bản",
			CheckUpdate = "Kiểm tra cập nhật",
			SkipFontLoading = "Bỏ qua tải font chữ",
			LatestVersion = "Phiên bản mới nhất : ",
			PleaseWait = "Xin chờ",
			FailedToUpdate = "Không thể cập nhật",
			NoConnection = "Không có kết nối",
			HideInOffline = "Chỉ hiện thị tập đã tải (offline mode)",
			UnzipingVPK = "Giải nén tập tin vpk",
			CurrentVersionIs = "Phiên bản hiện tại:",
			Space = "Bộ nhớ đã dùng",
			ReaderDirection = "Thứ tự khung truyện",
			VersionIsUpToDate = "Đã là phiên bản mới nhất",
			EU = "Europe",
			JP = "Japan",
			PressAgainToAccept = "Bấm lại để xác nhận",
			PressAgainToUpdate = "Bấm lại để cập nhật:",
			Reader = "Trình đọc truyện",
			Controls = "Điều khiển",
			Data = "Bộ nhớ",
			About = "Giới thiệu",
			Catalogs = "Danh mục",
			Library = "Thư viện",
			ChangeUI = "Giao diện",
			PreferredCatalogLanguage = "Ngôn ngữ ưa thích",
			LibrarySorting = "Sắp xếp lại thư viện",
			ChapterSorting = "Sắp xếp lại chương truyện",
			RefreshLibAtStart = "Làm mới thư viện khi khởi động",
			Translators = "Cảm ơn đến các dịch giả",
			ChangingPageButtons = "Nút chuyển trang",
			LeftStickDeadZone = "Deadzone cần điều khiển trái",
			LeftStickSensitivity = "Độ nhạy cần điều khiển trái",
			RightStickDeadZone = "Deadzone cần điều khiển phải",
			RightStickSensitivity = "Độ nhạy cần điều khiển phải",
			ResetAllSettings = "Đặt lại tất cả cài đặt",
			Other = "Khác",
			SilentDownloads = "Không hiển thị thông báo tải xuống",
			Network = "Mạng",
			UseProxy = "Dùng proxy",
			WebServer = "Máy chủ web",
			Servers = "Servers",
			WebServerPort = "Web server port",
			AutoStartWebServer = "Start web server at launch",
			ServerStatus = "Server status",
			ServersHelp = "How do I use this?",
			ServersHelpText = [[
HOW TO USE NOBORU FROM YOUR PC OR PHONE

With the web server you can see your Library, browse the catalogs
and download chapters to the Vita, and upload comics and PDFs.

1. Connect the Vita and your PC or phone to the same Wi-Fi network.
2. Turn on "Web server" on this screen.
3. Type this address in the browser:
   %s
4. Keep Noboru open and don't let the Vita go to sleep while you use it.
   Tip: turn off auto sleep in the Vita settings.
5. When you are done, turn the server off or close Noboru.

COMMON PROBLEMS
- The page doesn't load: check that both are on the same Wi-Fi, that
  Noboru is still open, that the Vita isn't asleep and that the address
  is typed right (with http:// and the number at the end).
- The address changed: the router gave the Vita a new IP. To keep it,
  reserve it in your router ("static DHCP" or "IP reservation").
- Auto start: when it is on, the server starts every time you open
  Noboru.

Up/Down: scroll     O: close
]],
			ServerConnections = "Connections",
			ServerUploading = "Uploading",
			ServerLastImport = "Last import",
			PortInvalid = "Port must be between 1024 and 65535",
			ServerOff = "Off",
			ProxyIP = "Địa chỉ IP",
			ProxyPort = "Cổng",
			UseProxyAuth = "Xác thực proxy",
			ProxyAuth = "tài khoản:mật khẩu",
			SkipCacheChapterChecking = "Bỏ qua kiểm tra bộ nhớ tạm",
			ConnectionTime = "Thời gian kết nối máy chủ",
			InputValue = "Giá trị đầu vào",
			OpenInBrowser = "Mở trong trình duyệt",
			SaveDataPath = "Lưu đường dẫn",
			SetPageAsCover = "Chọn trang làm bìa",
			ResetCover = "Xóa ảnh bìa",
			SupportDev = "Hỗ trợ nhà phát triển",
			PressEdgesToChangePage = "Chuyển trang bằng chạm vào cạnh",
			DownloadImageToMemory = "Tải ảnh",
			AnimatedGif = "Hình động (Thử nghiệm)",
			LoadSummary = "Hiện tóm tắt truyện",
		},
		SETTINGS_DESCRIPTION = {
			Servers = "Use Noboru from your PC or phone over Wi-Fi",
			ServersHelp = "Quick guide to using Noboru from your PC or phone",
			WebServer = "Open Noboru in your PC or phone browser",
			WebServerPort = "Change it only if the address doesn't work",
			AutoStartWebServer = "Turn the web server on automatically when Noboru opens",
			Library = "Cài đặt về tủ truyện",
			Catalogs = "Ngôn ngữ và nội dung người lớn",
			Reader = "Thiết lập về trình đọc truyện",
			Network = "Thiết lập về mạng và bảo mật",
			Data = "Thiết lập về dữ liệu",
			AdvancedChaptersDeletion = "Thiết lập đọc và xóa chương truyện",
			DonatorsList = "Danh sách người hỗ trợ",
			Other = "Các cài đặt về thông báo và font hiển thị",
			Controls = "Thiết lập về điều khiển",
			About = "Thông tin phiên bản và cập nhật"
		},
		PAGINGCONTROLS = {
			["LR"] = "Sử dụng L và R",
			["DPAD"] = "Sử dụng DPad"
		},
		EXTRA = {
			["DownloadAll"] = "Tải xuống tất cả chương",
			["RemoveAll"] = "Xóa tất cả chương",
			["CancelAll"] = "Hủy bỏ việc tải xuống",
			["ClearBookmarks"] = "Xóa dấu trang",
			["OpenMangaInBrowser"] = "Mở truyện trong trình duyệt"
		},
		THEME = {
			Dark = "Tối",
			Light = "Sáng",
			Blue = "Xanh da trời",
			Crimson = "Đỏ thẫm"
		},
		NSFW = {
			[true] = "Hiện",
			[false] = "Ẩn"
		},
		YORN = {
			[true] = "Có",
			[false] = "Không"
		},
		PARSERS = {
			RUS = "Nga",
			ENG = "Anh",
			ESP = "Tây Ban Nha",
			PRT = "Bồ Đào Nha",
			FRA = "Pháp",
			JAP = "Nhật",
			DIF = "Khác",
			TUR = "Thổ Nhĩ Kỳ",
			ITA = "Italia",
			VIE = "Việt Nam",
			DEU = "Tiếng Đức",
			BRA = "Brazil",
			POL = "Ba Lan",
			IDN = "Tiếng Indonesia",
			CHN = "Trung Quốc",
			ROU = "Tiếng Rumani",
			KOR = "Tiếng Hàn",
			RAW = "Raw (Truyện tranh chưa được dịch)"
		},
		WARNINGS = {
			NO_CHAPTERS = "Không có tập nào!"
		},
		READER = {
			PREPARING_PAGES = "Đang tải",
			LOADING_PAGE = "Đang tải",
			LOADING_SEGMENT = "Đang tải",
			Horizontal = "Dọc",
			Vertical = "Ngang",
			Smart = "Tự động",
			Height = "Chiều cao",
			Width = "Chiều rộng",
			LEFT = "Phải sang trái",
			RIGHT = "Trái sang phải",
			DOWN = "Trên xuống dưới",
			Default = "Mặc định"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "Thêm vào thư viện",
			REMOVE_FROM_LIBRARY = "Xóa khỏi thư viện",
			PAGE = "Trang : ",
			CONTINUE = "Đọc tiếp",
			START = "Đọc truyện",
			DONE = "Hoàn thành!",
			SUMMARY = "Tổng quan",
			SHRINK = "Thu lại",
			EXPAND = "Đọc thêm"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Open this address on your PC or phone (same Wi-Fi):",
			ADDED_TO_LIBRARY = "Đã thêm vào thư viện",
			REMOVED_FROM_LIBRARY = "Đã xóa khỏi thư viện",
			SEARCHING = 'Đang tìm "%s"',
			START_DOWNLOAD = "Bắt đầu tải xuống!\n%s: %s",
			END_DOWNLOAD = "Hoàn thành tải xuống!\n%s: %s",
			CANCEL_DOWNLOAD = "Đã hủy tải xuống!\n%s: %s",
			CHAPTER_REMOVE = "Đã xóa!\n%s",
			NET_PROBLEM = "Lỗi kết nối!",
			CHAPTERS_CLEARED = "Đã xóa tất cả tập đã lưu!",
			LIBRARY_CLEARED = "Đã xóa lịch sử!",
			CACHE_CLEARED = "Đã xóa bộ nhớ tạm!",
			DEVELOPER_THING = "Star app on Github!",
			NEW_UPDATE_AVAILABLE = "Có bản cập nhật mới!",
			NO_SPACE_LEFT = "Không đủ dung lượng lưu trữ!",
			REFRESH_COMPLETED = "Làm mới hoàn tất!",
			CATALOG_OFFLINE = "Catalog seems offline, it may not load",
			IMPORT_COMPLETED = "Nhập khẩu hoàn tất!",
			SETTINGS_RESET = "Đã đặt lại các cài đặt!",
			BAD_IMAGE_FOUND = "Đã tìm thấy hình ảnh xấu!",
			COVER_SET_COMPLETED = "Đã cập nhật ảnh bìa!"
		},
		MODES = {
			Popular = "Phổ biến",
			Latest = "Mới nhất",
			Search = "Tìm kiếm",
			Alphabet = "Bảng chữ cái",
			ByLetter = "Bằng chữ",
			ByTag = "Bằng nhãn"
		},
		PANEL = {
			BACK = "Trở về",
			MODE = "Chế độ",
			READ = "Đọc",
			--MODE_POPULAR = "Chế độ: Phổ biến",
			--MODE_LATEST = "Chế độ: Mới nhất",
			--MODE_SEARCHING = 'Chế độ: Tìm kiếm "%s"',
			JUMPTOPAGE = "Đi đến trang",
			SEARCH = "Tìm",
			SELECT = "Chọn",
			CHOOSE = "Điều khiển",
			IMPORT = "Nhập",
			CHANGE_SECTION = "Thay đổi danh mục",
			UPDATE = "Cập nhật",
			CANCEL = "Hủy bỏ",
			DELETE = "Xóa bỏ",
			FOLLOW = "Theo dõi",
			UNFOLLOW = "Bỏ theo dõi"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "Bộ nhớ ngoài",
			DRIVE = "Ổ đĩa",
			FOLDER = "Thư mục",
			GOBACK = "Trở lại",
			FILE = "Tệp tin",
			UNSUPFILE = "Tệp không hỗ trợ"
		}
	},
	Spanish = {
		APP = {
			LIBRARY = "LIBRERIA",
			CATALOGS = "CATALOGO",
			SETTINGS = "AJUSTES",
			DOWNLOAD = "DESCARGAS",
			IMPORT = "IMPORTAR",
			HISTORY = "HISTORIAL",
			SEARCH = "Buscar"
		},
		MESSAGE = {
			LOST_CONNECTION = "Se ha perdido la conexión\n\nEsperando conexión...\n\n(Minimiza la app, vete a los ajustes wifi y conectate a tu red wifi)\n\nPresiona X para cancelar todas las descargas y cerrar el mensaje\n\nTodas las descargas continuaran, cuando la conexión sea restaurada.",
			PRESS_TO_UPDATE = "Presiona X para actualizar\nPresiona O para cancelar",
			NO_LIBRARY_MANGA = "No manga/comics.\nAñade el manga/comics, buscandolo en el menu \"CATALOGS\" y presionando \"Add to library\".",
			NO_HISTORY_MANGA = "No manga/comics.\nAparecera aqui algo, algun dia",
			NO_CATALOG_MANGA = "No manga/comics.\nError del servidor, conexion o parsers",
			NO_DOWNLOADING_MANGA = "No hay manga/comics descargando",
			NO_CATALOGS = "No catalogo.\nPresiona el Triangulo y espera a que cargue todo el catalogo",
			THANK_YOU = "Gracias por apoyar este proyecto",
		},
		SETTINGS = {
			Language = "Idioma:",
			AdvancedChaptersDeletion = "Eliminacion avanzada de capitulos",
			DonatorsList = "Lista de donadores",
			ClearChapters = "Eliminar todos los capítulos guardados",
			ShowNSFW = "Mostrar servidores NSFW:",
			ClearLibrary = "Limpiar librería",
			ClearCache = "Eliminar la cache de los mangas que no sigo",
			ClearAllCache = "Eliminar toda la cache",
			ReaderOrientation = "Orientación de lectura:",
			ZoomReader = "Escala de lectura:",
			DoubleTapReader = "Activar doble toque para hacer zoom:",
			SwapXO = "Cambiar KeyType:",
			ShowAuthor = "Autor",
			ShowVersion = "Versión de la APP",
			CheckUpdate = "Buscar actualizaciones",
			SkipFontLoading = "Saltar carga de fuentes:",
			LatestVersion = "Ultima versión : ",
			PleaseWait = "Espere, por favor",
			FailedToUpdate = "Fallo la actualización",
			NoConnection = "No hay conexión",
			UnzipingVPK = "Extrayendo vpk para instalar",
			HideInOffline = "Mostrar solo los capítulos descargados en modo offline:",
			Space = "Memoria usada",
			ReaderDirection = "Dirección de lectura:",
			VersionIsUpToDate = "La versión esta al día",
			CurrentVersionIs = "La versión actual es:",
			EU = "Europeo",
			JP = "Japonés",
			PressAgainToAccept = "Presiona renuevo para aceptar.",
			PressAgainToUpdate = "Presiona renuevo para actualizar a:",
			Reader = "Lector",
			Controls = "Controles",
			Data = "Datos",
			About = "Información del programa",
			Catalogs = "Catalogo",
			Library = "Libreria",
			ChangeUI = "Tema:",
			PreferredCatalogLanguage = "Idioma preferido:",
			LibrarySorting = "Organización de librería:",
			ChapterSorting = "Organización de capitulos:",
			RefreshLibAtStart = "Refrescar libreria al iniciar:",
			Translators = "Traductores",
			ChangingPageButtons = "Botones para cambiar de pagina:",
			LeftStickDeadZone = "Zona muerta del jostick izquierdo:",
			LeftStickSensitivity = "Sensibilidad del jostick izquierdo:",
			RightStickDeadZone = "Zona muerta del jostick derecho:",
			RightStickSensitivity = "Sensibilidad del jostick derecho:",
			ResetAllSettings = "Resetear todos los ajustes",
			Other = "Otros",
			SilentDownloads = "No mostrar notificaciones de descargas:",
			Network = "Red",
			UseProxy = "Usar Proxy:",
			WebServer = "Servidor web",
			Servers = "Servidores",
			WebServerPort = "Puerto del servidor web",
			AutoStartWebServer = "Iniciar servidor web al arrancar",
			ServerStatus = "Estado de los servidores",
			ServersHelp = "¿Cómo se usa?",
			ServersHelpText = [[
CÓMO USAR NOBORU DESDE TU PC O CELULAR

Con el servidor web puedes ver tu Biblioteca, explorar los catálogos
y descargar capítulos en la Vita, y subir cómics y PDF.

1. Conecta la Vita y el PC o celular a la misma red Wi-Fi.
2. Enciende "Servidor web" en esta misma pantalla.
3. En el navegador escribe esta dirección:
   %s
4. Deja Noboru abierta y la Vita sin entrar en reposo mientras la usas.
   Consejo: desactiva el reposo automático en los ajustes de la Vita.
5. Cuando termines, apaga el servidor o cierra Noboru.

PROBLEMAS FRECUENTES
- La página no carga: revisa que estén en la misma Wi-Fi, que Noboru
  siga abierta, que la Vita no esté en reposo y que la dirección
  esté bien escrita (con http:// y el número del final).
- La dirección cambió: el router le dio otra IP a la Vita. Para que no
  cambie, resérvala en el router (opción "DHCP estático" o "reserva de IP").
- Inicio automático: si lo activas, el servidor se enciende solo cada
  vez que abres Noboru.

Arriba/Abajo: desplazarse     O: cerrar
]],
			ServerConnections = "Conexiones",
			ServerUploading = "Subiendo",
			ServerLastImport = "Última importación",
			PortInvalid = "El puerto debe estar entre 1024 y 65535",
			ServerOff = "Apagado",
			ProxyIP = "Dirección IP:",
			ProxyPort = "Puerto:",
			UseProxyAuth = "Usar autenticación proxy:",
			ProxyAuth = "login:contraseña",
			SkipCacheChapterChecking = "Saltar chequeo de cache y capitulos en la pantalla de carga:",
			ConnectionTime = "Tiempo de conexion con el servidor:",
			InputValue = "Introduce un valor",
			OpenInBrowser = "Abrir en navegador",
			SaveDataPath = "Guarda ruta de datos",
			SetPageAsCover = "Establecer pagina como portada",
			ResetCover = "Resetear portada",
			SupportDev = "Apoya al desarrollador", 
			PressEdgesToChangePage = "Cambiar de pagina presionando el borde",
			DownloadImageToMemory = "Descargar imagen",
			AnimatedGif = "Animar gif (Experimental)",
			LoadSummary = "Mostrar resumen del manga",
		},
		SETTINGS_DESCRIPTION = {
			Servers = "Usa Noboru desde tu PC o celular por Wi-Fi",
			ServersHelp = "Guía rápida para usar Noboru desde tu PC o celular",
			WebServer = "Abre Noboru desde el navegador de tu PC o celular",
			WebServerPort = "Cámbialo solo si la dirección no funciona",
			AutoStartWebServer = "Encender el servidor web solo al abrir Noboru",
			Library = "Configuración relacionada con los mangas en seguimiento",
			Catalogs = "Lenguaje, Contenido NSFW", 
			Reader = "Dirección de lectura, orientacion, zoom",
			Network = "Tiempo de conexion, proxy",
			Data = "Guardado, cache, ajustes",
			AdvancedChaptersDeletion = "Leer, eliminar",
			DonatorsList = "Lista de personas que apoyan el proyecto",
			Other = "Cargado de fuentes, clasificacion de capitulos, notificaciones",
			Controls = "KeyType, Botones para cambiar paginas, sensibilidad del stick",
			About = "Version, actualizar"
		},
		PAGINGCONTROLS = {
			["LR"] = "Botones L y R",
			["DPAD"] = "Usar DPad"
		},
		EXTRA = {
			["DownloadAll"] = "Descargar todos los capítulos",
			["RemoveAll"] = "Eliminar todos los capítulos",
			["CancelAll"] = "Cancelar la descarga de los capítulos",
			["ClearBookmarks"] = "Eliminar marcadores",
			["OpenMangaInBrowser"] = "Abrir el manga en el navegador"
		},
		THEME = {
			Dark = "Oscuro",
			Light = "Claro",
			Blue = "Azul",
			Crimson = "Carmesí"
		},
		NSFW = {
			[true] = "Mostrar",
			[false] = "No mostrar"
		},
		YORN = {
			[true] = "Si",
			[false] = "No"
		},
		PARSERS = {
			RUS = "Ruso",
			ENG = "Ingles",
			ESP = "Español",
			PRT = "Portugués",
			FRA = "Francés",
			JAP = "Japonés",
			DIF = "Diferentes",
			TUR = "Turco",
			ITA = "Italiano",
			VIE = "Vietnamita",
			DEU = "Aleman",
			BRA = "Brasileño",
			POL = "Polaco",
			IDN = "Indonesia",
			CHN = "China",
			ROU = "Rumano",
			KOR = "Coreano",
			RAW = "Raw (Cómics sin traducir)"
		},
		WARNINGS = {
			NO_CHAPTERS = "No hay capítulos"
		},
		READER = {
			PREPARING_PAGES = "Preparando paginas",
			LOADING_PAGE = "Cargando paginas",
			LOADING_SEGMENT = "Cargando segmentos",
			Horizontal = "Horizontal",
			Vertical = "Vertical",
			Smart = "Inteligente",
			Height = "Alto",
			Width = "Ancho",
			LEFT = "Derecha a izquierda",
			RIGHT = "Izquierda a derecha",
			DOWN = "Arriba a abajo",
			Default = "Por defecto"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "Añadir a la libreria",
			REMOVE_FROM_LIBRARY = "Eliminar de la librería",
			PAGE = "Página : ",
			CONTINUE = "Continuar",
			START = "Comenzar lectura",
			DONE = "Сompletado!",
			SUMMARY = "Resumen",
			SHRINK = "Encoger",
			EXPAND = "Leer mas"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Abre esta dirección en tu PC o celular (misma Wi-Fi):",
			ADDED_TO_LIBRARY = "Añadir a la librería",
			REMOVED_FROM_LIBRARY = "Eliminar de la librería",
			SEARCHING = 'Buscando "%s"',
			START_DOWNLOAD = "%s: %s\nla descargando!",
			END_DOWNLOAD = "%s: %s\ndescargado con éxito!",
			CANCEL_DOWNLOAD = "%s: %s\nla descaga se ha cancelado!",
			CHAPTER_REMOVE = "%s eliminado!",
			NET_PROBLEM = "Hay problemas con la conexion!",
			CHAPTERS_CLEARED = "Todos los capítulos guardados, han sido eliminados!",
			LIBRARY_CLEARED = "La librería ha sido eliminada!",
			CACHE_CLEARED = "La cache ha sido eliminada!",
			DEVELOPER_THING = "Pon una estrella en la app de Github!",
			NEW_UPDATE_AVAILABLE = "Nueva actualización disponible",
			NO_SPACE_LEFT = "No hay espacio",
			REFRESH_COMPLETED = "Refresco completado!",
			CATALOG_OFFLINE = "El catálogo parece sin conexión, puede no cargar",
			IMPORT_COMPLETED = "Importación completado!",
			SETTINGS_RESET = "Los ajustes han sido resteados",
			BAD_IMAGE_FOUND = "Se encontró una imagen incorrecta!",
			COVER_SET_COMPLETED = "Portada actualizada!"
		},
		MODES = {
			Popular = "Populares",
			Latest = "Ultimos",
			Search = "Buscar",
			Alphabet = "Alfabeticamente",
			ByLetter = "Por letra",
			ByTag = "Por tag"
		},
		PANEL = {
			BACK = "Volver",
			MODE = "Modo",
			READ = "Leer",
			--MODE_POPULAR = "Modo: Populares",
			--MODE_LATEST = "Modo: Recientes",
			--MODE_SEARCHING = 'Modo: Buscando "%s"',
			JUMPTOPAGE = "Saltar a la pagina",
			SEARCH = "Buscar",
			SELECT = "Seleccionar",
			CHOOSE = "Escoger",
			IMPORT = "Import",
			CHANGE_SECTION = "Cambiar sección",
			UPDATE = "Actualizar",
			CANCEL = "Cancelar",
			DELETE = "Eliminar",
			FOLLOW = "Seguir",
			UNFOLLOW = "Dejar de seguir"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "Memoria Externa",
			DRIVE = "Drive",
			FOLDER = "Carpeta",
			GOBACK = "Volver",
			FILE = "Archivo",
			UNSUPFILE = "Archivo no soportado"
		}
	},
	Italian = {
		APP = {
			LIBRARY = "LIBRERIA",
			CATALOGS = "CATALOGHI",
			SETTINGS = "IMPOSTAZIONI",
			DOWNLOAD = "DOWNLOADS",
			IMPORT = "IMPORTA",
			HISTORY = "CRONOLOGIA",
			SEARCH = "Ricerca"
		},
		MESSAGE = {
			LOST_CONNECTION = "Connessione persa \n\nIn attesa di connessione ......\n\n(Riduci a icona l'applicazione, vai su Impostazioni Wi-Fi e premi Connetti)\n\nPremi X per annullare tutti i download e chiudere il messaggio \n\nTutti i download continueranno se la rete viene ripristinata",
			PRESS_TO_UPDATE = "Premi X per aggiornare\nPremi O per annullare",
			NO_LIBRARY_MANGA = "Nessun manga/fumetto.\nPer aggiungere manga/fumetti, trovalo in \"CATALOGHI\" menu e premi \"Aggiungi alla libreria\".",
			NO_HISTORY_MANGA = "Nessun manga/fumetto.\nApparirà qui prossimamente",
			NO_CATALOG_MANGA = "Nessun manga/fumetto.\nErrore del server, della connessione o del parser",
			NO_DOWNLOADING_MANGA = "Nessun download di manga / fumetti",
			NO_CATALOGS = "Nessun catalogo.\nPremi Triangolo e attendi il caricamento di tutti i cataloghi",
			THANK_YOU = "Thank you for supporting this project!", --Translate please
		},
		SETTINGS = {
			Language = "Linguaggio",
			AdvancedChaptersDeletion = "Cancellazione capitoli avanzati",
			DonatorsList = "Lista dei Donatori",
			ClearChapters = "Cancella tutti i capitoli salvati",
			ShowNSFW = "Mostra parser NSFW",
			ClearLibrary = "Cancella libreria",
			ClearCache = "Cancella tutta la cache creata per i manga non tracciati",
			ClearAllCache = "Cancella tutta la cache",
			ReaderOrientation = "Orientamento lettore predefinito",
			DoubleTapReader = "Abilita il doppio tocco per ingrandire la funzione",
			ZoomReader = "Ridimensionamento del lettore",
			SwapXO = "Cambia pulsanti X o O",
			ShowAuthor = "Sviluppatore",
			ShowVersion = "Versione APP",
			CheckUpdate = "Controlla gli aggiornamenti",
			SkipFontLoading = "Salta il caricamento del carattere",
			LatestVersion = "Ultima versione : ",
			PleaseWait = "Attendere prego",
			FailedToUpdate = "Impossibile aggiornare l'app",
			NoConnection = "Nessuna connessione",
			HideInOffline = "Mostra solo i capitoli scaricati offline",
			UnzipingVPK = "Estrazione del vpk per l' installazione",
			CurrentVersionIs = "La versione attuale è:",
			Space = "Memoria usata",
			ReaderDirection = "Direzione di lettura Manga",
			VersionIsUpToDate = "La tua versione è aggiornata",
			EU = "Europa",
			JP = "Giappone",
			PressAgainToAccept = "Premere di nuovo per accettare",
			PressAgainToUpdate = "Premere di nuovo per aggiornare su:",
			Reader = "Reader",
			Controls = "Impostazioni dei controlli",
			Data = "Impostazioni dei dati",
			About = "A proposito del programma...",
			Catalogs = "Cataloghi",
			Library = "Libreria",
			ChangeUI = "Tema",
			PreferredCatalogLanguage = "Lingua preferita",
			LibrarySorting = "Ordinamento della libreria",
			ChapterSorting = "Ordinamento dei capitoli",
			RefreshLibAtStart = "Aggiorna libreria all'avvio",
			Translators = "Grazie ai traduttori",
			ChangingPageButtons = "Pulsanti per cambiare pagina",
			LeftStickDeadZone = "Deadzone della levetta sinistra",
			LeftStickSensitivity = "Sensibilità levetta sinistra",
			RightStickDeadZone = "Deadzone della levetta destra",
			RightStickSensitivity = "Sensibilità levetta destra",
			ResetAllSettings = "Resetta tutte le impostazioni",
			Other = "Altro",
			SilentDownloads = "Non mostrare le notifiche di download",
			Network = "Rete",
			UseProxy = "Utilizza proxy",
			WebServer = "Server web",
			Servers = "Server",
			WebServerPort = "Porta del server web",
			AutoStartWebServer = "Avvia il server web all'avvio",
			ServerStatus = "Stato dei server",
			ServersHelp = "Come si usa?",
			ServersHelpText = [[
HOW TO USE NOBORU FROM YOUR PC OR PHONE

With the web server you can see your Library, browse the catalogs
and download chapters to the Vita, and upload comics and PDFs.

1. Connect the Vita and your PC or phone to the same Wi-Fi network.
2. Turn on "Web server" on this screen.
3. Type this address in the browser:
   %s
4. Keep Noboru open and don't let the Vita go to sleep while you use it.
   Tip: turn off auto sleep in the Vita settings.
5. When you are done, turn the server off or close Noboru.

COMMON PROBLEMS
- The page doesn't load: check that both are on the same Wi-Fi, that
  Noboru is still open, that the Vita isn't asleep and that the address
  is typed right (with http:// and the number at the end).
- The address changed: the router gave the Vita a new IP. To keep it,
  reserve it in your router ("static DHCP" or "IP reservation").
- Auto start: when it is on, the server starts every time you open
  Noboru.

Up/Down: scroll     O: close
]],
			ServerConnections = "Connessioni",
			ServerUploading = "Caricamento",
			ServerLastImport = "Ultima importazione",
			PortInvalid = "La porta deve essere tra 1024 e 65535",
			ServerOff = "Spento",
			ProxyIP = "Indirizzo IP",
			ProxyPort = "Porta",
			UseProxyAuth = "Utilizza autenticazione proxy",
			ProxyAuth = "login:password",
			SkipCacheChapterChecking = "Salta controllo della cache e del capitolo nella schermata di caricamento",
			ConnectionTime = "Tempo di connessione per server",
			InputValue = "Valore di Input",
			OpenInBrowser = "Apri nel browser",
			SaveDataPath = "Salva percorso dati",
			SetPageAsCover = "Imposta la pagina come cover",
			ResetCover = "Ripristina le cover",
			SupportDev = "Supporta lo sviluppatore",
			PressEdgesToChangePage = "Cambia le pagine premendo i bordi della pagina",
			DownloadImageToMemory = "Scarica immagine",
			AnimatedGif = "Gif Animate (Sperimentale)",
			LoadSummary = "Mostra il riepilogo di un manga",
		},
		SETTINGS_DESCRIPTION = {
			Servers = "Usa Noboru da PC o telefono tramite Wi-Fi",
			ServersHelp = "Guida rapida per usare Noboru da PC o telefono",
			WebServer = "Apri Noboru dal browser del PC o del telefono",
			WebServerPort = "Cambiala solo se l'indirizzo non funziona",
			AutoStartWebServer = "Avvia il server web all'apertura di Noboru",
			Library = "Impostazioni relative al tracciamento dei manga",
			Catalogs = "Linguaggio, contenuto NSFW",
			Reader = "Direzione di lettura, orientamento, zoom",
			Network = "Timeout connessione, proxy",
			Data = "Salvataggi, cache, impostazioni",
			AdvancedChaptersDeletion = "Leggi, rimuovi",
			DonatorsList = "Elenco degli utenti che hanno sostenuto il progetto",
			Other = "Caricamento dei caratteri, ordinamento dei capitoli, notifiche",
			Controls = "KeyType, pulsanti di modifica della pagina, impostazioni degli stick",
			About = "Versione, aggiornamento"
		},
		PAGINGCONTROLS = {
			["LR"] = "L e R triggers",
			["DPAD"] = "Utilizza DPad"
		},
		EXTRA = {
			["DownloadAll"] = "Scarica tutti i capitoli",
			["RemoveAll"] = "Rimuovi tutti i capitoli",
			["CancelAll"] = "Annulla il download dei capitoli",
			["ClearBookmarks"] = "Cancella segnalibri",
			["OpenMangaInBrowser"] = "Apri manga nel browser"
		},
		THEME = {
			Dark = "Scuro",
			Light = "Chiaro",
			Blue = "Blu",
			Crimson = "Rosso scuro"
		},
		NSFW = {
			[true] = "Mostra",
			[false] = "Non mostrare"
		},
		YORN = {
			[true] = "Si",
			[false] = "No"
		},
		PARSERS = {
			RUS = "Russo",
			ENG = "Inglese",
			ESP = "Spagnolo",
			PRT = "Portoghese",
			FRA = "Francese",
			JAP = "Giapponese",
			DIF = "Diverso",
			TUR = "Turco",
			ITA = "Italiano",
			VIE = "Vietnamese",
			DEU = "Tedesco",
			BRA = "Brasiliano",
			POL = "Polacco",
			IDN = "Indonesiano",
			CHN = "Cina",
			ROU = "Rumena",
			KOR = "Coreano",
			RAW = "Raw (Fumetti non tradotti)"
		},
		WARNINGS = {
			NO_CHAPTERS = "Nessun capitolo"
		},
		READER = {
			PREPARING_PAGES = "Preparazione delle pagine",
			LOADING_PAGE = "Caricamento pagina",
			LOADING_SEGMENT = "Caricamento segmento",
			Horizontal = "Orizzontale",
			Vertical = "Verticale",
			Smart = "Smart",
			Height = "Altezza",
			Width = "Larghezza",
			LEFT = "Da destra a sinistra",
			RIGHT = "Da sinistra a destra",
			DOWN = "Dall'alto verso il basso",
			Default = "Default"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "Aggiungi alla libreria",
			REMOVE_FROM_LIBRARY = "Rimuovi dalla libreria",
			PAGE = "Pagina : ",
			CONTINUE = "Continua",
			START = "Inizia a leggere",
			DONE = "Сompletato!",
			SUMMARY = "Sommario",
			SHRINK = "Riduci",
			EXPAND = "Continua a leggere"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Apri questo indirizzo sul PC o sul telefono (stesso Wi-Fi):",
			ADDED_TO_LIBRARY = "Aggiunto alla libreria",
			REMOVED_FROM_LIBRARY = "Rimosso dalla libreria",
			SEARCHING = 'Ricerca in corso "%s"',
			START_DOWNLOAD = "%s: %s\ndownload avviato!",
			END_DOWNLOAD = "%s: %s\nscaricato con successo!",
			CANCEL_DOWNLOAD = "%s: %s\ndownload è stato cancellato!",
			CHAPTER_REMOVE = "%s cancellato!",
			NET_PROBLEM = "Ci sono problemi con la connessione!",
			CHAPTERS_CLEARED = "Tutti i capitoli salvati vengono cancellati!",
			LIBRARY_CLEARED = "Libreria cancellata!",
			CACHE_CLEARED = "La cache è stata cancellata!",
			DEVELOPER_THING = "dare una stella por lei app su Github!",
			NEW_UPDATE_AVAILABLE = "Nuovo aggiornamento disponibile",
			NO_SPACE_LEFT = "Non è rimasto spazio",
			REFRESH_COMPLETED = "Aggiornamento completato!",
			CATALOG_OFFLINE = "Il catalogo sembra offline, potrebbe non caricarsi",
			IMPORT_COMPLETED = "Importazione completato!",
			SETTINGS_RESET = "Le impostazioni sono state ripristinate",
			BAD_IMAGE_FOUND = "È stata trovata una cattiva immagine!",
			COVER_SET_COMPLETED = "La cover è stata aggiornata!"
		},
		MODES = {
			Popular = "Popolare",
			Latest = "Più Recente",
			Search = "Cerca",
			Alphabet = "Alfabetico",
			ByLetter = "Per Lettera",
			ByTag = "Per Tag"
		},
		PANEL = {
			BACK = "Indietro",
			MODE = "Modalità",
			READ = "Leggi",
			--MODE_POPULAR = "Modalità: Popolare",
			--MODE_LATEST = "Modalità: più recente",
			--MODE_SEARCHING = 'Modalità: ricerca "%s"',
			JUMPTOPAGE = "Salta alla pagina",
			SEARCH = "Ricerca",
			SELECT = "Seleziona",
			CHOOSE = "Scegli",
			IMPORT = "Importa",
			CHANGE_SECTION = "Cambia sezione",
			UPDATE = "Aggiorna",
			CANCEL = "Cancella",
			DELETE = "Elimina",
			FOLLOW = "Segui",
			UNFOLLOW = "Smetti di seguire"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "Memoria esterna",
			DRIVE = "Drive",
			FOLDER = "Cartella",
			GOBACK = "Torna Indietro",
			FILE = "File",
			UNSUPFILE = "File non supportato"
		}
	},
	French = {
		APP = {
			LIBRARY = "LIBRAIRIE",
			CATALOGS = "CATALOGUE",
			SETTINGS = "PARAMETRES",
			DOWNLOAD = "TELECHARGEMENT",
			IMPORT = "IMPORTER",
			HISTORY = "HISTORIQUE",
			SEARCH = "Recherche"
		},
		MESSAGE = {
			LOST_CONNECTION = "Connexion perdu\n\nEn attente de la reconnexion......\n\n(Réduire l'application, aller au paramètres Wi-Fi et appuyez sur connexion)\n\nAppuyez sur X pour annuler tous les téléchargments et fermer le message\n\nTous les téléchargements reprondront une fois la connexion établie",
			PRESS_TO_UPDATE = "Appuyez sur X pour mettre à jour\nAppuyez sur O pour annuler",
			NO_LIBRARY_MANGA = "Pas de manga/comics.\nPour ajouter des mangas/comics,\nvous pouvez aller dans le menu\"CATALOGUE\" et appuyer \"Ajouter à la librairie\".",
			NO_HISTORY_MANGA = "Pas de manga/comics.\nCela viendra un jour",
			NO_CATALOG_MANGA = "Pas de manga/comics.\nErreur de connexion, server ou d'analyseur",
			NO_DOWNLOADING_MANGA = "Pas de téléchargement de manga/comics",
			NO_CATALOGS = "Pas de catalogue.\nAppuyez sur Triangle et attendez jusqu'à ce que les catalogues soient chargé.",
			THANK_YOU = "Merci de votre support envers le projet",
		},
		SETTINGS = {
			Language = "Language",
			AdvancedChaptersDeletion = "Suppression des chapitres sauvegardé avancé",
			DonatorsList = "Liste des donateurs", 
			ClearChapters = "Supprimer les chapitres sauvegardé",
			ShowNSFW = "Montrer le NSFW",
			ClearLibrary = "Vider la librairie",
			ClearCache = "Vider le cache des mangas non suivie",
			ClearAllCache = "Vider tout le cache",
			ReaderOrientation = "Orientation du lecteur",
			DoubleTapReader = "Activer le double tap pour zoomer",
			ZoomReader = "Zoom du lecteur",
			SwapXO = "Changer entre X ou O",
			ShowAuthor = "Développeur",
			ShowVersion = "Version de l'app",
			CheckUpdate = "Chercher une mise à jour",
			SkipFontLoading = "Passer le chargement des polices",
			LatestVersion = "Dernière version : ",
			PleaseWait = "Veuillez patienter",
			FailedToUpdate = "Impossible de mettre à jour",
			NoConnection = "Pas de connection",
			HideInOffline = "Montrer uniquement les chapitres hors ligne",
			UnzipingVPK = "Extraction du vpk pour l'installation",
			CurrentVersionIs = "Version actuelle:",
			Space = "Mémoire utilisé",
			ReaderDirection = "Sens de lecture",
			VersionIsUpToDate = "La version est la plus récente",
			EU = "Europe",
			JP = "Japonais",
			PressAgainToAccept = "Appuyez encore pour accepter",
			PressAgainToUpdate = "Appuyez encore pour mettre à jour:",
			Reader = "Lecteur",
			Controls = "Paramètre des controles",
			Data = "Paramètre de la date",
			About = "A propos du programme...",
			Catalogs = "Catalogue",
			Library = "Librairie",
			ChangeUI = "Thème",
			PreferredCatalogLanguage = "Langue préféré",
			LibrarySorting = "Ordonner la librairie",
			ChapterSorting = "Ordonner les chapitres",
			RefreshLibAtStart = "Rafraichir la librairie au démarrage",
			Translators = "Merci aux traducteurs",
			ChangingPageButtons = "Bouton pour changer de page",
			LeftStickDeadZone = "Deadzone du joystick gauche",
			LeftStickSensitivity = "Sensibilité du joystick gauche",
			RightStickDeadZone = "Deadzone du joystick droit",
			RightStickSensitivity = "Sensibilité du joystick droit",
			ResetAllSettings = "Restaurer tous les paramètres",
			Other = "Autres",
			SilentDownloads = "Pas de notifications de Téléchargement",
			Network = "Réseau",
			UseProxy = "Utiliser un proxy",
			WebServer = "Serveur web",
			Servers = "Serveurs",
			WebServerPort = "Port du serveur web",
			AutoStartWebServer = "Démarrer le serveur web au lancement",
			ServerStatus = "État des serveurs",
			ServersHelp = "Comment l'utiliser ?",
			ServersHelpText = [[
HOW TO USE NOBORU FROM YOUR PC OR PHONE

With the web server you can see your Library, browse the catalogs
and download chapters to the Vita, and upload comics and PDFs.

1. Connect the Vita and your PC or phone to the same Wi-Fi network.
2. Turn on "Web server" on this screen.
3. Type this address in the browser:
   %s
4. Keep Noboru open and don't let the Vita go to sleep while you use it.
   Tip: turn off auto sleep in the Vita settings.
5. When you are done, turn the server off or close Noboru.

COMMON PROBLEMS
- The page doesn't load: check that both are on the same Wi-Fi, that
  Noboru is still open, that the Vita isn't asleep and that the address
  is typed right (with http:// and the number at the end).
- The address changed: the router gave the Vita a new IP. To keep it,
  reserve it in your router ("static DHCP" or "IP reservation").
- Auto start: when it is on, the server starts every time you open
  Noboru.

Up/Down: scroll     O: close
]],
			ServerConnections = "Connexions",
			ServerUploading = "Envoi",
			ServerLastImport = "Dernière importation",
			PortInvalid = "Le port doit être entre 1024 et 65535",
			ServerOff = "Arrêté",
			ProxyIP = "Adresse IP",
			ProxyPort = "Port",
			UseProxyAuth = "Utiliser l'authentification Proxy",
			ProxyAuth = "identifiant:mot de passe",
			SkipCacheChapterChecking = "Passer la vérification du cache et du chapitre pendant l'écran de chargement",
			ConnectionTime = "Temps de connexion au serveur",
			InputValue = "Insérer une valeur",
			OpenInBrowser = "Ouvrir dans le navigateur",
			SaveDataPath = "Emplacement de la sauvegarde",
			SetPageAsCover = "Choisir cette page comme couverture",
			ResetCover = "Restaurer la couverture",
			SupportDev = "Supporter le développeur",
			PressEdgesToChangePage = "Changer de page en appuyant sur le bord des pages",
			DownloadImageToMemory = "Télécharger l'image", 
			AnimatedGif = "Animer les gif (Experimental)", 
			LoadSummary = "Afficher un résumé du manga", 
		},
		SETTINGS_DESCRIPTION = {
			Servers = "Utilisez Noboru depuis un PC ou un téléphone en Wi-Fi",
			ServersHelp = "Guide rapide pour utiliser Noboru depuis un PC ou un téléphone",
			WebServer = "Ouvrez Noboru dans le navigateur de votre PC ou téléphone",
			WebServerPort = "À changer seulement si l'adresse ne marche pas",
			AutoStartWebServer = "Démarrer le serveur web à l'ouverture de Noboru",
			Library = "Paramètres de suivi des mangas",
			Catalogs = "Langage, contenu NSFW",
			Reader = "Sens de lecture, orientation, zoom",
			Network = "Durée du délai de connexion, proxy",
			Data = "Sauvegarde, cache, paramètres",
			AdvancedChaptersDeletion = "Lire, Supprimer",
			DonatorsList = "Liste des personnes qui ont supporté le projet", 
			Other = "Chargement de la police, organisation des chapitres, notifications",
			Controls = "Action o et x, bouton de changement de page, sticks settings",
			About = "Version, mise à jour"
		},
		PAGINGCONTROLS = {
			["LR"] = "Boutons L et R",
			["DPAD"] = "Utiliser le Dpad"
		},
		EXTRA = {
			["DownloadAll"] = "Télécharger tous les chapitres",
			["RemoveAll"] = "Retirer tous les chapitres",
			["CancelAll"] = "Annuler le téléchargement des chapitres",
			["ClearBookmarks"] = "Vider les marques pages",
			["OpenMangaInBrowser"] = "Ouvrir le manga dans le navigateur"
		},
		THEME = {
			Dark = "Sombre",
			Light = "Lumineux",
			Blue = "Bleu",
			Crimson = "Rouge foncé"
		},
		NSFW = {
			[true] = "Montrer",
			[false] = "Ne pas montrer"
		},
		YORN = {
			[true] = "Oui",
			[false] = "Non"
		},
		PARSERS = {
			RUS = "Russe",
			ENG = "Anglais",
			ESP = "Espagnol",
			PRT = "Portugais",
			FRA = "Français",
			JAP = "Japonais",
			DIF = "Divers",
			TUR = "Turque",
			ITA = "Italien",
			VIE = "Vietnamien",
			DEU = "Allemand",
			BRA = "Brésilien",
			POL = "Polonais",
			IDN = "Indonésien",
			CHN = "Chine",
			ROU = "Roumaine",
			KOR = "Coréen", 
			RAW = "Raw (Bandes dessinées non traduites)"
		},
		WARNINGS = {
			NO_CHAPTERS = "Pas de chapitres"
		},
		READER = {
			PREPARING_PAGES = "Préparation des pages",
			LOADING_PAGE = "Chargement de la page",
			LOADING_SEGMENT = "Chargement par parties",
			Horizontal = "Horizontale",
			Vertical = "Verticale",
			Smart = "Adapté",
			Height = "Hauteur",
			Width = "Longueur",
			LEFT = "Droite à gauche",
			RIGHT = "Gauche à droite",
			DOWN = "Haut en bas",
			Default = "Défaut"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "Ajouter à la librairie",
			REMOVE_FROM_LIBRARY = "Enlever de la librairie",
			PAGE = "Page : ",
			CONTINUE = "Continuer",
			START = "Commencer à lire",
			DONE = "Terminé !",
			SUMMARY = "Résumé",
			SHRINK = "Réduire",
			EXPAND = "Lire plus"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Ouvrez cette adresse sur votre PC ou téléphone (même Wi-Fi) :",
			ADDED_TO_LIBRARY = "Ajouté à la librairie",
			REMOVED_FROM_LIBRARY = "Retiré de la librairie",
			SEARCHING = 'En train de rechercher "%s"',
			START_DOWNLOAD = "%s: %s\nle téléchargement a débuté!",
			END_DOWNLOAD = "%s: %s\ntéléchargement complété!",
			CANCEL_DOWNLOAD = "%s: %s\nle téléchargement a été annulé!",
			CHAPTER_REMOVE = "%s supprimé!",
			NET_PROBLEM = "Un problème réseau est survenu.",
			CHAPTERS_CLEARED = "Les chapitres ont été vidé!",
			LIBRARY_CLEARED = "La librairie a été vidé!",
			CACHE_CLEARED = "Le cache a été vidé!",
			DEVELOPER_THING = "Donner une étoile a l'app sur github!",
			NEW_UPDATE_AVAILABLE = "Nouvelle mise à jour disponible",
			NO_SPACE_LEFT = "Plus d'espace disponible",
			REFRESH_COMPLETED = "Mise à jour complète!",
			CATALOG_OFFLINE = "Le catalogue semble hors ligne, il peut ne pas charger",
			IMPORT_COMPLETED = "Importation complète!",
			SETTINGS_RESET = "Les paramètres vont être restauré",
			BAD_IMAGE_FOUND = "Mauvaise image trouvée!",
			COVER_SET_COMPLETED = "La couverture a été mise à jour!"
		},
		MODES = {
			Popular = "Populaire",
			Latest = "Nouveau",
			Search = "Chercher",
			Alphabet = "Alphabet",
			ByLetter = "Par lettre",
			ByTag = "Par Tag"
		},
		PANEL = {
			BACK = "Retourner",
			MODE = "Mode",
			READ = "Lire",
			--MODE_POPULAR = "Mode: populaire",
			--MODE_LATEST = "Mode: plus récent",
			--MODE_SEARCHING = 'Mode: recherche "%s"',
			JUMPTOPAGE = "Sauter à la page",
			SEARCH = "Rechercher",
			SELECT = "Sélectionner",
			CHOOSE = "Choisir",
			IMPORT = "Importer",
			CHANGE_SECTION = "Changer de section",
			UPDATE = "Mettre à jour",
			CANCEL = "Annuler",
			DELETE = "Supprimer",
			FOLLOW = "Suivre",
			UNFOLLOW = "Ne plus suivre"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "Mémoire Externe",
			DRIVE = "Disque",
			FOLDER = "Dossier",
			GOBACK = "Retour",
			FILE = "Fichier",
			UNSUPFILE = "Fichier non supporté"
		}
	},
	PortugueseBR = {
		APP = {
			LIBRARY = "BIBLIOTECA",
			CATALOGS = "CATÁLOGOS",
			SETTINGS = "CONFIGURAÇÕES",
			DOWNLOAD = "DOWNLOADS",
			IMPORT = "IMPORTAR",
			HISTORY = "HISTÓRICO",
			SEARCH = "Pesquisar" 
		},
		MESSAGE = {
			LOST_CONNECTION = "Conexão foi perdida\n\nEsperando por conexão...\n\n(Minimize a aplicação, vá para as configurações do Wi-Fi e pressione Conectar)\n\nAperte X para cancelar todos os downloads e fechar a mensagem\n\nTodos os downloads vão continuar se a conexão for restaurada",
			PRESS_TO_UPDATE = "Aperte X para atualizar\nAperte O para cancelar",
			NO_LIBRARY_MANGA = "Nenhum mangá/HQ.\nPara adicionar mangá/HQ, encontre-os no menu \"CATÁLOGOS\" e aperte \"Adicionar a biblioteca\".",
			NO_HISTORY_MANGA = "Nenhum mangá/HQ.\nVai aparecer aqui algum dia",
			NO_CATALOG_MANGA = "Nenhum mangá/HQ.\nErro de servidor, conexão ou de analisador",
			NO_DOWNLOADING_MANGA = "Nenhum mangá/HQ sendo baixado",
			NO_CATALOGS = "Nenhum catálogo.\nAperte Triângulo e espere até todos os catálogos serem carregados",
			THANK_YOU = "Obrigado por contribuir com esse projeto!",
		},
		SETTINGS = {
			Language = "Idioma",
			AdvancedChaptersDeletion = "Exclusão avançada de capítulos",
			DonatorsList = "Lista de doadores",
			ClearChapters = "Limpar todos os capítulos salvos",
			ShowNSFW = "Mostrar sites NSFW",
			ClearLibrary = "Limpar biblioteca",
			ClearCache = "Limpar cache de mangas não seguidos",
			ClearAllCache = "Limpar todo cache",
			ReaderOrientation = "Orientação padrão do leitor",
			DoubleTapReader = "Habilitar toque duplo para zoom",
			ZoomReader = "Escala do leitor",
			SwapXO = "Mudar tipo de tecla",
			ShowAuthor = "Desenvolvedor",
			ShowVersion = "Versão do programa",
			CheckUpdate = "Verificar por atualizações",
			SkipFontLoading = "Pular carregamento de fontes",
			LatestVersion = "Última versão : ",
			PleaseWait = "Por favor aguarde",
			FailedToUpdate = "Falha ao atualizar o aplicativo",
			NoConnection = "Sem conexão",
			HideInOffline = "Mostrar apenas capítulos baixados no modo offline",
			UnzipingVPK = "Extraindo vpk para instalar",
			CurrentVersionIs = "Versão atual:",
			Space = "Memória usada",
			ReaderDirection = "Direção de leitura do manga",
			VersionIsUpToDate = "Sua versão está atualizada",
			EU = "Europa",
			JP = "Japão",
			PressAgainToAccept = "Pressione novamente para aceitar",
			PressAgainToUpdate = "Pressione novamente para atualizar:",
			Reader = "Leitor",
			Controls = "Configuração de controle",
			Data = "Configurações de dados",
			About = "Sobre o programa",
			Catalogs = "Catálogos",
			Library = "Biblioteca",
			ChangeUI = "Tema",
			PreferredCatalogLanguage = "Idioma preferido",
			LibrarySorting = "Ordenação da biblioteca",
			ChapterSorting = "Ordenação dos capítulos",
			RefreshLibAtStart = "Atualizar biblioteca ao iniciar",
			Translators = "Agradecimentos aos tradutores",
			ChangingPageButtons = "Botões para mudar página",
			LeftStickDeadZone = "Zona morta do analógico esquerdo",
			LeftStickSensitivity = "Sensibilidade do analógico esquerdo",
			RightStickDeadZone = "Zona morta do analógico direito",
			RightStickSensitivity = "Sensibilidade do analógico direito",
			ResetAllSettings = "Resetar todas as configurações",
			Other = "Outros",
			SilentDownloads = "Não exibir notificações de downloads",
			Network = "Rede",
			UseProxy = "Usar proxy",
			WebServer = "Servidor web",
			Servers = "Servidores",
			WebServerPort = "Porta do servidor web",
			AutoStartWebServer = "Iniciar servidor web ao abrir",
			ServerStatus = "Estado dos servidores",
			ServersHelp = "Como usar?",
			ServersHelpText = [[
COMO USAR O NOBORU NO PC OU CELULAR

Com o servidor web você pode ver sua Biblioteca, explorar os catálogos
e baixar capítulos no Vita, e enviar quadrinhos e PDFs.

1. Conecte o Vita e o PC ou celular à mesma rede Wi-Fi.
2. Ligue "Servidor web" nesta mesma tela.
3. No navegador, digite este endereço:
   %s
4. Deixe o Noboru aberto e o Vita sem entrar em repouso enquanto usa.
   Dica: desative o repouso automático nas configurações do Vita.
5. Quando terminar, desligue o servidor ou feche o Noboru.

PROBLEMAS COMUNS
- A página não carrega: confira se estão na mesma Wi-Fi, se o Noboru
  continua aberto, se o Vita não está em repouso e se o endereço
  está certo (com http:// e o número do final).
- O endereço mudou: o roteador deu outro IP ao Vita. Para não mudar,
  reserve-o no roteador ("DHCP estático" ou "reserva de IP").
- Início automático: se ativado, o servidor liga sozinho sempre que
  você abre o Noboru.

Cima/Baixo: rolar     O: fechar
]],
			ServerConnections = "Conexões",
			ServerUploading = "Enviando",
			ServerLastImport = "Última importação",
			PortInvalid = "A porta deve estar entre 1024 e 65535",
			ServerOff = "Desligado",
			ProxyIP = "Endereço IP",
			ProxyPort = "Porta",
			UseProxyAuth = "Usar autenticação de proxy",
			ProxyAuth = "usuário:senha",
			SkipCacheChapterChecking = "Pular verificação de cache e capítulo na tela de carregamento",
			ConnectionTime = "Tempo de conexão com o servidor",
			InputValue = "Insira um valor",
			OpenInBrowser = "Abrir no navegador",
			SaveDataPath = "Salvar caminho dos dados",
			SetPageAsCover = "Utilizar página como capa",
			ResetCover = "Resetar capa",
			SupportDev = "Apoie o desenvolvedor",
			PressEdgesToChangePage = "Mude as páginas apertando as bordas da página",
			DownloadImageToMemory = "Baixar imagem",
			AnimatedGif = "Animar gif (Experimental)",
			LoadSummary = "Mostrar sumário do mangá",
		},
		SETTINGS_DESCRIPTION = {
			Servers = "Use o Noboru pelo PC ou celular via Wi-Fi",
			ServersHelp = "Guia rápido para usar o Noboru pelo PC ou celular",
			WebServer = "Abra o Noboru no navegador do PC ou celular",
			WebServerPort = "Altere só se o endereço não funcionar",
			AutoStartWebServer = "Ligar o servidor web sozinho ao abrir o Noboru",
			Library = "Configurações relacionadas ao rastreamento de mangás",
			Catalogs = "Idioma, conteúdo NSFW",
			Reader = "Direção de leitura, orientação, zoom",
			Network = "Tempo de conexão, proxy",
			Data = "Arquivos salvos, cache, configurações",
			AdvancedChaptersDeletion = "Ler, remover",
			DonatorsList = "Lista de contribuidores do projeto",
			Other = "Carregamento de fonte, ordenação de caítulos, notificações",
			Controls = "Teclas, mudar botões de página, configurações do analógico",
			About = "Versão, atualização"
		},
		PAGINGCONTROLS = {
			["LR"] = "Botões L e R",
			["DPAD"] = "Usando DPad"
		},
		EXTRA = {
			["DownloadAll"] = "Baixar todos os capítulos",
			["RemoveAll"] = "Remover todos os capítulos",
			["CancelAll"] = "Cancelar download de capítulos",
			["ClearBookmarks"] = "Limpar marcadores de página",
			["OpenMangaInBrowser"] = "Abrir manga no navegador"
		},
		THEME = {
			Dark = "Escuro",
			Light = "Claro",
			Blue = "Azul",
			Crimson = "Carmesin"
		},
		NSFW = {
			[true] = "Exibir",
			[false] = "Não exibir"
		},
		YORN = {
			[true] = "Sim",
			[false] = "Não"
		},
		PARSERS = {
			RUS = "Russo",
			ENG = "Inglês",
			ESP = "Espanhol",
			PRT = "Português",
			FRA = "Francês",
			JAP = "Japonês",
			DIF = "Diferente",
			TUR = "Turco",
			ITA = "Italiano",
			VIE = "Vietnamita",
			DEU = "Alemão",
			BRA = "Português-Brasil",
			POL = "Polonês",
			IDN = "Indonésien",
			CHN = "China",
			ROU = "Romeno",
			KOR = "Koreano",
			RAW = "Raw (Quadrinhos não traduzidos)"
		},
		WARNINGS = {
			NO_CHAPTERS = "Sem capítulos"
		},
		READER = {
			PREPARING_PAGES = "Preparando páginas",
			LOADING_PAGE = "Carregando página",
			LOADING_SEGMENT = "Carregando segmento",
			Horizontal = "Horizontal",
			Vertical = "Vertical",
			Smart = "Inteligente",
			Height = "Altura",
			Width = "Largura",
			LEFT = "Direita para a esquerda",
			RIGHT = "Esquerda para a direita",
			DOWN = "Cima para baixo",
			Default = "Padrão"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "Adicionar a biblioteca",
			REMOVE_FROM_LIBRARY = "Remover da biblioteca",
			PAGE = "Página : ",
			CONTINUE = "Continuar",
			START = "Começar leitura",
			DONE = "Completado!",
			SUMMARY = "Sumário",
			SHRINK = "Encolher",
			EXPAND = "Ler mais"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Abra este endereço no PC ou celular (mesmo Wi-Fi):",
			ADDED_TO_LIBRARY = "Adicionado a biblioteca",
			REMOVED_FROM_LIBRARY = "Removido da biblioteca",
			SEARCHING = 'Pesquisando "%s"',
			START_DOWNLOAD = "%s: %s\ndownload iniciado!",
			END_DOWNLOAD = "%s: %s\ndownload completado!",
			CANCEL_DOWNLOAD = "%s: %s\ndownload foi cancelado!",
			CHAPTER_REMOVE = "%s deletado!",
			NET_PROBLEM = "Existem problemas com a conexão!",
			CHAPTERS_CLEARED = "Todos os capítulos salvos foram apagados!",
			LIBRARY_CLEARED = "Biblioteca foi apagada!",
			CACHE_CLEARED = "Cache foi limpo!",
			DEVELOPER_THING = "Dar uma estrela ao programa no Github!",
			NEW_UPDATE_AVAILABLE = "Nova atualização disponível",
			NO_SPACE_LEFT = "Sem espaço",
			REFRESH_COMPLETED = "Atualização completada!",
			CATALOG_OFFLINE = "O catálogo parece offline, pode não carregar",
			IMPORT_COMPLETED = "Importação completa!",
			SETTINGS_RESET = "Configurações foram resetadas",
			BAD_IMAGE_FOUND = "Imagem ruim encontrada!",
			COVER_SET_COMPLETED = "Capa foi atualizada!"
		},
		MODES = {
			Popular = "Popular",
			Latest = "Últimos",
			Search = "Pesquisar",
			Alphabet = "Alfabeto",
			ByLetter = "Por letra",
			ByTag = "Por marcador"
		},
		PANEL = {
			BACK = "Voltar",
			MODE = "Modo:",
			READ = "Ler",
			--[[
            MODE_POPULAR = "Modo: Popular",
            MODE_LATEST = "Modo: Últimos",
            MODE_SEARCHING = 'Modo: Pesquisando "%s"',
            ]]
			JUMPTOPAGE = "Ir para página",
			SEARCH = "Pesquisar",
			SELECT = "Selecionar",
			CHOOSE = "Escolher",
			IMPORT = "Importar",
			CHANGE_SECTION = "Mudar seção",
			UPDATE = "Atualizar",
			CANCEL = "Cancelar",
			DELETE = "Deletar",
			FOLLOW = "Seguir",
			UNFOLLOW = "Parar de seguir"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "Memória externa",
			DRIVE = "Disco",
			FOLDER = "Pasta",
			GOBACK = "Voltar",
			FILE = "Arquivo",
			UNSUPFILE = "Arquivo não suportado"
		}
	},
	SimplifiedChinese = {
		APP = {
			LIBRARY = "书架",
			CATALOGS = "目录",
			SETTINGS = "设置",
			DOWNLOAD = "下载",
			IMPORT = "导入",
			HISTORY = "历史",
			SEARCH = "搜索"
		},
		MESSAGE = {
			LOST_CONNECTION = "连接失败\n\n等待连接...\n\n(最小化应用程序 , 转到设置到WIFI设置 , 然后选择连接网络)\n\n按 × 取消所有下载并关闭消息\n\n如果网络恢复正常 , 将继续所有下载",
			PRESS_TO_UPDATE = "按 × 更新\n按 ○ 取消",
			NO_LIBRARY_MANGA = "没有漫画。\n想要添加漫画, 请在“目录”菜单中寻找漫画, 然后按“添加到书架”。",
			NO_HISTORY_MANGA = "没有漫画\n它总有一天会出现在这里",
			NO_CATALOG_MANGA = "没有漫画\n服务器、连接或解析器错误",
			NO_DOWNLOADING_MANGA = "没有下载的漫画",
			NO_CATALOGS = "没有目录\n请按△并进行等待，直到所有列表加载完成",
			THANK_YOU = "感谢您对该项目的支持!",
		},
		SETTINGS = {
			Language = "语言",
			AdvancedChaptersDeletion = "高级章节删除",
			DonatorsList = "捐赠人员名单",
			ClearChapters = "清除所有保存的章节",
			ShowNSFW = "显示成人内容",
			ClearLibrary = "清除书架",
			ClearCache = "清除未导入的缓存",
			ClearAllCache = "清除所有缓存",
			ReaderOrientation = "屏幕方向",
			DoubleTapReader = "启用双击缩放",
			ZoomReader = "页面缩放",
			SwapXO = "变更按键类型",
			ShowAuthor = "开发者",
			ShowVersion = "应用程序版本",
			CheckUpdate = "检查更新",
			SkipFontLoading = "跳过字体加载",
			LatestVersion = "最新版本 : ",
			PleaseWait = "请稍候",
			FailedToUpdate = "应用更新失败",
			NoConnection = "没有网络连接",
			HideInOffline = "仅在离线模式下显示下载的章节",
			UnzipingVPK = "解压vpk安装",
			CurrentVersionIs = "当前版本 : ",
			Space = "已用内存",
			ReaderDirection = "阅读方向",
			VersionIsUpToDate = "已是最新版本",
			EU = "欧洲",
			JP = "日本",
			PressAgainToAccept = "再次确认操作",
			PressAgainToUpdate = "再次确认更新 : ",
			Reader = "阅读",
			Controls = "控制器",
			Data = "数据",
			About = "关于",
			Catalogs = "目录",
			Library = "书架",
			ChangeUI = "主题",
			PreferredCatalogLanguage = "首选语言",
			LibrarySorting = "书架排序",
			ChapterSorting = "漫画章节排序",
			RefreshLibAtStart = "启动时刷新库",
			Translators = "感谢以下翻译人员",
			ChangingPageButtons = "变更翻页按键",
			LeftStickDeadZone = "左摇杆死区",
			LeftStickSensitivity = "左摇杆灵敏度",
			RightStickDeadZone = "右摇杆死区",
			RightStickSensitivity = "右摇杆灵敏度",
			ResetAllSettings = "重置所有设置",
			Other = "其他",
			SilentDownloads = "不显示下载通知",
			Network = "网络",
			UseProxy = "使用代理",
			WebServer = "网页服务器",
			Servers = "服务器",
			WebServerPort = "网页服务器端口",
			AutoStartWebServer = "启动时开启网页服务器",
			ServerStatus = "服务器状态",
			ServersHelp = "How do I use this?",
			ServersHelpText = [[
HOW TO USE NOBORU FROM YOUR PC OR PHONE

With the web server you can see your Library, browse the catalogs
and download chapters to the Vita, and upload comics and PDFs.

1. Connect the Vita and your PC or phone to the same Wi-Fi network.
2. Turn on "Web server" on this screen.
3. Type this address in the browser:
   %s
4. Keep Noboru open and don't let the Vita go to sleep while you use it.
   Tip: turn off auto sleep in the Vita settings.
5. When you are done, turn the server off or close Noboru.

COMMON PROBLEMS
- The page doesn't load: check that both are on the same Wi-Fi, that
  Noboru is still open, that the Vita isn't asleep and that the address
  is typed right (with http:// and the number at the end).
- The address changed: the router gave the Vita a new IP. To keep it,
  reserve it in your router ("static DHCP" or "IP reservation").
- Auto start: when it is on, the server starts every time you open
  Noboru.

Up/Down: scroll     O: close
]],
			ServerConnections = "连接数",
			ServerUploading = "正在上传",
			ServerLastImport = "最近导入",
			PortInvalid = "端口必须在 1024 到 65535 之间",
			ServerOff = "关闭",
			ProxyIP = "IP 地址",
			ProxyPort = "端口",
			UseProxyAuth = "使用代理认证",
			ProxyAuth = "验证密码",
			SkipCacheChapterChecking = "跳过验证缓存和保存文件",
			ConnectionTime = "服务器连接时间",
			InputValue = "输入值",
			OpenInBrowser = "在浏览器中打开",
			SaveDataPath = "储存路径",
			SetPageAsCover = "将此页面设置为漫画封面",
			ResetCover = "重置封面",
			SupportDev = "支持开发者",
			PressEdgesToChangePage = "点击屏幕边缘进行翻页",
			DownloadImageToMemory = "下载图像",
			AnimatedGif = "GIF动画（实验性）",
			LoadSummary = "显示漫画摘要",
		},
		SETTINGS_DESCRIPTION = {
			Servers = "Use Noboru from your PC or phone over Wi-Fi",
			ServersHelp = "Quick guide to using Noboru from your PC or phone",
			WebServer = "Open Noboru in your PC or phone browser",
			WebServerPort = "Change it only if the address doesn't work",
			AutoStartWebServer = "Turn the web server on automatically when Noboru opens",
			Library = "书架排序, 漫画追踪相关的设置",
			Catalogs = "语言, NSFW 内容",
			Reader = "屏幕方向, 阅读方向, 页面缩放",
			Network = "连接超时, 网络代理",
			Data = "储存路径, 清除缓存, 重置设置",
			AdvancedChaptersDeletion = "阅读, 删除",
			DonatorsList = "支持项目的人员名单",
			Other = "字体加载, 章节排序, 下载通知",
			Controls = "按键类型, 变更翻页按键, 摇杆设置",
			About = "版本, 更新"
		},
		PAGINGCONTROLS = {
			["LR"] = "L和R按键",
			["DPAD"] = "使用DPad"
		},
		EXTRA = {
			["DownloadAll"] = "下载所有章节",
			["RemoveAll"] = "删除所有章节",
			["CancelAll"] = "取消下载章节",
			["ClearBookmarks"] = "删除书签",
			["OpenMangaInBrowser"] = "用浏览器打开漫画"
		},
		THEME = {
			Dark = "星空黑",
			Light = "简洁白",
			Blue = "尼罗蓝",
			Crimson = "朱砂红"
		},
		NSFW = {
			[true] = "显示",
			[false] = "不显示"
		},
		YORN = {
			[true] = "是",
			[false] = "否"
		},
		PARSERS = {
			RUS = "俄国",
			ENG = "英国",
			ESP = "西班牙",
			PRT = "葡萄牙",
			FRA = "法国",
			JAP = "日本",
			DIF = "全语言",
			TUR = "土耳其",
			ITA = "意大利",
			VIE = "越南",
			DEU = "德国",
			BRA = "巴西",
			POL = "波兰",
			IDN = "印度尼西亚",
			CHN = "中国",
			ROU = "罗马尼亚",
			KOR = "韩国",
			RAW = "生肉 (未翻译的原版漫画)"
		},
		WARNINGS = {
			NO_CHAPTERS = "没有章节"
		},
		READER = {
			PREPARING_PAGES = "准备页面",
			LOADING_PAGE = "加载页面",
			LOADING_SEGMENT = "加载阶段",
			Horizontal = "竖屏",
			Vertical = "横屏",
			Smart = "适应屏幕",
			Height = "匹配高度",
			Width = "匹配宽度",
			LEFT = "从右到左",
			RIGHT = "从左到右",
			DOWN = "从上到下",
			Default = "默认"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "添加到书架",
			REMOVE_FROM_LIBRARY = "从书架中删除",
			PAGE = "当前页 : ",
			CONTINUE = "继续阅读",
			START = "开始阅读",
			DONE = "已看完",
			SUMMARY = "簡介",
			SHRINK = "收展",
			EXPAND = "阅读更多"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Open this address on your PC or phone (same Wi-Fi):",
			ADDED_TO_LIBRARY = "已添加到书架",
			REMOVED_FROM_LIBRARY = "从书架中已删除",
			SEARCHING = '正在搜索 "%s"',
			START_DOWNLOAD = "%s: %s\n开始下载!",
			END_DOWNLOAD = "%s: %s\n下载成功!",
			CANCEL_DOWNLOAD = "%s: %s\n下载已取消",
			CHAPTER_REMOVE = "%s 删除",
			NET_PROBLEM = "连接出现错误",
			CHAPTERS_CLEARED = "已清除保存的章节!",
			LIBRARY_CLEARED = "书架已清除!",
			CACHE_CLEARED = "缓存已被清除!",
			DEVELOPER_THING = "在Github上为应用标注星号!",
			NEW_UPDATE_AVAILABLE = "发现新版本",
			NO_SPACE_LEFT = "没有剩余空间",
			REFRESH_COMPLETED = "刷新完成!",
			CATALOG_OFFLINE = "目录似乎离线，可能无法加载",
			IMPORT_COMPLETED = "导入完成!",
			SETTINGS_RESET = "设置已重置",
			BAD_IMAGE_FOUND = "导入图像错误!",
			COVER_SET_COMPLETED = "漫画封面已更新!"
		},
		MODES = {
			Popular = "热门",
			Latest = "最新",
			Search = "搜索",
			Alphabet = "按字母",
			ByLetter = "按信息",
			ByTag = "按标签"
		},
		PANEL = {
			BACK = "返回",
			MODE = "模式",
			READ = "阅读",
			--MODE_POPULAR = "模式：热门",
			--MODE_LATEST = "模式：最新",
			--MODE_SEARCHING = '模式：搜索 "%s"',
			JUMPTOPAGE = "跳转到页面",
			SEARCH = "搜索",
			SELECT = "确认",
			CHOOSE = "选择",
			IMPORT = "导入",
			CHANGE_SECTION = "变更页面",
			UPDATE = "刷新",
			CANCEL = "取消",
			DELETE = "删除",
			FOLLOW = "关注",
			UNFOLLOW = "取消关注"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "外部内存",
			DRIVE = "驱动",
			FOLDER = "文件夹",
			GOBACK = "返回",
			FILE = "文件",
			UNSUPFILE = "不支持文件"
		}
	},
	TraditionalChinese = {
		APP = {
			LIBRARY = "書架",
			CATALOGS = "目錄",
			SETTINGS = "設置",
			DOWNLOAD = "下載",
			IMPORT = "導入",
			HISTORY = "歷史",
			SEARCH = "搜索"
		},
		MESSAGE = {
			LOST_CONNECTION = "連接失敗\n\n等待連接...\n\n(最小化應用程序 , 轉到設置到WIFI設置 , 然後選擇連接網絡)\n\n按 × 取消所有下載並關閉消息\n\n如果網絡恢復正常 , 將繼續所有下載",
			PRESS_TO_UPDATE = "按 × 更新\n按 ○ 取消",
			NO_LIBRARY_MANGA = "沒有漫畫。\n想要添加漫畫, 請在“目錄”菜單中尋找漫畫, 然後按“添加到書架”。",
			NO_HISTORY_MANGA = "沒有漫畫\n它總有壹天會出現在這裡",
			NO_CATALOG_MANGA = "沒有漫畫\n服務器、連接或解析器錯誤",
			NO_DOWNLOADING_MANGA = "沒有下載的漫畫",
			NO_CATALOGS = "沒有目錄\n請按△並進行等待, 直到所有列表加載完成",
			THANK_YOU = "感謝您對該項目的支持!",
		},
		SETTINGS = {
			Language = "語言",
			AdvancedChaptersDeletion = "高級章節刪除",
			DonatorsList = "捐贈人員名單",
			ClearChapters = "清除所有保存的章節",
			ShowNSFW = "顯示成人內容",
			ClearLibrary = "清除書架",
			ClearCache = "清除未導入的緩存",
			ClearAllCache = "清除所有緩存",
			ReaderOrientation = "屏幕方向",
			DoubleTapReader = "啟用雙擊縮放",
			ZoomReader = "頁面縮放",
			SwapXO = "變更按鍵類型",
			ShowAuthor = "開發者",
			ShowVersion = "應用程序版本",
			CheckUpdate = "檢查更新",
			SkipFontLoading = "跳過字體加載",
			LatestVersion = "最新版本 : ",
			PleaseWait = "請稍候",
			FailedToUpdate = "應用更新失敗",
			NoConnection = "沒有網絡連接",
			HideInOffline = "僅在離線模式下顯示下載的章節",
			UnzipingVPK = "解壓vpk安裝",
			CurrentVersionIs = "當前版本 : ",
			Space = "已用內存",
			ReaderDirection = "閱讀方向",
			VersionIsUpToDate = "已是最新版本",
			EU = "歐洲",
			JP = "日本",
			PressAgainToAccept = "再次確認操作",
			PressAgainToUpdate = "再次確認更新 : ",
			Reader = "閱讀",
			Controls = "控制器",
			Data = "數據",
			About = "關於",
			Catalogs = "目錄",
			Library = "書架",
			ChangeUI = "主題",
			PreferredCatalogLanguage = "首選語言",
			LibrarySorting = "書架排序",
			ChapterSorting = "漫畫章節排序",
			RefreshLibAtStart = "啟動時刷新庫",
			Translators = "感謝以下翻譯人員",
			ChangingPageButtons = "變更翻頁按鍵",
			LeftStickDeadZone = "左搖桿死區",
			LeftStickSensitivity = "左搖桿靈敏度",
			RightStickDeadZone = "右搖桿死區",
			RightStickSensitivity = "右搖桿靈敏度",
			ResetAllSettings = "重置所有設置",
			Other = "其他",
			SilentDownloads = "不顯示下載通知",
			Network = "網絡",
			UseProxy = "使用代理",
			WebServer = "網頁伺服器",
			Servers = "伺服器",
			WebServerPort = "網頁伺服器連接埠",
			AutoStartWebServer = "啟動時開啟網頁伺服器",
			ServerStatus = "伺服器狀態",
			ServersHelp = "How do I use this?",
			ServersHelpText = [[
HOW TO USE NOBORU FROM YOUR PC OR PHONE

With the web server you can see your Library, browse the catalogs
and download chapters to the Vita, and upload comics and PDFs.

1. Connect the Vita and your PC or phone to the same Wi-Fi network.
2. Turn on "Web server" on this screen.
3. Type this address in the browser:
   %s
4. Keep Noboru open and don't let the Vita go to sleep while you use it.
   Tip: turn off auto sleep in the Vita settings.
5. When you are done, turn the server off or close Noboru.

COMMON PROBLEMS
- The page doesn't load: check that both are on the same Wi-Fi, that
  Noboru is still open, that the Vita isn't asleep and that the address
  is typed right (with http:// and the number at the end).
- The address changed: the router gave the Vita a new IP. To keep it,
  reserve it in your router ("static DHCP" or "IP reservation").
- Auto start: when it is on, the server starts every time you open
  Noboru.

Up/Down: scroll     O: close
]],
			ServerConnections = "連線數",
			ServerUploading = "正在上傳",
			ServerLastImport = "最近匯入",
			PortInvalid = "連接埠必須在 1024 到 65535 之間",
			ServerOff = "關閉",
			ProxyIP = "IP 地址",
			ProxyPort = "端口",
			UseProxyAuth = "使用代理認證",
			ProxyAuth = "驗證密碼",
			SkipCacheChapterChecking = "跳過驗證緩存和保存文件",
			ConnectionTime = "服務器連接時間",
			InputValue = "輸入值",
			OpenInBrowser = "在瀏覽器中打開",
			SaveDataPath = "儲存路徑",
			SetPageAsCover = "將此頁面設置為漫畫封面",
			ResetCover = "重置封面",
			SupportDev = "支持開發者",
			PressEdgesToChangePage = "點擊屏幕邊緣進行翻頁",
			DownloadImageToMemory = "下載圖像",
			AnimatedGif = "GIF動畫（實驗性）",
			LoadSummary = "顯示漫畫摘要",
		},
		SETTINGS_DESCRIPTION = {
			Servers = "Use Noboru from your PC or phone over Wi-Fi",
			ServersHelp = "Quick guide to using Noboru from your PC or phone",
			WebServer = "Open Noboru in your PC or phone browser",
			WebServerPort = "Change it only if the address doesn't work",
			AutoStartWebServer = "Turn the web server on automatically when Noboru opens",
			Library = "書架排序, 漫畫追蹤相關的設置",
			Catalogs = "語言, NSFW 內容",
			Reader = "屏幕方向, 閱讀方向, 頁面縮放",
			Network = "連接超時, 網絡代理",
			Data = "儲存路徑, 清除緩存, 重置設置",
			AdvancedChaptersDeletion = "閱讀, 刪除",
			DonatorsList = "支持項目的人員名單",
			Other = "字體加載, 章節排序, 下載通知",
			Controls = "按鍵類型, 變更翻頁按鍵, 搖桿設置",
			About = "版本, 更新"
		},
		PAGINGCONTROLS = {
			["LR"] = "L和R按鍵",
			["DPAD"] = "使用DPad"
		},
		EXTRA = {
			["DownloadAll"] = "下載所有章節",
			["RemoveAll"] = "刪除所有章節",
			["CancelAll"] = "取消下載章節",
			["ClearBookmarks"] = "刪除書簽",
			["OpenMangaInBrowser"] = "用瀏覽器打開漫畫"
		},
		THEME = {
			Dark = "星空黑",
			Light = "簡潔白",
			Blue = "尼羅藍",
			Crimson = "朱砂紅"
		},
		NSFW = {
			[true] = "顯示",
			[false] = "不顯示"
		},
		YORN = {
			[true] = "是",
			[false] = "否"
		},
		PARSERS = {
			RUS = "俄國",
			ENG = "英國",
			ESP = "西班牙",
			PRT = "葡萄牙",
			FRA = "法國",
			JAP = "日本",
			DIF = "全語言",
			TUR = "土耳其",
			ITA = "意大利",
			VIE = "越南",
			DEU = "德國",
			BRA = "巴西",
			POL = "波蘭",
			IDN = "印度尼西亞",
			CHN = "中國",
			ROU = "羅馬尼亞",
			KOR = "韓國",
			RAW = "生肉 (未經翻譯的原版漫畫)"
		},
		WARNINGS = {
			NO_CHAPTERS = "沒有章節"
		},
		READER = {
			PREPARING_PAGES = "準備頁面",
			LOADING_PAGE = "加載頁面",
			LOADING_SEGMENT = "加載階段",
			Horizontal = "豎屏",
			Vertical = "橫屏",
			Smart = "適應屏幕",
			Height = "匹配高度",
			Width = "匹配寬度",
			LEFT = "從右到左",
			RIGHT = "從左到右",
			DOWN = "從上到下",
			Default = "默認"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "添加到書架",
			REMOVE_FROM_LIBRARY = "從書架中刪除",
			PAGE = "當前頁 : ",
			CONTINUE = "繼續閱讀",
			START = "開始閱讀",
			DONE = "已看完",
			SUMMARY = "概要",
			SHRINK = "收展",
			EXPAND = "閱讀更多"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Open this address on your PC or phone (same Wi-Fi):",
			ADDED_TO_LIBRARY = "已添加到書架",
			REMOVED_FROM_LIBRARY = "從書架中已刪除",
			SEARCHING = '正在搜索 "%s"',
			START_DOWNLOAD = "%s: %s\n開始下載!",
			END_DOWNLOAD = "%s: %s\n下載成功!",
			CANCEL_DOWNLOAD = "%s: %s\n下載已取消",
			CHAPTER_REMOVE = "%s 刪除",
			NET_PROBLEM = "連接出現錯誤",
			CHAPTERS_CLEARED = "已清除保存的章節!",
			LIBRARY_CLEARED = "書架已清除!",
			CACHE_CLEARED = "緩存已被清除!",
			DEVELOPER_THING = "在Github上為應用標註星號!",
			NEW_UPDATE_AVAILABLE = "發現新版本",
			NO_SPACE_LEFT = "沒有剩余空間",
			REFRESH_COMPLETED = "刷新完成!",
			CATALOG_OFFLINE = "目錄似乎離線，可能無法載入",
			IMPORT_COMPLETED = "導入完成!",
			SETTINGS_RESET = "設置已重置",
			BAD_IMAGE_FOUND = "導入圖像錯誤!",
			COVER_SET_COMPLETED = "漫畫封面已更新!"
		},
		MODES = {
			Popular = "熱門",
			Latest = "最新",
			Search = "搜索",
			Alphabet = "按字母",
			ByLetter = "按信息",
			ByTag = "按標簽"
		},
		PANEL = {
			BACK = "返回",
			MODE = "模式",
			READ = "閱讀",
			--MODE_POPULAR = "模式：熱門",
			--MODE_LATEST = "模式：最新",
			--MODE_SEARCHING = '模式：搜索 "%s"',
			JUMPTOPAGE = "跳轉到頁面",
			SEARCH = "搜索",
			SELECT = "確認",
			CHOOSE = "選擇",
			IMPORT = "導入",
			CHANGE_SECTION = "變更頁面",
			UPDATE = "刷新",
			CANCEL = "取消",
			DELETE = "刪除",
			FOLLOW = "關註",
			UNFOLLOW = "取消關註"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "外部內存",
			DRIVE = "驅動",
			FOLDER = "文件夾",
			GOBACK = "返回",
			FILE = "文件",
			UNSUPFILE = "不支持文件"
		}
	},
	Romanian = {
		APP = {
			LIBRARY = "BIBLIOTECĂ",
			CATALOGS = "CATALOAGE",
			SETTINGS = "SETĂRI",
			DOWNLOAD = "DESCĂRCĂRI",
			IMPORT = "IMPORTĂ",
			HISTORY = "ISTORIC",
			SEARCH = "Caută"
		},
		MESSAGE = {
			LOST_CONNECTION = "Fără conexiune\n\nSe așteaptă conexiunea...\n\n(Minimizați aplicația, mergeți la setările Wi-Fi și apăsați Conectare)\n\nApăsați X pentru a anula toate descărcările și pentru a închide mesajul\n\nToate descărcările vor continua după restabilirea conexiunii",
			PRESS_TO_UPDATE = "Apăsați X pentru actualizare\nApăsați O pentru anulare",
			NO_LIBRARY_MANGA = "Nu există manga/comic-uri.\nPentru a adăuga manga/comic-uri, căutați-le în meniul \"CATALOAGE\" și apăsați \"Adăugați la bibliotecă\".",
			NO_HISTORY_MANGA = "Nu există manga/comic-uri.\nVa apare aici în viitor",
			NO_CATALOG_MANGA = "Nu există manga/comic-uri.\nEroare de server, conexiune sau parser",
			NO_DOWNLOADING_MANGA = "Nu se descarcă manga/comic-uri.",
			NO_CATALOGS = "Nu există cataloage.\nApăsați Triunghi și așteptați până când toate cataloagele vor fi descărcate",
			THANK_YOU = "Vă mulțumim pentru că susțineți acest proiect!",
		},
		SETTINGS = {
			Language = "Limbă",
			AdvancedChaptersDeletion = "Ștergere avansată a capitolelor",
			DonatorsList = "Listă de donatori",
			ClearChapters = "Eliminați toate capitolele salvate",
			ShowNSFW = "Arătați cataloagele NSFW",
			ClearLibrary = "Goliți biblioteca",
			ClearCache = "Goliți cache pentru conținut pe care nu-l urmăriți",
			ClearAllCache = "Goliți tot cache-ul",
			ReaderOrientation = "Orientare implicită a citirii",
			DoubleTapReader = "Activați apăsarea dublă pentru zoom",
			ZoomReader = "Redimensionare citire",
			SwapXO = "Schimbă X cu O",
			ShowAuthor = "Dezvoltator",
			ShowVersion = "Versiune a aplicației",
			CheckUpdate = "Caută actualizări",
			SkipFontLoading = "Ignoră încărcarea fontului",
			LatestVersion = "Ultima versiune: ",
			PleaseWait = "Așteptați",
			FailedToUpdate = "Actualizare eșuată",
			NoConnection = "Fără conexiune",
			HideInOffline = "Arată doar capitolele descărcate în modull offline",
			UnzipingVPK = "Se extrage din vpk",
			CurrentVersionIs = "Versiunea curentă este:",
			Space = "Memorie utilizată",
			ReaderDirection = "Ordine de citire pentru manga",
			VersionIsUpToDate = "Sunteți la zi",
			EU = "Europa",
			JP = "Japonia",
			PressAgainToAccept = "Apăsați din nou pentru a accepta",
			PressAgainToUpdate = "Apăsați din nou pentru a actualiza pe:",
			Reader = "Cititor",
			Controls = "Configurare taste",
			Data = "Setări de date",
			About = "Despre program",
			Catalogs = "Cataloage",
			Library = "Bibliotecă",
			ChangeUI = "Temă",
			PreferredCatalogLanguage = "Limba preferată",
			LibrarySorting = "Sortarea bibliotecii",
			ChapterSorting = "Sortarea capitolelor",
			RefreshLibAtStart = "Actualizează librăria la pornire",
			Translators = "Mulțumim traducătorilor",
			ChangingPageButtons = "Butoane pentru a schimba pagina",
			LeftStickDeadZone = "Zonă moartă pentru stick-ul stânga",
			LeftStickSensitivity = "Sensibilitate pentru stick-ul stânga",
			RightStickDeadZone = "Zonă moartă pentru stick-ul dreapta",
			RightStickSensitivity = "Sensibilitate pentru stick-ul dreapta",
			ResetAllSettings = "Resetați toate setările",
			Other = "Altele",
			SilentDownloads = "Nu arăta notificări despre descărcări",
			Network = "Rețea",
			UseProxy = "Folosește proxy",
			WebServer = "Server web",
			Servers = "Servers",
			WebServerPort = "Web server port",
			AutoStartWebServer = "Start web server at launch",
			ServerStatus = "Server status",
			ServersHelp = "How do I use this?",
			ServersHelpText = [[
HOW TO USE NOBORU FROM YOUR PC OR PHONE

With the web server you can see your Library, browse the catalogs
and download chapters to the Vita, and upload comics and PDFs.

1. Connect the Vita and your PC or phone to the same Wi-Fi network.
2. Turn on "Web server" on this screen.
3. Type this address in the browser:
   %s
4. Keep Noboru open and don't let the Vita go to sleep while you use it.
   Tip: turn off auto sleep in the Vita settings.
5. When you are done, turn the server off or close Noboru.

COMMON PROBLEMS
- The page doesn't load: check that both are on the same Wi-Fi, that
  Noboru is still open, that the Vita isn't asleep and that the address
  is typed right (with http:// and the number at the end).
- The address changed: the router gave the Vita a new IP. To keep it,
  reserve it in your router ("static DHCP" or "IP reservation").
- Auto start: when it is on, the server starts every time you open
  Noboru.

Up/Down: scroll     O: close
]],
			ServerConnections = "Connections",
			ServerUploading = "Uploading",
			ServerLastImport = "Last import",
			PortInvalid = "Port must be between 1024 and 65535",
			ServerOff = "Off",
			ProxyIP = "Adresă IP",
			ProxyPort = "Port",
			UseProxyAuth = "Folosește autentificarea pentru proxy",
			ProxyAuth = "Utilizator:parolă",
			SkipCacheChapterChecking = "Nu mai verifica memoria cache sau capitolele salvate la încărcare",
			ConnectionTime = "Timp maxim pentru conexiunea la server",
			InputValue = "Introduceți valoare",
			OpenInBrowser = "Deschide în browser",
			SaveDataPath = "Salvează calea pentru date",
			SetPageAsCover = "Setează pagina drept copertă",
			ResetCover = "Resetează coperta",
			SupportDev = "Suportă dezvoltatorul",
			PressEdgesToChangePage = "Schimbă paginile apăsând pe marginea foii",
			DownloadImageToMemory = "Descarcă imaginea",
			AnimatedGif = "Animează gif (experimental)",
			LoadSummary = "Arată sumarul pentru manga/comic",
		},
		SETTINGS_DESCRIPTION = {
			Servers = "Use Noboru from your PC or phone over Wi-Fi",
			ServersHelp = "Quick guide to using Noboru from your PC or phone",
			WebServer = "Open Noboru in your PC or phone browser",
			WebServerPort = "Change it only if the address doesn't work",
			AutoStartWebServer = "Turn the web server on automatically when Noboru opens",
			Library = "Setări legate de urmărirea manga",
			Catalogs = "Limbă, conținut NSFW",
			Reader = "Direcție citire, orientare, redimensionare",
			Network = "Timp maxim pentru conexiune, proxy",
			Data = "Salvări, cache, setări",
			AdvancedChaptersDeletion = "Citire, ștergere",
			DonatorsList = "Listă a celor care susțin proiectul",
			Other = "Încărcare fonturi, sortare capitole, notificări",
			Controls = "Taste, schimbare butoane pagină, setări stick-uri",
			About = "Versiune, actualizare"
		},
		PAGINGCONTROLS = {
			["LR"] = "Butoane L și R",
			["DPAD"] = "Folosire DPad"
		},
		EXTRA = {
			["DownloadAll"] = "Descarcă toate capitolele",
			["RemoveAll"] = "Șterge toate capitolele",
			["CancelAll"] = "Anulează descărcarea capitolelor",
			["ClearBookmarks"] = "Elimină semne de carte",
			["OpenMangaInBrowser"] = "Deschide manga în browser"
		},
		THEME = {
			Dark = "Întunecat",
			Light = "Luminos",
			Blue = "Albastru",
			Crimson = "Purpuriu"
		},
		NSFW = {
			[true] = "Arată",
			[false] = "Ascunde"
		},
		YORN = {
			[true] = "Da",
			[false] = "Nu"
		},
		PARSERS = {
			RUS = "Rusă",
			ENG = "Engleză",
			ESP = "Spaniolă",
			PRT = "Portugheză",
			FRA = "Franceză",
			JAP = "Japoneză",
			DIF = "Diferit",
			TUR = "Turcă",
			ITA = "Italiană",
			VIE = "Vietnameză",
			DEU = "Germană",
			BRA = "Brazilină",
			POL = "Poloneză",
			IDN = "Indoneziană",
			CHN = "Chineză",
			ROU = "Română",
			KOR = "Korean", --Translate please
			RAW = "Raw (netraduse)"
		},
		WARNINGS = {
			NO_CHAPTERS = "Nu există capitole"
		},
		READER = {
			PREPARING_PAGES = "Paginile sunt pregătite",
			LOADING_PAGE = "Pagina se încarcă",
			LOADING_SEGMENT = "Segmentul se încarcă",
			Horizontal = "Orizontală",
			Vertical = "Verticală",
			Smart = "Adaptiv",
			Height = "Înălțime",
			Width = "Lățime",
			LEFT = "De la dreapta la stânga",
			RIGHT = "De la stânga la dreapta",
			DOWN = "De sus în jos",
			Default = "Implicit"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "Adaugă la bibliotecă",
			REMOVE_FROM_LIBRARY = "Șterge din bibliotecă",
			PAGE = "Pagina: ",
			CONTINUE = "Contină",
			START = "Începe să citești",
			DONE = "Terminat!",
			SUMMARY = "Sumar",
			SHRINK = "Micșorează",
			EXPAND = "Citește mai multe"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Open this address on your PC or phone (same Wi-Fi):",
			ADDED_TO_LIBRARY = "Adăugat la bibliotecă",
			REMOVED_FROM_LIBRARY = "Șters din bibliotecă",
			SEARCHING = 'Se caută "%s"',
			START_DOWNLOAD = "%s: %s\ndescărcare începută!",
			END_DOWNLOAD = "%s: %s\ndescărcat cu succes!",
			CANCEL_DOWNLOAD = "%s: %s\ndescărcare anulată!",
			CHAPTER_REMOVE = "%s a fost șters!",
			NET_PROBLEM = "Există o problemă cu conexiunea!",
			CHAPTERS_CLEARED = "Toate capitolele salvate au fost eliminate!",
			LIBRARY_CLEARED = "Bibliotecă golită!",
			CACHE_CLEARED = "Cache-ul a fost golit!",
			DEVELOPER_THING = "Pune o stea pe Github!",
			NEW_UPDATE_AVAILABLE = "Actualizare nouă disponibilă",
			NO_SPACE_LEFT = "Spațiu insuficient",
			REFRESH_COMPLETED = "Reîmprospătare finalizată!",
			CATALOG_OFFLINE = "Catalog seems offline, it may not load",
			IMPORT_COMPLETED = "Import terminat!",
			SETTINGS_RESET = "Setările au fost resetate",
			BAD_IMAGE_FOUND = "Imagine invalidă găsită!",
			COVER_SET_COMPLETED = "Coperta a fost actualizată!"
		},
		MODES = {
			Popular = "Popular",
			Latest = "Noutăți",
			Search = "Căutare",
			Alphabet = "Alfabetic",
			ByLetter = "După literă",
			ByTag = "După tag"
		},
		PANEL = {
			BACK = "Înapoi",
			MODE = "Mod",
			READ = "Citește",
			--MODE_POPULAR = "Mod: popular",
			--MODE_LATEST = "Mod: noutăți",
			--MODE_SEARCHING = 'Mod: se caută "%s"',
			JUMPTOPAGE = "Sari la pagina",
			SEARCH = "Căutare",
			SELECT = "Selectare",
			CHOOSE = "Alege",
			IMPORT = "Importă",
			CHANGE_SECTION = "Schimbă selecția",
			UPDATE = "Reîmprospătare",
			CANCEL = "Anulare",
			DELETE = "Ștergere",
			FOLLOW = "Urmărește",
			UNFOLLOW = "Nu mai urmări"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "Memorie externă",
			DRIVE = "Partiție",
			FOLDER = "Director",
			GOBACK = "Mergi înapoi",
			FILE = "Fișier",
			UNSUPFILE = "Fișier necunoscut"
		}
	},
	Polish = {
		APP = {
			LIBRARY = "BIBLIOTEKA",
			CATALOGS = "KATALOGI",
			SETTINGS = "USTAWIENIA",
			DOWNLOAD = "POBRANIE",
			IMPORT = "IMPORTUJ",
			HISTORY = "HISTORIA",
			SEARCH = "Szukaj"
		},
		MESSAGE = {
			LOST_CONNECTION = "Utracono połączenie.\n\nCzekanie na połączenie...\n\n(Zminimalizuj aplikację, wejdź do ustawień Wi-Fi i wybierz Połącz)\n\nNaciśnij X aby anulować pobieranie i zamknąć komunikat.\n\nPobieranie zostanie kontynuowane po odzyskaniu połączenia z siecią.",
			PRESS_TO_UPDATE = "Naciśnij X aby zaktualizować aplikację\nNaciśnij O aby anulować",
			NO_LIBRARY_MANGA = "Brak mang/komiksów.\nAby dodać mangi/komiksy znajdź je w menu \"KATALOGI\" i naciśnij \"Dodaj do biblioteki\".",
			NO_HISTORY_MANGA = "Brak mang/komiksów.\nKiedyś się tu pojawią",
			NO_CATALOG_MANGA = "Brak mang/komiksów.\nBłąd serwera, połączenia lub parsera",
			NO_DOWNLOADING_MANGA = "Brak pobieranych mang/komiksów",
			NO_CATALOGS = "Brak katalogów.\nNaciśnij Trójkąt i poczekaj na załadowanie.",
			THANK_YOU = "Dziękujemy Ci za wspieranie projektu!",
		},
		SETTINGS = {
			Language = "Język",
			AdvancedChaptersDeletion = "Zaawansowane usuwanie rozdziałów",
			DonatorsList = "Lista wspierających",
			ClearChapters = "Wyczyść wszystkie zapisane rozdziały",
			ShowNSFW = "Pokaż katalogi NSFW",
			ClearLibrary = "Wyczyść bibliotekę",
			ClearCache = "Wyczyść pamięć podręczną nie śledzonych mang",
			ClearAllCache = "Wyczyść całą pamięć podręczną",
			ReaderOrientation = "Domyślna orientacja czytnika",
			DoubleTapReader = "Włącz przybliżanie podwójnym tapnięciem",
			ZoomReader = "Skalowanie czytnika",
			SwapXO = "Zamień X i O",
			ShowAuthor = "Deweloper",
			ShowVersion = "Wersja aplikacji",
			CheckUpdate = "Sprawdź aktualizacje",
			SkipFontLoading = "Pomiń ładowanie czcionek",
			LatestVersion = "Ostatnia wersja : ",
			PleaseWait = "Proszę czekać",
			FailedToUpdate = "Aktualizacja zakończona niepowodzeniem",
			NoConnection = "Brak połączenia",
			HideInOffline = "Pokazuj tylko pobrane rozdziały w trybie offline",
			UnzipingVPK = "Wypakowywanie pliku VPK",
			CurrentVersionIs = "Aktualna wersja to:",
			Space = "Zużycie pamięci",
			ReaderDirection = "Kierunek czytania mangi",
			VersionIsUpToDate = "Twoja wersja jest aktualna",
			EU = "Europa",
			JP = "Japonia",
			PressAgainToAccept = "Naciśnij ponownie aby zaakceptować",
			PressAgainToUpdate = "Naciśnij ponownie aby zaktualizować:",
			Reader = "Czytnik",
			Controls = "Sterowanie",
			Data = "Dane",
			About = "O programie",
			Catalogs = "Katalogi",
			Library = "Biblioteka",
			ChangeUI = "Motyw",
			PreferredCatalogLanguage = "Preferowany język",
			LibrarySorting = "Sortowanie biblioteki",
			ChapterSorting = "Sortowanie rozdziałów",
			RefreshLibAtStart = "Odśwież bibliotekę po uruchomieniu",
			Translators = "Podziękowania dla tłumaczy",
			ChangingPageButtons = "Przyciski zmieniające strony",
			LeftStickDeadZone = "Martwa strefa lewej gałki analogowej",
			LeftStickSensitivity = "Czułość lewej gałki analogowej",
			RightStickDeadZone = "Martwa strefa prawej gałki analogowej",
			RightStickSensitivity = "Czułość prawej gałki analogowej",
			ResetAllSettings = "Zresetuj wszystkie ustawienia",
			Other = "Inne",
			SilentDownloads = "Nie pokazuj powiadomień o stanie pobierania",
			Network = "Sieć",
			UseProxy = "Użyj proxy",
			WebServer = "Serwer WWW",
			Servers = "Servers",
			WebServerPort = "Web server port",
			AutoStartWebServer = "Start web server at launch",
			ServerStatus = "Server status",
			ServersHelp = "How do I use this?",
			ServersHelpText = [[
HOW TO USE NOBORU FROM YOUR PC OR PHONE

With the web server you can see your Library, browse the catalogs
and download chapters to the Vita, and upload comics and PDFs.

1. Connect the Vita and your PC or phone to the same Wi-Fi network.
2. Turn on "Web server" on this screen.
3. Type this address in the browser:
   %s
4. Keep Noboru open and don't let the Vita go to sleep while you use it.
   Tip: turn off auto sleep in the Vita settings.
5. When you are done, turn the server off or close Noboru.

COMMON PROBLEMS
- The page doesn't load: check that both are on the same Wi-Fi, that
  Noboru is still open, that the Vita isn't asleep and that the address
  is typed right (with http:// and the number at the end).
- The address changed: the router gave the Vita a new IP. To keep it,
  reserve it in your router ("static DHCP" or "IP reservation").
- Auto start: when it is on, the server starts every time you open
  Noboru.

Up/Down: scroll     O: close
]],
			ServerConnections = "Connections",
			ServerUploading = "Uploading",
			ServerLastImport = "Last import",
			PortInvalid = "Port must be between 1024 and 65535",
			ServerOff = "Off",
			ProxyIP = "Adres IP",
			ProxyPort = "Port",
			UseProxyAuth = "Użyj uwierzytelnienia proxy",
			ProxyAuth = "login:hasło",
			SkipCacheChapterChecking = "Pomiń sprawdzanie pamięci podręcznej i zapisanych rozdziałów przy ładowaniu",
			ConnectionTime = "Czas połączenia z serwerem",
			InputValue = "Wprowadź wartość",
			OpenInBrowser = "Otwórz w przeglądarce",
			SaveDataPath = "Zapisz ścieżkę do danych",
			SetPageAsCover = "Ustaw stronę jako okładkę",
			ResetCover = "Zresetuj okładkę",
			SupportDev = "Wesprzyj twórcę",
			PressEdgesToChangePage = "Zmieniaj strony przez naciskanie krawędzi",
			DownloadImageToMemory = "Pobierz obraz",
			AnimatedGif = "Animuj gify (Eksperymentalne)",
			LoadSummary = "Pokaż podsumowanie mangi",
		},
		SETTINGS_DESCRIPTION = {
			Servers = "Use Noboru from your PC or phone over Wi-Fi",
			ServersHelp = "Quick guide to using Noboru from your PC or phone",
			WebServer = "Open Noboru in your PC or phone browser",
			WebServerPort = "Change it only if the address doesn't work",
			AutoStartWebServer = "Turn the web server on automatically when Noboru opens",
			Library = "Ustawienia śledzenia mangi",
			Catalogs = "Język, zawartość NSFW",
			Reader = "Kierunek czytania, orientacja ekranu, przybliżenie",
			Network = "Przekroczono limit czasu połączenia, proxy",
			Data = "Zapisy, pamięć podręczna, ustawienia",
			AdvancedChaptersDeletion = "Czytaj, usuń",
			DonatorsList = "Lista wspierających projekt",
			Other = "Ładowanie czcionek, sortowanie rozdziałów, powiadomienia",
			Controls = "Typ klawiszy, przyciski zmiany stron, ustawienia gałek",
			About = "Wersja, aktualizacje"
		},
		PAGINGCONTROLS = {
			["LR"] = "Spusty L i R",
			["DPAD"] = "Używaj D-Pada"
		},
		EXTRA = {
			["DownloadAll"] = "Pobierz wszystkie rozdziały",
			["RemoveAll"] = "Usuń wszystkie rozdziały",
			["CancelAll"] = "Anuluj pobieranie rozdziałów",
			["ClearBookmarks"] = "Wyczyść zakładki",
			["OpenMangaInBrowser"] = "Otwórz mangę w przeglądarce"
		},
		THEME = {
			Dark = "Ciemny",
			Light = "Jasny",
			Blue = "Niebieski",
			Crimson = "Karmazynowy"
		},
		NSFW = {
			[true] = "Tak",
			[false] = "Nie"
		},
		YORN = {
			[true] = "Tak",
			[false] = "Nie"
		},
		PARSERS = {
			RUS = "Rosyjskie",
			ENG = "Angielskie",
			ESP = "Hiszpańskie",
			PRT = "Portugalskie",
			FRA = "Francuskie",
			JAP = "Japońskie",
			DIF = "Różne",
			TUR = "Tureckie",
			ITA = "Włoskie",
			VIE = "Wietnamskie",
			DEU = "Niemieckie",
			BRA = "Brazylijskie",
			POL = "Polskie",
			IDN = "Indonezyjskie",
			CHN = "Chińskie",
			ROU = "Rumuńskie",
			KOR = "Koreańskie",
			RAW = "RAW (Nieprzetłumaczona manga)"
		},
		WARNINGS = {
			NO_CHAPTERS = "Brak rozdziałów"
		},
		READER = {
			PREPARING_PAGES = "Przygotowywanie stron",
			LOADING_PAGE = "Ładowanie strony",
			LOADING_SEGMENT = "Ładowanie strony",
			Horizontal = "Poziome",
			Vertical = "Pionowe",
			Smart = "Inteligentne",
			Height = "Wysokość",
			Width = "Szerokość",
			LEFT = "Od prawej do lewej",
			RIGHT = "Od lewej do prawej",
			DOWN = "Od góry do dołu",
			Default = "Domyślne"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "Dodaj do biblioteki",
			REMOVE_FROM_LIBRARY = "Usuń z biblioteki",
			PAGE = "Strona : ",
			CONTINUE = "Kontynuuj czytanie",
			START = "Rozpocznij",
			DONE = "Ukończone!",
			SUMMARY = "Podsumowanie",
			SHRINK = "Zmniejsz",
			EXPAND = "Przeczytaj więcej"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Open this address on your PC or phone (same Wi-Fi):",
			ADDED_TO_LIBRARY = "Dodano do biblioteki",
			REMOVED_FROM_LIBRARY = "Usunięto z biblioteki",
			SEARCHING = 'Wyszukiwanie "%s"',
			START_DOWNLOAD = "%s: %s\npobieranie rozpoczęte!",
			END_DOWNLOAD = "%s: %s\npobieranie zakończone sukcesem!",
			CANCEL_DOWNLOAD = "%s: %s\npobieranie anulowane!",
			CHAPTER_REMOVE = "%s usunięte!",
			NET_PROBLEM = "Wystąpił problem z połączeniem!",
			CHAPTERS_CLEARED = "Wszystkie zapisane rozdziały zostały wyczyszczone!",
			LIBRARY_CLEARED = "Biblioteka została wyczyszczona!",
			CACHE_CLEARED = "Pamięć podręczna została wyczyszczona!",
			DEVELOPER_THING = "Daj gwiazdkę na GitHub!",
			NEW_UPDATE_AVAILABLE = "Dostępna aktualizacja",
			NO_SPACE_LEFT = "Brak dostępnej pamięci",
			REFRESH_COMPLETED = "Odświeżenie zakończone!",
			CATALOG_OFFLINE = "Catalog seems offline, it may not load",
			IMPORT_COMPLETED = "Import zakończone!",
			SETTINGS_RESET = "Ustawienia zostały zresetowane",
			BAD_IMAGE_FOUND = "Znaleziono nieprawidłowy obraz!",
			COVER_SET_COMPLETED = "Okładka została zaktualizowana!"
		},
		MODES = {
			Popular = "Popularne",
			Latest = "Ostatnie",
			Search = "Szukaj",
			Alphabet = "Alfabetycznie",
			ByLetter = "Po literze",
			ByTag = "Po tagu"
		},
		PANEL = {
			BACK = "Powrót",
			MODE = "Tryb",
			READ = "Czytaj",
			--MODE_POPULAR = "Tryp: Popularne",
			--MODE_LATEST = "Tryb: Ostatnie",
			--MODE_SEARCHING = 'Tryb: Szukaj "%s"',
			JUMPTOPAGE = "Skocz do strony",
			SEARCH = "Szukaj",
			SELECT = "Nawigacja",
			CHOOSE = "Wybierz",
			IMPORT = "Importuj",
			CHANGE_SECTION = "Wybór sekcja",
			UPDATE = "Odśwież",
			CANCEL = "Anuluj",
			DELETE = "Usuń",
			FOLLOW = "Obserwuj",
			UNFOLLOW = "Przestań obserwować"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "Pamięć zewnętrzna",
			DRIVE = "Dysk",
			FOLDER = "Folder",
			GOBACK = "Powrót",
			FILE = "Plik",
			UNSUPFILE = "Nieobsługiwany format pliku"
		}
	},
	German = {
		APP = {
			LIBRARY = "BIBLIOTHEK",
			CATALOGS = "KATALOGE",
			SETTINGS = "EINSTELLUGEN",
			DOWNLOAD = "DOWNLOADS",
			IMPORT = "IMPORTIEREN",
			HISTORY = "VERLAUF",
			SEARCH = "Suche"
		},
		MESSAGE = {
			LOST_CONNECTION = "Verbindung Fehlgeschlagen\n\nVerbindung wird Aufgebaut...\n\n(Minimiere die Anwendung, gehe zu WiFi Einstellugen und drücke auf Verbinden press)\n\nDrücke X um alle verbliebenden Downloads zu abzubrechen und die Nachricht zu schließen\n\nAlle Downloads werden fortgesetzt, wenn die Verbindung zum Internet wieder aufgebaut wird",
			PRESS_TO_UPDATE = "Drücke X Taste um zu Aktualisieren\nDrücke O Taste um abzubrechen",
			NO_LIBRARY_MANGA = "Keine Mangas/Comics in Ihrer Bibliothek.\nUm die hinzuzufügen, suche diese in \"Kataloge\" aus und drücke auf \"Zur Bibliothek Hinzufügen\".",
			NO_HISTORY_MANGA = "Es wurden keine Mangas/Comics in Ihrer Historie gefunden.\nDie werden hier irgendwann auftauchen",
			NO_CATALOG_MANGA = "Es wurden keine Mangas/comics gefunden.\nServer verbindungs- oder Parser Fehler",
			NO_DOWNLOADING_MANGA = "Es werden keine Mangas/Comics heruntergeladen",
			NO_CATALOGS = "Es wurden keine Kataloge gefunden.\nDrücke Dreieck und warte bis alle Kataloge geladen wurden",
			THANK_YOU = "Vielen Dank für die Unterstützung des Projektes!",
		},
		SETTINGS = {
			Language = "Sprache",
			AdvancedChaptersDeletion = "Erweiterte Kapitellöschung",
			DonatorsList = "Spenderliste",
			ClearChapters = "Lösche alle gespeicherten Kapitel",
			ShowNSFW = "NSFW Kataloge Anzeigen",
			ClearLibrary = "Lösche die Bibliothek",
			ClearCache = "Lösche die Cache von nicht gefolgten Inhalt",
			ClearAllCache = "Lösche die gesamte Cache",
			ReaderOrientation = "Standardmäßige Reader Orientierung",
			DoubleTapReader = "Aktiviere doppeltes anklicken um zu vergrößern",
			ZoomReader = "Reader Skalierung",
			SwapXO = "Die Taste X durch O Ersetzen",
			ShowAuthor = "Entwickler",
			ShowVersion = "App Version",
			CheckUpdate = "Nach Updates Suchen",
			SkipFontLoading = "Überspringe das Laden der Schriftart",
			LatestVersion = "Neuste Version : ",
			PleaseWait = "Bitte Warten",
			FailedToUpdate = "Aktualisierung der Anwendung Fehlgeschlagen",
			NoConnection = "Verbindung Fehlgeschlagen",
			HideInOffline = "Zeige nur die heruntergeladene Kapitel in Offline Modus",
			UnzipingVPK = "Die VPK wird für die Installation ausgepackt",
			CurrentVersionIs = "Aktuelle Version der Anwendung:",
			Space = "Speicher Belegt",
			ReaderDirection = "Manga-Leserichtung",
			VersionIsUpToDate = "Sie Verwenden bereits die aktuellste Version",
			EU = "Europa",
			JP = "Japan",
			PressAgainToAccept = "Drücke die Taste nochmal, um zu akzeptieren",
			PressAgainToUpdate = "Drücke die Taste nochmal, um die Updates am .. durchzuführen:",
			Reader = "Reader",
			Controls = "Bedienungseinstellungen",
			Data = "Verwaltung der Daten",
			About = "Über die Anwendung",
			Catalogs = "Kataloge",
			Library = "Bibliothek",
			ChangeUI = "Personalisierung der Oberfläche",
			PreferredCatalogLanguage = "Bevorzugte Sprache",
			LibrarySorting = "Sortierung der Bibliothek",
			ChapterSorting = "Sortierung der Kapitel",
			RefreshLibAtStart = "Aktualisierung der Bibliothek bei Ausführung der Anwendung",
			Translators = "Vielen dank an die Übersetzer",
			ChangingPageButtons = "Knopf für das wechseln der Seite einstellen",
			LeftStickDeadZone = "L-Stick deadzone",
			LeftStickSensitivity = "Empfindlichkeit des L-Sticks",
			RightStickDeadZone = "R-Stick deadzone",
			RightStickSensitivity = "Empfindlichkeit des R-Sticks",
			ResetAllSettings = "Setze alle Einstellungen zurück",
			Other = "Andere",
			SilentDownloads = "Zeige die Download-Benachrichtigungen nicht an",
			Network = "Netzwerk",
			UseProxy = "Proxy Benuzen",
			WebServer = "Webserver",
			Servers = "Server",
			WebServerPort = "Webserver-Port",
			AutoStartWebServer = "Webserver beim Start starten",
			ServerStatus = "Serverstatus",
			ServersHelp = "Wie benutze ich das?",
			ServersHelpText = [[
HOW TO USE NOBORU FROM YOUR PC OR PHONE

With the web server you can see your Library, browse the catalogs
and download chapters to the Vita, and upload comics and PDFs.

1. Connect the Vita and your PC or phone to the same Wi-Fi network.
2. Turn on "Web server" on this screen.
3. Type this address in the browser:
   %s
4. Keep Noboru open and don't let the Vita go to sleep while you use it.
   Tip: turn off auto sleep in the Vita settings.
5. When you are done, turn the server off or close Noboru.

COMMON PROBLEMS
- The page doesn't load: check that both are on the same Wi-Fi, that
  Noboru is still open, that the Vita isn't asleep and that the address
  is typed right (with http:// and the number at the end).
- The address changed: the router gave the Vita a new IP. To keep it,
  reserve it in your router ("static DHCP" or "IP reservation").
- Auto start: when it is on, the server starts every time you open
  Noboru.

Up/Down: scroll     O: close
]],
			ServerConnections = "Verbindungen",
			ServerUploading = "Hochladen",
			ServerLastImport = "Letzter Import",
			PortInvalid = "Port muss zwischen 1024 und 65535 liegen",
			ServerOff = "Aus",
			ProxyIP = "IP Adresse",
			ProxyPort = "Port",
			UseProxyAuth = "Benutze proxy Authentifizierung",
			ProxyAuth = "login:kennwort",
			SkipCacheChapterChecking = "Überspringe die Prüfung der Cache und heruntergeladener Kapitel beim Laden",
			ConnectionTime = "Zeit für die Verbindungsdauer zum Server",
			InputValue = "Wert Eingeben",
			OpenInBrowser = "Öffne in Browser",
			SaveDataPath = "Speicherort für Daten",
			SetPageAsCover = "Setze die Seite als Cover",
			ResetCover = "Cover zurücksetzen",
			SupportDev = "Unterstütze dem Entwickler",
			PressEdgesToChangePage = "Wechsel Die Seite durch drücken auf die Ecken der Seite",
			DownloadImageToMemory = "Bild Herunterladen",
			AnimatedGif = "GIF Animieren (Experimental)",
			LoadSummary = "Zeige die Zusammenfassung der Manga",
		},
		SETTINGS_DESCRIPTION = {
			Servers = "Noboru per WLAN vom PC oder Handy nutzen",
			ServersHelp = "Kurzanleitung: Noboru vom PC oder Handy aus nutzen",
			WebServer = "Noboru im Browser auf PC oder Handy öffnen",
			WebServerPort = "Nur ändern, wenn die Adresse nicht funktioniert",
			AutoStartWebServer = "Webserver beim Start von Noboru einschalten",
			Library = "Einstellungen für das Follgen der Manga",
			Catalogs = "Sprache, NSFW Inhalt",
			Reader = "Leserichtung, Orientierung und Zoom",
			Network = "Verbindungsdauer, Proxy",
			Data = "Speichern, Cache, Einstellungen",
			AdvancedChaptersDeletion = "Lesen, Entfernen",
			DonatorsList = "Liste der Personen, die das Projekt unterstützt haben",
			Other = "Schriftart, Kapitelorientierung, Benachrichtigungen",
			Controls = "Tasten, Ändere die Seitentasten, Stick Einstellungen",
			About = "Version, Aktualisierung"
		},
		PAGINGCONTROLS = {
			["LR"] = "L und R Trigger",
			["DPAD"] = "Benutze DPad"
		},
		EXTRA = {
			["DownloadAll"] = "Alle Kapitel Herunterladen",
			["RemoveAll"] = "Entferne Alle Kapitel",
			["CancelAll"] = "Herunterladen der Kapitel abbrechen",
			["ClearBookmarks"] = "Lösche die Lesezeichen",
			["OpenMangaInBrowser"] = "Öffne die Manga im Browser"
		},
		THEME = {
			Dark = "Dunkel",
			Light = "Hell",
			Blue = "Blau",
			Crimson = "Purpur"
		},
		NSFW = {
			[true] = "Zeigen",
			[false] = "Verbergen"
		},
		YORN = {
			[true] = "Ja",
			[false] = "Nein"
		},
		PARSERS = {
			RUS = "Russisch",
			ENG = "Englisch",
			ESP = "Spanisch",
			PRT = "Portugiesisch",
			FRA = "Französisch",
			JAP = "Japanisch",
			DIF = "Andere",
			TUR = "Türkisch",
			ITA = "Italienisch",
			VIE = "Vietnamesisch",
			DEU = "Deutsch",
			BRA = "Brazilianisch",
			POL = "Polnisch",
			IDN = "Indonesisch",
			CHN = "Chinesisch",
			ROU = "Rumänisch",
			KOR = "Koreanisch",
			RAW = "RAW (Nicht Übersetzte Manga)"
		},
		WARNINGS = {
			NO_CHAPTERS = "Keine Kapitel"
		},
		READER = {
			PREPARING_PAGES = "Seiten werden Vorbereitet",
			LOADING_PAGE = "Seite wird Geladen",
			LOADING_SEGMENT = "Segment wird Geladen",
			Horizontal = "Horizontal",
			Vertical = "Vertikal",
			Smart = "Smart",
			Height = "Höhe",
			Width = "Breite",
			LEFT = "Rechts auf Links",
			RIGHT = "Links auf Rechts",
			DOWN = "Von Oben auf Unten",
			Default = "Standard"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "Zur Bibliothek Hinzufügen",
			REMOVE_FROM_LIBRARY = "Entferne von Bibliothek",
			PAGE = "Seite : ",
			CONTINUE = "Fortfahren",
			START = "Lesen Beginnen",
			DONE = "Fertig!",
			SUMMARY = "Zusammenfassung",
			SHRINK = "Verkleinern",
			EXPAND = "Mehr Anzeigen"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Öffne diese Adresse am PC oder Handy (gleiches WLAN):",
			ADDED_TO_LIBRARY = "Zu Bibliothek Hinzugefügt",
			REMOVED_FROM_LIBRARY = "Von Bibliothek Entfernt",
			SEARCHING = 'Suche nach "%s"',
			START_DOWNLOAD = "%s: %s\nwird Herunterladen",
			END_DOWNLOAD = "%s: %s\nerfolgreich Heruntergeladen!",
			CANCEL_DOWNLOAD = "%s: %s\ndownload wurde abgebrochen!",
			CHAPTER_REMOVE = "%s entfernt!",
			NET_PROBLEM = "Verbindungsproblem!",
			CHAPTERS_CLEARED = "Alle gespeicherten Kapitel wurden Entfernt!",
			LIBRARY_CLEARED = "Bibliothek gelöscht!",
			CACHE_CLEARED = "Cache wurde gelöscht!",
			DEVELOPER_THING = "Gebe der App ein Stern auf Github!",
			NEW_UPDATE_AVAILABLE = "Neue Aktualisierung Verfügbar",
			NO_SPACE_LEFT = "Der Speicher ist Voll!",
			REFRESH_COMPLETED = "Die Seite wurde Aktualisiert!",
			CATALOG_OFFLINE = "Katalog scheint offline, lädt evtl. nicht",
			IMPORT_COMPLETED = "Import wurde Abgeschlossen!",
			SETTINGS_RESET = "Einstellungen wurden Zurückgesetzt",
			BAD_IMAGE_FOUND = "Es wurde eine Fehlerhafte Bilddatei gefunden!",
			COVER_SET_COMPLETED = "Das Cover wurde aktualisiert!"
		},
		MODES = {
			Popular = "Populär",
			Latest = "Neuste",
			Search = "Suchen",
			Alphabet = "Alphabetisch",
			ByLetter = "Nach Buchstaben Sortieren",
			ByTag = "Nach Tag Sortieren"
		},
		PANEL = {
			BACK = "Zurück",
			MODE = "Modus",
			READ = "Lesen",
			--MODE_POPULAR = "Modus: Populär",
			--MODE_LATEST = "Modus: Neuste",
			--MODE_SEARCHING = 'Modus: Suche "%s"',
			JUMPTOPAGE = "Zu Seite wechseln",
			SEARCH = "Suche",
			SELECT = "Auswählen",
			CHOOSE = "Wählen",
			IMPORT = "Importieren",
			CHANGE_SECTION = "Abschnitt Ändern",
			UPDATE = "Aktualisieren",
			CANCEL = "Abbrechen",
			DELETE = "Löschen",
			FOLLOW = "Folgen",
			UNFOLLOW = "Entfolgen"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "Externes Speicher",
			DRIVE = "Laufwerk",
			FOLDER = "Ordner",
			GOBACK = "Zurück",
			FILE = "Datei",
			UNSUPFILE = "Datei wird nicht unterstützt"
		}
	},
	Japanese = {
		APP = {
			LIBRARY = "ライブラリー",
			CATALOGS = "カタログ",
			SETTINGS = "設定",
			DOWNLOAD = "ダウンロード中の本",
			IMPORT = "インポート",
			HISTORY = "履歴",
			SEARCH = "検索"
		},
		MESSAGE = {
			LOST_CONNECTION = "「接続が失われました\n\n接続を待機しています... \n \n（アプリケーションを最小化し、Wi-Fi設定に移動して[接続]を押します）\n\nXを押してすべてのダウンロードをキャンセルし、閉じます。",
			PRESS_TO_UPDATE = "Xを押して更新します\nOを押してキャンセルします。",
			NO_LIBRARY_MANGA = "漫画/コミックはありません。\n漫画/コミックを追加するには、\n[カタログ]メニューで漫画やコミックを見つけて、\n[ライブラリーに追加]を押します。",
			NO_HISTORY_MANGA = "漫画/コミックはありません。\nいつかここに表示されます",
			NO_CATALOG_MANGA = "マンガ/コミックはありません。\nサーバー、接続、またはパーサーのエラー",
			NO_DOWNLOADING_MANGA = "マンガ/コミックのダウンロードはありません。",
			NO_CATALOGS = "カタログがありません。\n三角形を押して、すべてのカタログが読み込まれるまで待ちます",
			THANK_YOU = "プロジェクトをサポートしていただきありがとうございます！",
		},
			SETTINGS = {
			Language = "言語",
			AdvancedChaptersDeletion = "高度な章の削除",
			DonatorsList = "寄付者リスト",
			ClearChapters = "保存したチャプターをすべて削除する",
			ShowNSFW = "NSFWカタログを表示する",
			ClearLibrary = "ライブラリーを削除",
			ClearCache = "フォローされていないマンガのキャッシュを削除する",
			ClearAllCache = "全てのキャッシュを削除する",
			ReaderOrientation = "デフォルトのリーダーの向き",
			DoubleTapReader = "ダブルタップでズームを有効にする",
			ZoomReader = "リーダーのスケーリング",
			SwapXO = "XボタンとOボタンを入れ替える",
			ShowAuthor = "開発者",
			ShowVersion = "現在のバージョン",
			CheckUpdate = "最新の更新をチェックする",
			SkipFontLoading = "フォントのロードを無視する",
			LatestVersion = "最新の更新 : ",
			PleaseWait = "しばらくお待ちください。",
			FailedToUpdate = "アプリの更新に失敗しました。もう一度やり直してください。",
			NoConnection = "接続がありません。",
			HideInOffline = "ダウンロードしたチャプターのみをオフラインモードで表示する",
			UnzipingVPK = "インストールするvpkを抽出",
			CurrentVersionIs = "現在のバージョンは次のとおりです",
			Space = "使用したメモリ",
			ReaderDirection = "漫画の読み方",
			VersionIsUpToDate = "お使いのバージョンは最新です。",
			EU = "ヨーロッパ",
			JP = "日本",
			PressAgainToAccept = "もう一度押すと受け入れます",
			PressAgainToUpdate = "もう一度押すと更新されます",
			Reader = "リーダー",
			Controls = "コントロールのセットアップ",
			Data = "データの設定",
			About = "プログラムについて",
			Catalogs = "カタログ",
			Library = "ライブラリー",
			ChangeUI = "テーマ",
			PreferredCatalogLanguage = "優先する言語",
			LibrarySorting = "ライブラリの並べ替え",
			ChapterSorting = "チャプターの並べ替え",
			RefreshLibAtStart = "起動時にライブラリを更新",
			Translators = "NOBORUを翻訳してくれた方に感謝します。",
			ChangingPageButtons = "ページ変更のボタンを変更",
			LeftStickDeadZone = "左スティックのデッドゾーンを変更",
			LeftStickSensitivity = "左スティックの感度",
			RightStickDeadZone = "右スティックのデッドゾーンを変更",
			RightStickSensitivity = "右スティックの感度",
			ResetAllSettings = "全ての設定をリセット",
			Other = "その他",
			SilentDownloads = "ダウンロード通知を表示しない",
			Network = "ネットワーク",
			UseProxy = "プロキシを使用",
			WebServer = "Webサーバー",
			Servers = "サーバー",
			WebServerPort = "Webサーバーのポート",
			AutoStartWebServer = "起動時にWebサーバーを開始",
			ServerStatus = "サーバーの状態",
			ServersHelp = "How do I use this?",
			ServersHelpText = [[
HOW TO USE NOBORU FROM YOUR PC OR PHONE

With the web server you can see your Library, browse the catalogs
and download chapters to the Vita, and upload comics and PDFs.

1. Connect the Vita and your PC or phone to the same Wi-Fi network.
2. Turn on "Web server" on this screen.
3. Type this address in the browser:
   %s
4. Keep Noboru open and don't let the Vita go to sleep while you use it.
   Tip: turn off auto sleep in the Vita settings.
5. When you are done, turn the server off or close Noboru.

COMMON PROBLEMS
- The page doesn't load: check that both are on the same Wi-Fi, that
  Noboru is still open, that the Vita isn't asleep and that the address
  is typed right (with http:// and the number at the end).
- The address changed: the router gave the Vita a new IP. To keep it,
  reserve it in your router ("static DHCP" or "IP reservation").
- Auto start: when it is on, the server starts every time you open
  Noboru.

Up/Down: scroll     O: close
]],
			ServerConnections = "接続数",
			ServerUploading = "アップロード中",
			ServerLastImport = "最後のインポート",
			PortInvalid = "ポートは1024から65535の間にしてください",
			ServerOff = "オフ",
			ProxyIP = "IPアドレス",
			ProxyPort = "ポート",
			UseProxyAuth = "プロキシ認証を使用",
			ProxyAuth = "ログインパスワード",
			SkipCacheChapterChecking = "ロード中にキャッシュと保存されたチャプターのチェックをスキップ",
			ConnectionTime = "サーバーの接続時間",
			InputValue = "入力値",
			OpenInBrowser = "ブラウザーを開く",
			SaveDataPath = "データパスを保存",
			SetPageAsCover = "ページを表紙に設定",
			ResetCover = "表紙をリセット",
			SupportDev = "開発者をサポートする(Paypalでサポート出来ます!)",
			PressEdgesToChangePage = "ページの端を押してページを変更",
			DownloadImageToMemory = "画像をダウンロード",
			AnimatedGif = "アニメーションGIF（実験的）",
			LoadSummary = "漫画の概要を表示する",
		},
	SETTINGS_DESCRIPTION = {
			Servers = "Use Noboru from your PC or phone over Wi-Fi",
			ServersHelp = "Quick guide to using Noboru from your PC or phone",
			WebServer = "Open Noboru in your PC or phone browser",
			WebServerPort = "Change it only if the address doesn't work",
			AutoStartWebServer = "Turn the web server on automatically when Noboru opens",
			Library = "マンガ追跡の設定",
			Catalogs = "言語、NSFWコンテンツ",
			Reader = "方向、向き、ズームの設定",
			Network = "接続タイムアウト、プロキシ",
			Data = "保存、キャッシュの設定",
			AdvancedChaptersDeletion = "読んで、削除する",
			DonatorsList = "プロジェクトをサポートした人のリスト",
			Other = "フォントの読み込み、チャプターの並べ替え、通知",
			Controls = "キータイプ、ページボタンの変更、スティックの設定",
			About = "バージョン,、アップデート"
		},
		PAGINGCONTROLS = {
			["LR"] = "LおよびRトリガー",
			["DPAD"] = "DPadの使用"
		},
		EXTRA = {
			["DownloadAll"] = "全てのチャプターをダウンロード",
			["RemoveAll"] = "全てのチャプターを削除",
			["CancelAll"] = "ダウンロード中のチャプターをキャンセル",
			["ClearBookmarks"] = "ブックマークを削除",
			["OpenMangaInBrowser"] = "ブラウザーで漫画を開く"
		},
		THEME = {
			Dark = "ダークテーマ",
			Light = "ライトテーマ",
			Blue = "ブルーテーマ",
			Crimson = "真紅テーマ"
		},
		NSFW = {
			[true] = "表示する",
			[false] = "表示しない"
		},
		YORN = {
			[true] = "はい",
			[false] = "いいえ"
		},
		PARSERS = {
			RUS = "ロシア語",
			ENG = "英語",
			ESP = "スペイン語",
			PRT = "ポルトガル語",
			FRA = "フランス語",
			JAP = "日本語",
			DIF = "異なった",
			TUR = "トルコ語",
			ITA = "イタリア語",
			VIE = "ベトナム語",
			DEU = "ドイツ語",
			BRA = "ブラジル語",
			POL = "ポーランド語",
			IDN = "インドネシア語",
			CHN = "中国語",
			ROU = "ルーマニア語",
			KOR = "韓国語",
			RAW = "未翻訳漫画"
		},
		WARNINGS = {
			NO_CHAPTERS = "チャプターはありません"
		},
		READER = {
			PREPARING_PAGES = "ページの準備",
			LOADING_PAGE = "ページをロード中...",
			LOADING_SEGMENT = "セグメントの読み込み",
			Horizontal = "水平",
			Vertical = "垂直",
			Smart = "スマート",
			Height = "高さ",
			Width = "横幅",
			LEFT = "右から左",
			RIGHT = "左から右",
			DOWN = "上から下",
			Default = "デフォルト"
		},
		DETAILS = {
			ADD_TO_LIBRARY = "ライブラリーに追加",
			REMOVE_FROM_LIBRARY = "ライブラリーから削除",
			PAGE = "ページ : ",
			CONTINUE = "途中",
			START = "読書中",
			DONE = "完了!",
			SUMMARY = "概要",
			SHRINK = "縮める",
			EXPAND = "続きを読む"
		},
		NOTIFICATIONS = {
			WEB_SERVER_OPEN = "Open this address on your PC or phone (same Wi-Fi):",
			ADDED_TO_LIBRARY = "ライブラリーに追加",
			REMOVED_FROM_LIBRARY = "ライブラリーから削除",
			SEARCHING = '"％sを検索"',
			START_DOWNLOAD = "%s：%s\nダウンロードが開始されました！",
			END_DOWNLOAD = "%s: %s\nダウンロードに成功しました！",
			CANCEL_DOWNLOAD = "%s: %s\nダウンロードはキャンセルされました！",
			CHAPTER_REMOVE = "%s 削除されました！",
			NET_PROBLEM = "接続に問題があります！",
			CHAPTERS_CLEARED = "保存されたチャプターはすべてクリアされます！",
			LIBRARY_CLEARED = "ライブラリーがクリアされました！",
			CACHE_CLEARED = "キャッシュがクリアされました！",
			DEVELOPER_THING = "Githubのスターアプリ！",
			NEW_UPDATE_AVAILABLE = "新しいアップデートが利用可能です！",
			NO_SPACE_LEFT = "スペースが残っていません",
			REFRESH_COMPLETED = "更新が完了しました！",
			CATALOG_OFFLINE = "Catalog seems offline, it may not load",
			IMPORT_COMPLETED = "インポートが完了しました！",
			SETTINGS_RESET = "設定がリセットされました",
			BAD_IMAGE_FOUND = "悪い画像が見つかりました！",
			COVER_SET_COMPLETED = "表紙を更新しました！"
		},
		MODES = {
			Popular = "人気順",
			Latest = "最新",
			Search = "検索",
			Alphabet = "アルファベット順",
			ByLetter = "手紙で",
			ByTag = "タグ別"
		},
		PANEL = {
			BACK = "戻る",
			MODE = "モード",
			READ = "読む",
			--MODE_POPULAR = "モード：人気",
			--MODE_LATEST = "モード：最新",
			--MODE_SEARCHING = "モード：「％s」を検索"',
			JUMPTOPAGE = "ページを変更",
			SEARCH = "検索",
			SELECT = "選択",
			CHOOSE = "選ぶ",
			IMPORT = "インポート",
			CHANGE_SECTION = "セクションを変更",
			UPDATE = "更新",
			CANCEL = "キャンセル",
			DELETE = "削除",
			FOLLOW = "フォロー",
			UNFOLLOW = "フォロー解除"
		},
		IMPORT = {
			EXTERNAL_MEMORY = "外部メモリー",
			DRIVE = "ドライブ",
			FOLDER = "フォルダー",
			GOBACK = "戻る",
			FILE = "ファイル",
			UNSUPFILE = "このファイル形式はサポートされていません。"
		}
	},
}
LanguageNames = {
	Russian = {
		Russian = "Русский",
		English = "Английский",
		Turkish = "Турецкий",
		Spanish = "Испанский",
		Vietnamese = "Вьетнамский",
		French = "Французский",
		Italian = "Итальянский",
		PortugueseBR = "Бразильский португальский",
		SimplifiedChinese = "Упрощенный китайский",
		TraditionalChinese = "Традиционный китайский",
		Romanian = "Румынский",
		Polish = "Польский",
		German = "Немецкий",
		Japanese = "Японский",
		Default = "Системный"
	},
	English = {
		Russian = "Russian",
		English = "English",
		Turkish = "Turkish",
		Spanish = "Spanish",
		Vietnamese = "Vietnamese",
		French = "French",
		Italian = "Italian",
		PortugueseBR = "Brazilian portuguese",
		SimplifiedChinese = "Simplified Chinese",
		TraditionalChinese = "Traditional Chinese",
		Romanian = "Romanian",
		Polish = "Polish",
		German = "German",
		Japanese = "Japanese",
		Default = "System"
	},
	Turkish = {
		Russian = "Rusça",
		English = "İngilizce",
		Turkish = "Türkçe",
		Spanish = "İspanyolca",
		Vietnamese = "Vietnam Dili",
		French = "Fransızca",
		Italian = "İtalyanca",
		PortugueseBR = "Brezilya Portekizcesi",
		SimplifiedChinese = "Basitleştirilmiş Çince",
		TraditionalChinese = "Geleneksel Çince",
		Romanian = "Romence",
		Polish = "Lehçe",
		German = "Alman Dili",
		Japanese = "Japonca",
		Default = "Sistem Dili"
	},
	Spanish = {
		Russian = "Ruso",
		English = "Ingles",
		Turkish = "Turco",
		Spanish = "Español",
		Vietnamese = "Vietnamita",
		French = "Francés",
		Italian = "Italiano",
		PortugueseBR = "Portugués Brasileño",
		SimplifiedChinese = "Chino Simplificado",
		TraditionalChinese = "Chino Tradicional",
		Polish = "Polaco",
		Romanian = "Rumano",
		German = "Almanca",
		Japanese = "Japonés",
		Default = "Sistema"
	},
	Vietnamese = {
		Russian = "Tiếng Nga",
		English = "Tiếng Anh",
		Turkish = "Thổ Nhĩ Kỳ",
		Spanish = "Tiếng Tây Ban Nha",
		Italian = "Italia",
		French = "PhápF",
		Vietnamese = "Tiếng Việt",
		PortugueseBR = "Tiếng Bồ Đào Nha của người brazi",
		SimplifiedChinese = "Tiếng Trung Giản Thể",
		TraditionalChinese = "Truyền Thống Trung Quốc",
		Romanian = "Tiếng Rumani",
		Polish = "Tiếng ba lan",
		German = "Tiếng Đức",
		Japanese = "Tiếng Nhật",
		Default = "Hệ thống"
	},
	Italian = {
		Russian = "Russo",
		English = "Inglese",
		Turkish = "Turco",
		Spanish = "Spagnolo",
		Italian = "Italiano",
		French = "Francese",
		Vietnamese = "Vietnamese",
		PortugueseBR = "Portoghese Brasiliano",
		SimplifiedChinese = "Cinese Semplificato",
		TraditionalChinese = "Cinese Tradizionale",
		Romanian = "Rumeno",
		Polski = "Polacco",
		German = "Tedesco",
		Japanese = "Giapponese",
		Default = "Sistema"
	},
	French = {
		Russian = "Russe",
		English = "Anglais",
		Turkish = "Turque",
		Spanish = "Espagnol",
		Italian = "Italien",
		French = "Français",
		Vietnamese = "Vietnamien",
		PortugueseBR = "Portugais brésilien",
		SimplifiedChinese = "Chinois simplifié",
		TraditionalChinese = "Chinois traditionnel",
		Romanian = "Roumaine",
		Polski = "Polonaise",
		German = "Allemand",
		Japanese = "Japonais",
		Default = "Système"
	},
	PortugueseBR = {
		Russian = "Russo",
		English = "Inglês",
		Turkish = "Turco",
		Spanish = "Espanhol",
		Italian = "Italiano",
		French = "Francês",
		Vietnamese = "Vietnamita",
		PortugueseBR = "Português Brasileiro",
		SimplifiedChinese = "Chinês Simplificado",
		TraditionalChinese = "Chinês Tradicional",
		Romanian = "Romeno",
		Polish = "Polonesa",
		German = "Alemão",
		Japanese = "Japonês",
		Default = "Sistema"
	},
	SimplifiedChinese = {
		Russian = "俄语",
		English = "英语",
		Turkish = "土耳其语",
		Spanish = "西班牙语",
		Vietnamese = "越南语",
		French = "法语",
		Italian = "意大利语",
		PortugueseBR = "巴西葡萄牙语",
		SimplifiedChinese = "简体中文",
		TraditionalChinese = "繁体中文",
		Romanian = "罗马尼亚",
		Polish = "波兰语",
		German = "德语",
		Japanese = "日本人",
		Default = "默认"
	},
	TraditionalChinese = {
		Russian = "俄語",
		English = "英語",
		Turkish = "土耳其語",
		Spanish = "西班牙語",
		Vietnamese = "越南語",
		French = "法語",
		Italian = "意大利語",
		PortugueseBR = "巴西葡萄牙語",
		SimplifiedChinese = "簡體中文",
		TraditionalChinese = "繁體中文",
		Romanian = "羅馬尼亞",
		Polski = "波蘭語",
		German = "德語",
		Japanese = "日本人",
		Default = "默認"
	},
	Romanian = {
		Russian = "Rusă",
		English = "Engleză",
		Turkish = "Turcă",
		Spanish = "Spaniolă",
		Vietnamese = "Vietnameză",
		French = "Franceză",
		Italian = "Italiană",
		PortugueseBR = "Portugheză braziliană",
		SimplifiedChinese = "Chineză simplificată",
		TraditionalChinese = "Chineză tradițională",
		Romanian = "Română",
		Polish = "Poloneza",
		German = "Germana",
		Japanese = "Japonez",
		Default = "Limba sistemului"
	},
	Polish = {
		Russian = "Rosyjski",
		English = "Angielski",
		Turkish = "Turecki",
		Spanish = "Hiszpański",
		Vietnamese = "Wietnamski",
		French = "Francuski",
		Italian = "Włoski",
		PortugueseBR = "Brazylijski portugalski",
		SimplifiedChinese = "Chiński uproszczony",
		TraditionalChinese = "Chiński tradycyjny",
		Romanian = "Rumuński",
		Polish = "Polski",
		German = "Niemiecki",
		Japanese = "Język japoński",
		Default = "Systemowy"
	},
	German = {
		Russian = "Russisch",
		English = "Englisch",
		Turkish = "Türkisch",
		Spanish = "Spanisch",
		Vietnamese = "Vietnamesisch",
		French = "Französisch",
		Italian = "Italienisch",
		PortugueseBR = "Brasilianisches Portugiesisch",
		SimplifiedChinese = "Vereinfachtes Chinesisch",
		TraditionalChinese = "Traditionelles Chinesisch",
		Romanian = "Rumänisch",
		Polish = "Polnisch",
		German = "Deutsch",
		Japanese = "Japanisch",
		Default = "Systemsprache"
	},
	Japanese = {
			Russian = "ロシア語",
			English = "英語",
			Turkish = "トルコ語",
			Spanish = "スペイン語",
			Vietnamese = "ベトナム語",
			French = "フランス語",
			Italian = "イタリア語",
			PortugueseBR = "ブラジルポルトガル語",
			SimplifiedChinese = "中国語(簡体字)",
			TraditionalChinese = "中国語(繁体字)",
			Romanian = "ルーマニア語",
			Polish = "ポーランド語",
			German = "ドイツ語",
			Japanese = "日本語",
			Default = "デフォルト"
		},
}
local language_now = System.getLanguage()
if language_now == 8 then
	Language.Default = Language.Russian
	LanguageNames.Default = LanguageNames.Russian
elseif language_now == 3 then
	Language.Default = Language.Spanish
	LanguageNames.Default = LanguageNames.Spanish
elseif language_now == 19 then
	Language.Default = Language.Turkish
	LanguageNames.Default = LanguageNames.Turkish
elseif language_now == 5 then
	Language.Default = Language.Italian
	LanguageNames.Default = LanguageNames.Italian
elseif language_now == 2 then
	Language.Default = Language.French
	LanguageNames.Default = LanguageNames.French
elseif language_now == 17 then
	Language.Default = Language.PortugueseBR
	LanguageNames.Default = LanguageNames.PortugueseBR
elseif language_now == 11 then
	Language.Default = Language.SimplifiedChinese
	LanguageNames.Default = LanguageNames.SimplifiedChinese
elseif language_now == 10 then
	Language.Default = Language.TraditionalChinese
	LanguageNames.Default = LanguageNames.TraditionalChinese
elseif language_now == 16 then
	Language.Default = Language.Polish
	LanguageNames.Default = LanguageNames.Polish
elseif language_now == 4 then
	Language.Default = Language.German
	LanguageNames.Default = LanguageNames.German
elseif language_now == 0 then
	Language.Default = Language.Japanese
	LanguageNames.Default = LanguageNames.Japanese
else
	Language.Default = Language.English
	LanguageNames.Default = LanguageNames.English
end
local langs = {}
for k, _ in pairs(Language) do
	langs[#langs + 1] = k
end
function GetLanguages()
	return langs
end
