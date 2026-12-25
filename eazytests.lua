--[[
    Eazy UI v0.9.97
    Open-source Roblox GUI library with minimal dependencies.
    Join our discord!: https://discord.gg/9VE4PXFDSg
]]

local EZ = {}
EZ.Version = "0.9.97"
local EZ_Destroyed = false

local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local TextService = game:GetService("TextService")

local function EZ_C(r, g, b) return Color3.fromRGB(r, g, b) end

local EZ_Brand = {
    Font = Enum.Font.GothamBold,
    FontBody = Enum.Font.Gotham,
    FontMedium = Enum.Font.GothamMedium,
    FontSidebar = Enum.Font.BuilderSansMedium,
    FontMono = Enum.Font.Code,
}

local EZ_Locale = {
    Search = "Search...", SearchTab = "Search this tab...", SearchAll = "Search all tabs...", SearchEmpty = "No results found.",
    SearchScopeTab = "Tab", SearchScopeAll = "All",
    Navigation = "NAVIGATION", ControlPanel = "CONTROL PANEL",
    AllTabs = "All tabs", SearchTabs = "Search tabs...", NoTabs = "No tabs found.",
    Language = "Language", LanguageDesc = "Change the language of Eazy UI",
    InputPlaceholder = "Type here...", LogoutMessage = "Logged out. Restart to re-enter key.",
    ConfigUnregistered = "%d saved field(s) were not registered and were kept.",
    Loading = "Loading",
    PleaseWait = "Please wait...",
    JoinDiscord = "Join our Discord",
    DiscordSubtitle = "Get updates, support and exclusive features.\nCopy the invite link below to join.",
    EnterKey = "Enter Key",
    EnterKeySubtitle = "Enter your access key to continue",
    EnterKeyPlaceholder = "Enter key here...",
    Submit = "Submit",
    Cancel = "Cancel",
    Validating = "Validating...",
    InvalidKey = "Invalid key. Please try again.",
    AccessDenied = "Access denied.",
    Copied = "Copied!",
    CopyLink = "Copy Link",
    Skip = "Skip",
    None = "None",
    Configuration = "Configuration", Appearance = "Appearance",
    AutoSave = "Auto-Save", AutoSaveDesc = "Save settings automatically when changed",
    ConfigName = "Config Name", ConfigNameDesc = "Name used when saving a new config",
    SaveConfig = "Save Config", SaveConfigDesc = "Save current settings, theme and binds",
    SavedConfigs = "Saved Configs", SavedConfigsDesc = "Pick a saved config to load or delete",
    LoadConfig = "Load Config", LoadConfigDesc = "Load the selected config",
    SetAutoload = "Set Autoload Config", SetAutoloadDesc = "Loads the selected config on startup",
    ClearAutoload = "Clear Autoload", ClearAutoloadDesc = "Back to loading default",
    DeleteConfig = "Delete Config", DeleteConfigDesc = "Delete the selected config",
    ResetDefaults = "Reset to Defaults", ResetDefaultsDesc = "Reset and save the default settings",
    MinimizeKey = "Minimize Key", MinimizeKeyDesc = "Key to hide/show the hub",
    MinimizeMode = "Minimize Mode", MinimizeModeDesc = "How the window hides when minimized",
    Transparency = "Window Transparency", TransparencyDesc = "Adjust UI transparency (0-90%)",
    Theme = "Theme", ThemeDesc = "Change the UI theme",
    Scale = "Interface Scale", ScaleDesc = "Adjust the size of the interface",
    AccentColor = "Accent Color", AccentColorDesc = "Choose a custom highlight color",
    ResetAccent = "Reset Accent Color", ResetAccentDesc = "Restore the current theme's accent color",
    ReducedMotion = "Reduce Animations", ReducedMotionDesc = "Use shorter, subtler transitions",
    ConfirmDelete = "Delete config '%s'? This cannot be undone.",
    ConfirmReset = "Restore the defaults for '%s'?", Confirm = "Confirm",
    Save = "Save", Load = "Load", Set = "Set", Clear = "Clear", Delete = "Delete", Reset = "Reset",
    ConfigSaved = "Config '%s' saved.", ConfigLoaded = "Config '%s' loaded.",
    ConfigDeleted = "Config '%s' deleted.", ConfigReset = "Defaults restored and saved.",
    ConfigFailed = "Config operation failed: %s", AutoloadSet = "Autoload set to '%s'.",
    ConfigSavedAutoloadFailed = "Config '%s' was saved, but autoload failed: %s",
    ConfigDeletedAutoloadFailed = "Config deleted, but autoload could not be reset: %s",
    LegacyConfigManual = "Legacy file must be removed manually: %s",
    KeyChanged = "Minimize key set to %s", ThemeChanged = "Switched to %s theme",
    KeyTimeout = "Timeout validating key.",
}

local EZ_DefaultLocale = table.clone(EZ_Locale)
local EZ_LocaleListeners = {}
local EZ_CurrentLanguage = "en"
local EZ_Languages = {
    en = {},
    ["pt-BR"] = {
        Search = "Buscar...", SearchTab = "Buscar nesta aba...", SearchAll = "Buscar em todas as abas...", SearchEmpty = "Nenhum resultado encontrado.",
        SearchScopeTab = "Aba", SearchScopeAll = "Todas",
        Navigation = "NAVEGAÇÃO", ControlPanel = "PAINEL DE CONTROLE",
        AllTabs = "Todas as abas", SearchTabs = "Buscar abas...", NoTabs = "Nenhuma aba encontrada.",
        Language = "Idioma", LanguageDesc = "Mudar o idioma da Eazy UI", InputPlaceholder = "Digite aqui...",
        LogoutMessage = "Sessão encerrada. Reinicie para inserir a chave novamente.",
        ConfigUnregistered = "%d campo(s) salvo(s) ainda não foram registrados e foram mantidos.",
        Loading = "Carregando", PleaseWait = "Aguarde...", JoinDiscord = "Entre no nosso Discord",
        DiscordSubtitle = "Receba novidades, suporte e recursos exclusivos.\nCopie o link abaixo para entrar.",
        EnterKey = "Digite a chave", EnterKeySubtitle = "Digite sua chave de acesso para continuar",
        EnterKeyPlaceholder = "Digite a chave aqui...", Submit = "Enviar", Cancel = "Cancelar",
        Validating = "Validando...", InvalidKey = "Chave inválida. Tente novamente.", AccessDenied = "Acesso negado.",
        Copied = "Copiado!", CopyLink = "Copiar link", Skip = "Pular", None = "Nenhum",
        Configuration = "Configurações", Appearance = "Aparência",
        AutoSave = "Salvamento automático", AutoSaveDesc = "Salvar configurações automaticamente ao alterar",
        ConfigName = "Nome da configuração", ConfigNameDesc = "Nome usado ao salvar uma configuração",
        SaveConfig = "Salvar configuração", SaveConfigDesc = "Salvar opções, tema e atalhos",
        SavedConfigs = "Configurações salvas", SavedConfigsDesc = "Escolha uma configuração para carregar ou excluir",
        LoadConfig = "Carregar configuração", LoadConfigDesc = "Carregar a configuração selecionada",
        SetAutoload = "Definir carregamento automático", SetAutoloadDesc = "Carregar a configuração selecionada ao iniciar",
        ClearAutoload = "Limpar carregamento automático", ClearAutoloadDesc = "Voltar a carregar a configuração padrão",
        DeleteConfig = "Excluir configuração", DeleteConfigDesc = "Excluir a configuração selecionada",
        ResetDefaults = "Restaurar padrões", ResetDefaultsDesc = "Restaurar e salvar as configurações padrão",
        MinimizeKey = "Tecla para minimizar", MinimizeKeyDesc = "Tecla para ocultar ou mostrar a interface",
        MinimizeMode = "Modo de minimizar", MinimizeModeDesc = "Como a janela fica ao minimizar",
        Transparency = "Transparência da janela", TransparencyDesc = "Ajustar transparência da interface (0-90%)",
        Theme = "Tema", ThemeDesc = "Mudar o tema da interface",
        Scale = "Escala da interface", ScaleDesc = "Ajustar o tamanho da interface",
        AccentColor = "Cor de destaque", AccentColorDesc = "Escolher uma cor para os detalhes",
        ResetAccent = "Restaurar cor de destaque", ResetAccentDesc = "Voltar à cor do tema atual",
        ReducedMotion = "Reduzir animações", ReducedMotionDesc = "Usar transições mais rápidas e discretas",
        ConfirmDelete = "Excluir a configuração '%s'? Essa ação não pode ser desfeita.",
        ConfirmReset = "Restaurar os padrões de '%s'?", Confirm = "Confirmar",
        Save = "Salvar", Load = "Carregar", Set = "Definir", Clear = "Limpar", Delete = "Excluir", Reset = "Restaurar",
        ConfigSaved = "Configuração '%s' salva.", ConfigLoaded = "Configuração '%s' carregada.",
        ConfigDeleted = "Configuração '%s' excluída.", ConfigReset = "Padrões restaurados e salvos.",
        ConfigFailed = "Falha na configuração: %s", AutoloadSet = "Carregamento automático definido para '%s'.",
        ConfigSavedAutoloadFailed = "Configuração '%s' salva, mas houve falha no carregamento automático: %s",
        ConfigDeletedAutoloadFailed = "Configuração excluída, mas não foi possível redefinir o carregamento automático: %s",
        LegacyConfigManual = "O arquivo antigo deve ser removido manualmente: %s",
        KeyChanged = "Tecla para minimizar definida como %s", ThemeChanged = "Tema alterado para %s",
        KeyTimeout = "Tempo esgotado ao validar a chave.",
    },
    es = {
        Search = "Buscar...", SearchTab = "Buscar en esta pestaña...", SearchAll = "Buscar en todas las pestañas...", SearchEmpty = "No se encontraron resultados.",
        SearchScopeTab = "Esta", SearchScopeAll = "Todas",
        Navigation = "NAVEGACIÓN", ControlPanel = "PANEL DE CONTROL",
        AllTabs = "Todas las pestañas", SearchTabs = "Buscar pestañas...", NoTabs = "No se encontraron pestañas.",
        Language = "Idioma", LanguageDesc = "Cambiar el idioma de Eazy UI", InputPlaceholder = "Escribe aquí...",
        LogoutMessage = "Sesión cerrada. Reinicia para introducir la clave de nuevo.",
        ConfigUnregistered = "%d campo(s) guardado(s) no estaban registrados y se conservaron.",
        Loading = "Cargando", PleaseWait = "Espera...", JoinDiscord = "Únete a nuestro Discord",
        DiscordSubtitle = "Recibe novedades, soporte y funciones exclusivas.\nCopia el enlace para unirte.",
        EnterKey = "Introduce la clave", EnterKeySubtitle = "Introduce tu clave de acceso para continuar",
        EnterKeyPlaceholder = "Escribe la clave aquí...", Submit = "Enviar", Cancel = "Cancelar",
        Validating = "Validando...", InvalidKey = "Clave inválida. Inténtalo de nuevo.", AccessDenied = "Acceso denegado.",
        Copied = "¡Copiado!", CopyLink = "Copiar enlace", Skip = "Omitir", None = "Ninguno",
        Configuration = "Configuración", Appearance = "Apariencia",
        AutoSave = "Guardado automático", AutoSaveDesc = "Guardar ajustes automáticamente al cambiarlos",
        ConfigName = "Nombre de configuración", ConfigNameDesc = "Nombre para guardar una configuración",
        SaveConfig = "Guardar configuración", SaveConfigDesc = "Guardar ajustes, tema y atajos",
        SavedConfigs = "Configuraciones guardadas", SavedConfigsDesc = "Elige una configuración para cargar o eliminar",
        LoadConfig = "Cargar configuración", LoadConfigDesc = "Cargar la configuración seleccionada",
        SetAutoload = "Definir carga automática", SetAutoloadDesc = "Cargar la configuración seleccionada al iniciar",
        ClearAutoload = "Limpiar carga automática", ClearAutoloadDesc = "Volver a cargar la configuración predeterminada",
        DeleteConfig = "Eliminar configuración", DeleteConfigDesc = "Eliminar la configuración seleccionada",
        ResetDefaults = "Restaurar valores", ResetDefaultsDesc = "Restaurar y guardar los valores predeterminados",
        MinimizeKey = "Tecla para minimizar", MinimizeKeyDesc = "Tecla para ocultar o mostrar la interfaz",
        MinimizeMode = "Modo de minimizar", MinimizeModeDesc = "Cómo se oculta la ventana al minimizar",
        Transparency = "Transparencia de ventana", TransparencyDesc = "Ajustar la transparencia (0-90%)",
        Theme = "Tema", ThemeDesc = "Cambiar el tema de la interfaz",
        Scale = "Escala de la interfaz", ScaleDesc = "Ajustar el tamaño de la interfaz",
        AccentColor = "Color de acento", AccentColorDesc = "Elegir un color para los detalles",
        ResetAccent = "Restaurar color de acento", ResetAccentDesc = "Volver al color del tema actual",
        ReducedMotion = "Reducir animaciones", ReducedMotionDesc = "Usar transiciones más rápidas y discretas",
        ConfirmDelete = "¿Eliminar la configuración '%s'? Esta acción no se puede deshacer.",
        ConfirmReset = "¿Restaurar los valores de '%s'?", Confirm = "Confirmar",
        Save = "Guardar", Load = "Cargar", Set = "Definir", Clear = "Limpiar", Delete = "Eliminar", Reset = "Restaurar",
        ConfigSaved = "Configuración '%s' guardada.", ConfigLoaded = "Configuración '%s' cargada.",
        ConfigDeleted = "Configuración '%s' eliminada.", ConfigReset = "Valores restaurados y guardados.",
        ConfigFailed = "Error de configuración: %s", AutoloadSet = "Carga automática definida para '%s'.",
        ConfigSavedAutoloadFailed = "Configuración '%s' guardada, pero falló la carga automática: %s",
        ConfigDeletedAutoloadFailed = "Configuración eliminada, pero no se pudo restablecer la carga automática: %s",
        LegacyConfigManual = "El archivo antiguo debe eliminarse manualmente: %s",
        KeyChanged = "Tecla para minimizar: %s", ThemeChanged = "Tema cambiado a %s",
        KeyTimeout = "Se agotó el tiempo para validar la clave.",
    },
}
local EZ_LanguageNames = { en = "English", ["pt-BR"] = "Português (Brasil)", es = "Español" }
local EZ_LanguageCodes = { ["English"] = "en", ["Português (Brasil)"] = "pt-BR", ["Español"] = "es" }
local EZ_TextPresets = {
    en = {},
    ["pt-BR"] = {
        ["Tab"] = "Aba", ["Button"] = "Botão", ["Run"] = "Executar", ["Toggle"] = "Alternar",
        ["Slider"] = "Controle", ["Range"] = "Intervalo", ["Dropdown"] = "Lista", ["Input"] = "Entrada",
        ["Text Area"] = "Área de texto", ["Progress"] = "Progresso", ["Color"] = "Cor", ["Keybind"] = "Atalho",
        ["Fade"] = "Desvanecer", ["Shrink"] = "Encolher", ["Default"] = "Padrão", ["Purple"] = "Roxo", ["None"] = "Nenhum",
        ["Main"] = "Principal", ["Settings"] = "Configurações", ["General"] = "Geral", ["Home"] = "Início",
        ["About"] = "Sobre", ["Information"] = "Informações", ["Community"] = "Comunidade", ["Objective"] = "Objetivo",
        ["Local & Security"] = "Local e segurança", ["Version Info"] = "Informações da versão",
        ["Join Discord"] = "Entrar no Discord", ["Copy Link"] = "Copiar link", ["Copy link"] = "Copiar link",
        ["Player"] = "Jogador", ["Movement"] = "Movimentação", ["Combat"] = "Combate", ["Misc"] = "Diversos",
        ["Teleport"] = "Teletransporte", ["Credits"] = "Créditos",
        ["Auto Farm"] = "Coleta automática", ["Config"] = "Configuração", ["Status"] = "Estado",
        ["Invalid config name"] = "Nome de configuração inválido", ["Filesystem is unavailable"] = "Sistema de arquivos indisponível",
        ["Config not found"] = "Configuração não encontrada", ["Config not found or invalid"] = "Configuração não encontrada ou inválida",
        ["Window is applying a config or destroyed"] = "A janela está aplicando uma configuração ou foi destruída", ["unknown error"] = "erro desconhecido",

        ["A new message every interval. Hatches/min counts eggs opened; Pets/min counts pets received (x8 with OctoHatch). Secret pets post their own message to this same webhook, as soon as they hatch."] = "Uma nova mensagem a cada intervalo. Ovos/min conta os ovos chocados; Pets/min conta os pets recebidos (x8 com OctoHatch). Pets secretos enviam uma mensagem própria para este mesmo webhook assim que eclodem.",
        ["A personal project for Piggy.\nFocused on efficient item collection and survival automation."] = "Um projeto pessoal para Piggy.\nFocado na coleta eficiente de itens e na automação de sobrevivência.",
        ["Agility"] = "Agilidade",
        ["Agility gained: 0"] = "Agilidade obtida: 0",
        ["Auto Parry, ESP and automation for Blade Ball."] = "Aparo automático, ESP e automação para Blade Ball.",
        ["Auto swing, auto upgrade, visual tools and server utilities. Everything runs locally on your executor and can be unloaded at any time."] = "Ataque automático, melhorias automáticas, ferramentas visuais e utilitários do servidor. Tudo é executado localmente no seu executor e pode ser removido a qualquer momento.",
        ["Blade Ball Hub"] = "Hub de Blade Ball",
        ["Casual, lightweight utility for [FPS] Flick, focused on quality of life without breaking the game experience."] = "Utilitário casual e leve para [FPS] Flick, focado em melhorar a experiência sem prejudicar a jogabilidade.",
        ["Collecting data..."] = "Coletando dados...",
        ["Combat, visuals, movement and quality-of-life tools for Prison Life."] = "Combate, recursos visuais, movimentação e melhorias de qualidade de vida para Prison Life.",
        ["Curve"] = "Curva",
        ["Developer"] = "Desenvolvedor",
        ["Development"] = "Desenvolvimento",
        ["Dribble cooldown"] = "Recarga do drible",
        ["Durability"] = "Durabilidade",
        ["Durability gained: 0"] = "Durabilidade obtida: 0",
        ["ESP"] = "ESP",
        ["Each upgrade can be disabled or capped for this session. A limit of 0 keeps buying for as long as the game accepts it."] = "Cada melhoria pode ser desativada ou limitada nesta sessão. Um limite de 0 mantém as compras enquanto o jogo aceitar.",
        ["Emotes"] = "Emotes",
        ["Environment"] = "Ambiente",
        ["Everything runs on your client. Use an alternate account."] = "Tudo é executado no seu cliente. Use uma conta alternativa.",
        ["Evil Karma"] = "Karma maligno",
        ["Evil Karma gained: 0"] = "Karma maligno obtido: 0",
        ["Factory"] = "Fábrica",
        ["Farm"] = "Coleta",
        ["For the constant support, encouraging me to build this, helping with multiple parts of the script, and the force-equip approach that fixed cutting after the anti-cheat update."] = "Pelo apoio constante, por me incentivar a criar isto, ajudar em várias partes do script e pela abordagem de equipar à força que corrigiu o corte após a atualização do anticheat.",
        ["Free Land logic, and their cutting code was read to understand the mechanic before writing my own. GitHub: github.com/incelsub/Juice-Hub"] = "A lógica do Free Land e o código de corte deles foram consultados para entender a mecânica antes de eu escrever o meu. GitHub: github.com/incelsub/Juice-Hub",
        ["Goalkeeper"] = "Goleiro",
        ["Good Karma"] = "Karma bom",
        ["Good Karma gained: 0"] = "Karma bom obtido: 0",
        ["Hider"] = "Escondido",
        ["How limits work"] = "Como funcionam os limites",
        ["Interface"] = "Interface",
        ["Kill brick immunity, movement and visual tools for Tower of Hell. Runs locally on your executor."] = "Imunidade aos blocos que eliminam, movimentação e ferramentas visuais para Tower of Hell. Executa localmente no seu executor.",
        ["Kills"] = "Eliminações",
        ["Kills gained: 0"] = "Eliminações obtidas: 0",
        ["Land"] = "Terreno",
        ["Live Server Info"] = "Informações do servidor ao vivo",
        ["Live Stats"] = "Estatísticas ao vivo",
        ["Local"] = "Local",
        ["Modded (modded4mz)"] = "Modificado (modded4mz)",
        ["Note"] = "Nota",
        ["Open source community."] = "Comunidade de código aberto.",
        ["Players"] = "Jogadores",
        ["Privacy"] = "Privacidade",
        ["Provide a casual, lightweight, and undetectable utility for Flee the Facility, focused on quality of life without breaking the game experience."] = "Oferece um utilitário casual, leve e indetectável para Flee the Facility, focado em melhorar a qualidade de vida sem prejudicar a experiência de jogo.",
        ["Provide a casual, lightweight, and undetectable utility for Hide and Seek Extreme, focused on quality of life without breaking the game experience."] = "Oferece um utilitário casual, leve e indetectável para Hide and Seek Extreme, focado em melhorar a qualidade de vida sem prejudicar a experiência de jogo.",
        ["Provide a powerful, efficient hub for Muscle Legends, focused on automation and grinding without breaking the game experience."] = "Oferece um hub poderoso e eficiente para Muscle Legends, focado em automação e farm sem prejudicar a experiência de jogo.",
        ["Quality of life utility for Tap Simulator Reborn, focused on automation and movement without breaking the game experience."] = "Utilitário de qualidade de vida para Tap Simulator Reborn, focado em automação e movimentação sem prejudicar a experiência de jogo.",
        ["Rebirth Preview"] = "Prévia do renascimento",
        ["Safety"] = "Segurança",
        ["Seeker"] = "Pegador",
        ["Sell method inspiration. No code was taken, their script is obfuscated. I built my own sell and cut engine inspired by their efficiency. Site: kronhub.xyz"] = "Inspiração para o método de venda. Nenhum código foi copiado; o script deles é ofuscado. Criei meu próprio sistema de venda e corte inspirado na eficiência. Site: kronhub.xyz",
        ["Server"] = "Servidor",
        ["Shooting, Curve, dribble, goalkeeper and stamina for Illegal Soccer, focused on quality of life without breaking the game experience."] = "Chutes, curva, drible, goleiro e resistência para Illegal Soccer, focado em melhorar a qualidade de vida sem prejudicar a experiência de jogo.",
        ["Starting..."] = "Iniciando...",
        ["Status: Idle\nItems: 0/0\nSession: 00:00:00\nRate: 0/h"] = "Estado: Inativo\nItens: 0/0\nSessão: 00:00:00\nTaxa: 0/h",
        ["Strength"] = "Força",
        ["Strength gained: 0"] = "Força obtida: 0",
        ["Striker"] = "Atacante",
        ["Teleport coordinates taken from their legacy release. That version was rushed and some coordinates are outdated. Pastebin: https://pastebin.com/raw/Z6sv49kN"] = "Coordenadas de teletransporte obtidas da versão antiga deles. Aquela versão foi feita às pressas e algumas coordenadas estão desatualizadas. Pastebin: https://pastebin.com/raw/Z6sv49kN",
        ["Teleporting is detected by the tower and can kick or ban you. The kick bypass only covers client-side kicks, not server-side moderation. Use an alternate account if you try this."] = "O teletransporte é detectado pela torre e pode resultar em expulsão ou banimento. O bypass de expulsão só cobre expulsões no cliente, não a moderação do servidor. Use uma conta alternativa se tentar.",
        ["The game blocks Dribble for a few seconds after each use, so back to back threats can still land."] = "O jogo bloqueia o drible por alguns segundos após cada uso, então ameaças em sequência ainda podem acertar.",
        ["The webhook URL is saved in your local config. Do not share your config file with anyone."] = "A URL do webhook é salva na sua configuração local. Não compartilhe o arquivo de configuração com ninguém.",
        ["These cordinates are taken from Green Hub. Full details about these locations are in the Credits tab."] = "Estas coordenadas foram obtidas do Green Hub. Os detalhes completos desses locais estão na aba Créditos.",
        ["This UI build has no text box. Set getgenv().TAP_WEBHOOK_URL before running the script."] = "Esta versão da interface não tem campo de texto. Defina getgenv().TAP_WEBHOOK_URL antes de executar o script.",
        ["This script is 100% Open Source and runs locally on your executor. The code is open to ensure total transparency, security, and community trust."] = "Este script é 100% de código aberto e executa localmente no seu executor. O código está aberto para garantir transparência total, segurança e confiança da comunidade.",
        ["Time Spent"] = "Tempo decorrido",
        ["Time spent in this server: 00:00"] = "Tempo neste servidor: 00:00",
        ["Trash"] = "Descarte",
        ["Tree"] = "Árvore",
        ["Troll"] = "Troll",
        ["Upgrades"] = "Melhorias",
        ["Utility"] = "Utilitários",
        ["Utility suite for Lumber Tycoon 2."] = "Conjunto de utilitários para Lumber Tycoon 2.",
        ["Visual"] = "Visual",
        ["Visuals"] = "Visuais",
        ["Warning"] = "Aviso",
        ["Weapons"] = "Armas",
        ["Webhook"] = "Webhook",
        ["Webhook URL"] = "URL do webhook",
        ["What it sends"] = "O que é enviado",
        ["Wood"] = "Madeira",
        ["Your stats"] = "Suas estatísticas",
        ["ability esp"] = "ESP de habilidades",
        ["about"] = "sobre",
        ["actions"] = "ações",
        ["advanced"] = "avançado",
        ["aim"] = "mira",
        ["aimbot"] = "aimbot",
        ["all locations"] = "todos os locais",
        ["animations"] = "animações",
        ["auto gk"] = "goleiro automático",
        ["auto kill"] = "eliminação automática",
        ["auto train"] = "treino automático",
        ["auto upgrades"] = "melhorias automáticas",
        ["automatic"] = "automático",
        ["automatic farm"] = "coleta automática",
        ["avatar"] = "avatar",
        ["bag full actions"] = "ações com a bolsa cheia",
        ["beast"] = "besta",
        ["brawl"] = "disputa",
        ["character"] = "personagem",
        ["character modifications"] = "modificações do personagem",
        ["character visuals"] = "visuais do personagem",
        ["coin farm"] = "coleta de moedas",
        ["collect scope"] = "escopo da coleta",
        ["collision"] = "colisão",
        ["colors"] = "cores",
        ["combat"] = "combate",
        ["community"] = "comunidade",
        ["community credits"] = "créditos da comunidade",
        ["connection"] = "conexão",
        ["credits"] = "créditos",
        ["crosshair"] = "mira",
        ["cutting"] = "corte",
        ["delays"] = "intervalos",
        ["delete by rarity"] = "excluir por raridade",
        ["detections"] = "detecções",
        ["discord webhook"] = "webhook do Discord",
        ["display"] = "exibição",
        ["dribble"] = "drible",
        ["eggs"] = "ovos",
        ["environment"] = "ambiente",
        ["esp"] = "ESP",
        ["exercises"] = "exercícios",
        ["expansion"] = "expansão",
        ["finish"] = "finalização",
        ["fire"] = "disparo",
        ["flick shot"] = "chute de toque",
        ["flight"] = "voo",
        ["fly"] = "voo",
        ["goal esp"] = "ESP do gol",
        ["golden machine"] = "máquina dourada",
        ["hitbox expander"] = "expansão da hitbox",
        ["information"] = "informações",
        ["interaction"] = "interação",
        ["inventory order"] = "ordem do inventário",
        ["item giver"] = "entrega de itens",
        ["items & beam"] = "itens e raio",
        ["jump"] = "pulo",
        ["keybinds"] = "atalhos de tecla",
        ["labels"] = "rótulos",
        ["lighting"] = "iluminação",
        ["lighting & effects"] = "iluminação e efeitos",
        ["live stats"] = "estatísticas ao vivo",
        ["locations"] = "locais",
        ["map"] = "mapa",
        ["map esp"] = "ESP do mapa",
        ["map tools"] = "ferramentas do mapa",
        ["material textures"] = "texturas de materiais",
        ["minigame"] = "minijogo",
        ["misc"] = "diversos",
        ["modifiers"] = "modificadores",
        ["movement"] = "movimentação",
        ["murderer"] = "assassino",
        ["name tags"] = "nomes dos jogadores",
        ["parry curve"] = "curva do aparo",
        ["performance"] = "desempenho",
        ["piggy bots"] = "bots do Piggy",
        ["player"] = "jogador",
        ["player esp"] = "ESP de jogadores",
        ["player visual"] = "visual do jogador",
        ["players"] = "jogadores",
        ["plot"] = "terreno",
        ["prestige"] = "prestígio",
        ["progress"] = "progresso",
        ["protection"] = "proteção",
        ["punch"] = "soco",
        ["quick teleport"] = "teletransporte rápido",
        ["range"] = "alcance",
        ["rebirth"] = "renascimento",
        ["rescue"] = "resgate",
        ["rewards"] = "recompensas",
        ["role colors"] = "cores dos papéis",
        ["roles"] = "papéis",
        ["safety"] = "segurança",
        ["script"] = "script",
        ["self"] = "personagem",
        ["selling"] = "venda",
        ["server"] = "servidor",
        ["server actions"] = "ações do servidor",
        ["session"] = "sessão",
        ["session stats"] = "estatísticas da sessão",
        ["sheriff"] = "xerife",
        ["shooting"] = "chutes",
        ["silent aim"] = "mira silenciosa",
        ["sky & weather"] = "céu e clima",
        ["special thanks"] = "agradecimentos especiais",
        ["spectate"] = "espectar",
        ["speed"] = "velocidade",
        ["stats"] = "atributos",
        ["survival"] = "sobrevivência",
        ["tapping"] = "toques",
        ["targets"] = "alvos",
        ["team"] = "equipe",
        ["team colors"] = "cores das equipes",
        ["toggles"] = "opções",
        ["tool manipulations"] = "manipulação de ferramentas",
        ["tools"] = "ferramentas",
        ["trigger"] = "gatilho",
        ["unlock all"] = "desbloquear tudo",
        ["upgrade limits"] = "limites de melhorias",
        ["upgrades"] = "melhorias",
        ["utility"] = "utilitários",
        ["welcome"] = "boas-vindas",
        ["workers and restockers"] = "funcionários e repositores",
        ["world"] = "mundo",
    },
    es = {
        ["Tab"] = "Pestaña", ["Button"] = "Botón", ["Run"] = "Ejecutar", ["Toggle"] = "Interruptor",
        ["Slider"] = "Control", ["Range"] = "Intervalo", ["Dropdown"] = "Lista", ["Input"] = "Entrada",
        ["Text Area"] = "Área de texto", ["Progress"] = "Progreso", ["Color"] = "Color", ["Keybind"] = "Atajo",
        ["Fade"] = "Desvanecer", ["Shrink"] = "Reducir", ["Default"] = "Predeterminado", ["Purple"] = "Púrpura", ["None"] = "Ninguno",
        ["Main"] = "Principal", ["Settings"] = "Configuración", ["General"] = "General", ["Home"] = "Inicio",
        ["About"] = "Acerca de", ["Information"] = "Información", ["Community"] = "Comunidad", ["Objective"] = "Objetivo",
        ["Local & Security"] = "Local y seguridad", ["Version Info"] = "Información de la versión",
        ["Join Discord"] = "Unirse a Discord", ["Copy Link"] = "Copiar enlace", ["Copy link"] = "Copiar enlace",
        ["Player"] = "Jugador", ["Movement"] = "Movimiento", ["Combat"] = "Combate", ["Misc"] = "Varios",
        ["Teleport"] = "Teletransporte", ["Credits"] = "Créditos",
        ["Auto Farm"] = "Recolección automática", ["Config"] = "Configuración", ["Status"] = "Estado",
        ["Invalid config name"] = "Nombre de configuración inválido", ["Filesystem is unavailable"] = "Sistema de archivos no disponible",
        ["Config not found"] = "Configuración no encontrada", ["Config not found or invalid"] = "Configuración no encontrada o inválida",
        ["Window is applying a config or destroyed"] = "La ventana está aplicando una configuración o fue destruida", ["unknown error"] = "error desconocido",

        ["A new message every interval. Hatches/min counts eggs opened; Pets/min counts pets received (x8 with OctoHatch). Secret pets post their own message to this same webhook, as soon as they hatch."] = "Un mensaje nuevo en cada intervalo. Huevos/min cuenta los huevos eclosionados; Mascotas/min cuenta las mascotas recibidas (x8 con OctoHatch). Las mascotas secretas envían su propio mensaje a este mismo webhook en cuanto eclosionan.",
        ["A personal project for Piggy.\nFocused on efficient item collection and survival automation."] = "Un proyecto personal para Piggy.\nEnfocado en la recolección eficiente de objetos y la automatización de supervivencia.",
        ["Agility"] = "Agilidad",
        ["Agility gained: 0"] = "Agilidad obtenida: 0",
        ["Auto Parry, ESP and automation for Blade Ball."] = "Parry automático, ESP y automatización para Blade Ball.",
        ["Auto swing, auto upgrade, visual tools and server utilities. Everything runs locally on your executor and can be unloaded at any time."] = "Ataque automático, mejoras automáticas, herramientas visuales y utilidades del servidor. Todo se ejecuta localmente en el ejecutor y se puede quitar en cualquier momento.",
        ["Blade Ball Hub"] = "Hub de Blade Ball",
        ["Casual, lightweight utility for [FPS] Flick, focused on quality of life without breaking the game experience."] = "Utilidad casual y ligera para [FPS] Flick, enfocada en mejorar la experiencia sin perjudicar la jugabilidad.",
        ["Collecting data..."] = "Recopilando datos...",
        ["Combat, visuals, movement and quality-of-life tools for Prison Life."] = "Combate, funciones visuales, movimiento y mejoras de calidad de vida para Prison Life.",
        ["Curve"] = "Curva",
        ["Developer"] = "Desarrollador",
        ["Development"] = "Desarrollo",
        ["Dribble cooldown"] = "Tiempo de recarga del regate",
        ["Durability"] = "Durabilidad",
        ["Durability gained: 0"] = "Durabilidad obtenida: 0",
        ["ESP"] = "ESP",
        ["Each upgrade can be disabled or capped for this session. A limit of 0 keeps buying for as long as the game accepts it."] = "Cada mejora puede desactivarse o limitarse durante esta sesión. Un límite de 0 seguirá comprando mientras el juego lo permita.",
        ["Emotes"] = "Emotes",
        ["Environment"] = "Entorno",
        ["Everything runs on your client. Use an alternate account."] = "Todo se ejecuta en tu cliente. Usa una cuenta alternativa.",
        ["Evil Karma"] = "Karma malvado",
        ["Evil Karma gained: 0"] = "Karma malvado obtenido: 0",
        ["Factory"] = "Fábrica",
        ["Farm"] = "Recolección",
        ["For the constant support, encouraging me to build this, helping with multiple parts of the script, and the force-equip approach that fixed cutting after the anti-cheat update."] = "Por el apoyo constante, por animarme a crear esto, por ayudar con varias partes del script y por el método de equipamiento forzado que solucionó el corte tras la actualización del antitrampas.",
        ["Free Land logic, and their cutting code was read to understand the mechanic before writing my own. GitHub: github.com/incelsub/Juice-Hub"] = "Se consultaron la lógica de Free Land y su código de corte para entender la mecánica antes de escribir el mío. GitHub: github.com/incelsub/Juice-Hub",
        ["Goalkeeper"] = "Portero",
        ["Good Karma"] = "Buen karma",
        ["Good Karma gained: 0"] = "Buen karma obtenido: 0",
        ["Hider"] = "Escondido",
        ["How limits work"] = "Cómo funcionan los límites",
        ["Interface"] = "Interfaz",
        ["Kill brick immunity, movement and visual tools for Tower of Hell. Runs locally on your executor."] = "Inmunidad a los bloques que eliminan, movimiento y herramientas visuales para Tower of Hell. Se ejecuta localmente en el ejecutor.",
        ["Kills"] = "Eliminaciones",
        ["Kills gained: 0"] = "Eliminaciones obtenidas: 0",
        ["Land"] = "Terreno",
        ["Live Server Info"] = "Información del servidor en vivo",
        ["Live Stats"] = "Estadísticas en vivo",
        ["Local"] = "Local",
        ["Modded (modded4mz)"] = "Modificado (modded4mz)",
        ["Note"] = "Nota",
        ["Open source community."] = "Comunidad de código abierto.",
        ["Players"] = "Jugadores",
        ["Privacy"] = "Privacidad",
        ["Provide a casual, lightweight, and undetectable utility for Flee the Facility, focused on quality of life without breaking the game experience."] = "Ofrece una utilidad casual, ligera e indetectable para Flee the Facility, enfocada en mejorar la calidad de vida sin perjudicar la experiencia de juego.",
        ["Provide a casual, lightweight, and undetectable utility for Hide and Seek Extreme, focused on quality of life without breaking the game experience."] = "Ofrece una utilidad casual, ligera e indetectable para Hide and Seek Extreme, enfocada en mejorar la calidad de vida sin perjudicar la experiencia de juego.",
        ["Provide a powerful, efficient hub for Muscle Legends, focused on automation and grinding without breaking the game experience."] = "Ofrece un hub potente y eficiente para Muscle Legends, enfocado en automatización y farmeo sin perjudicar la experiencia de juego.",
        ["Quality of life utility for Tap Simulator Reborn, focused on automation and movement without breaking the game experience."] = "Utilidad de calidad de vida para Tap Simulator Reborn, enfocada en la automatización y el movimiento sin perjudicar la experiencia de juego.",
        ["Rebirth Preview"] = "Vista previa del renacimiento",
        ["Safety"] = "Seguridad",
        ["Seeker"] = "Buscador",
        ["Sell method inspiration. No code was taken, their script is obfuscated. I built my own sell and cut engine inspired by their efficiency. Site: kronhub.xyz"] = "Inspiración para el método de venta. No se copió ningún código; su script está ofuscado. Creé mi propio sistema de venta y corte inspirado en su eficiencia. Sitio: kronhub.xyz",
        ["Server"] = "Servidor",
        ["Shooting, Curve, dribble, goalkeeper and stamina for Illegal Soccer, focused on quality of life without breaking the game experience."] = "Tiros, curva, regate, portero y resistencia para Illegal Soccer, enfocados en mejorar la calidad de vida sin perjudicar la experiencia de juego.",
        ["Starting..."] = "Iniciando...",
        ["Status: Idle\nItems: 0/0\nSession: 00:00:00\nRate: 0/h"] = "Estado: Inactivo\nObjetos: 0/0\nSesión: 00:00:00\nRitmo: 0/h",
        ["Strength"] = "Fuerza",
        ["Strength gained: 0"] = "Fuerza obtenida: 0",
        ["Striker"] = "Delantero",
        ["Teleport coordinates taken from their legacy release. That version was rushed and some coordinates are outdated. Pastebin: https://pastebin.com/raw/Z6sv49kN"] = "Coordenadas de teletransporte tomadas de su versión anterior. Esa versión se hizo con prisas y algunas coordenadas están desactualizadas. Pastebin: https://pastebin.com/raw/Z6sv49kN",
        ["Teleporting is detected by the tower and can kick or ban you. The kick bypass only covers client-side kicks, not server-side moderation. Use an alternate account if you try this."] = "La torre detecta el teletransporte y puede expulsarte o banearte. El bypass de expulsión solo cubre las expulsiones del cliente, no la moderación del servidor. Usa una cuenta alternativa si lo pruebas.",
        ["The game blocks Dribble for a few seconds after each use, so back to back threats can still land."] = "El juego bloquea el regate durante unos segundos después de cada uso, por lo que las amenazas seguidas aún pueden acertar.",
        ["The webhook URL is saved in your local config. Do not share your config file with anyone."] = "La URL del webhook se guarda en tu configuración local. No compartas tu archivo de configuración con nadie.",
        ["These cordinates are taken from Green Hub. Full details about these locations are in the Credits tab."] = "Estas coordenadas se tomaron de Green Hub. Los detalles completos de estas ubicaciones están en la pestaña Créditos.",
        ["This UI build has no text box. Set getgenv().TAP_WEBHOOK_URL before running the script."] = "Esta versión de la interfaz no tiene un campo de texto. Define getgenv().TAP_WEBHOOK_URL antes de ejecutar el script.",
        ["This script is 100% Open Source and runs locally on your executor. The code is open to ensure total transparency, security, and community trust."] = "Este script es 100 % de código abierto y se ejecuta localmente en el ejecutor. El código está abierto para garantizar total transparencia, seguridad y confianza de la comunidad.",
        ["Time Spent"] = "Tiempo transcurrido",
        ["Time spent in this server: 00:00"] = "Tiempo en este servidor: 00:00",
        ["Trash"] = "Descarte",
        ["Tree"] = "Árbol",
        ["Troll"] = "Trol",
        ["Upgrades"] = "Mejoras",
        ["Utility"] = "Utilidades",
        ["Utility suite for Lumber Tycoon 2."] = "Conjunto de utilidades para Lumber Tycoon 2.",
        ["Visual"] = "Visual",
        ["Visuals"] = "Visuales",
        ["Warning"] = "Advertencia",
        ["Weapons"] = "Armas",
        ["Webhook"] = "Webhook",
        ["Webhook URL"] = "URL del webhook",
        ["What it sends"] = "Qué envía",
        ["Wood"] = "Madera",
        ["Your stats"] = "Tus estadísticas",
        ["ability esp"] = "ESP de habilidades",
        ["about"] = "acerca de",
        ["actions"] = "acciones",
        ["advanced"] = "avanzado",
        ["aim"] = "puntería",
        ["aimbot"] = "aimbot",
        ["all locations"] = "todas las ubicaciones",
        ["animations"] = "animaciones",
        ["auto gk"] = "portero automático",
        ["auto kill"] = "eliminación automática",
        ["auto train"] = "entrenamiento automático",
        ["auto upgrades"] = "mejoras automáticas",
        ["automatic"] = "automático",
        ["automatic farm"] = "farmeo automático",
        ["avatar"] = "avatar",
        ["bag full actions"] = "acciones con la bolsa llena",
        ["beast"] = "bestia",
        ["brawl"] = "combate",
        ["character"] = "personaje",
        ["character modifications"] = "modificaciones del personaje",
        ["character visuals"] = "aspecto del personaje",
        ["coin farm"] = "farmeo de monedas",
        ["collect scope"] = "alcance de recolección",
        ["collision"] = "colisión",
        ["colors"] = "colores",
        ["combat"] = "combate",
        ["community"] = "comunidad",
        ["community credits"] = "créditos de la comunidad",
        ["connection"] = "conexión",
        ["credits"] = "créditos",
        ["crosshair"] = "punto de mira",
        ["cutting"] = "corte",
        ["delays"] = "demoras",
        ["delete by rarity"] = "eliminar por rareza",
        ["detections"] = "detecciones",
        ["discord webhook"] = "webhook de Discord",
        ["display"] = "visualización",
        ["dribble"] = "regate",
        ["eggs"] = "huevos",
        ["environment"] = "entorno",
        ["esp"] = "ESP",
        ["exercises"] = "ejercicios",
        ["expansion"] = "expansión",
        ["finish"] = "final",
        ["fire"] = "disparo",
        ["flick shot"] = "tiro de toque",
        ["flight"] = "vuelo",
        ["fly"] = "vuelo",
        ["goal esp"] = "ESP de la portería",
        ["golden machine"] = "máquina dorada",
        ["hitbox expander"] = "ampliar hitbox",
        ["information"] = "información",
        ["interaction"] = "interacción",
        ["inventory order"] = "orden del inventario",
        ["item giver"] = "entrega de objetos",
        ["items & beam"] = "objetos y rayo",
        ["jump"] = "salto",
        ["keybinds"] = "atajos de teclado",
        ["labels"] = "etiquetas",
        ["lighting"] = "iluminación",
        ["lighting & effects"] = "iluminación y efectos",
        ["live stats"] = "estadísticas en vivo",
        ["locations"] = "ubicaciones",
        ["map"] = "mapa",
        ["map esp"] = "ESP del mapa",
        ["map tools"] = "herramientas del mapa",
        ["material textures"] = "texturas de materiales",
        ["minigame"] = "minijuego",
        ["misc"] = "varios",
        ["modifiers"] = "modificadores",
        ["movement"] = "movimiento",
        ["murderer"] = "asesino",
        ["name tags"] = "etiquetas de nombre",
        ["parry curve"] = "curva de bloqueo",
        ["performance"] = "rendimiento",
        ["piggy bots"] = "bots de Piggy",
        ["player"] = "jugador",
        ["player esp"] = "ESP de jugadores",
        ["player visual"] = "aspecto del jugador",
        ["players"] = "jugadores",
        ["plot"] = "parcela",
        ["prestige"] = "prestigio",
        ["progress"] = "progreso",
        ["protection"] = "protección",
        ["punch"] = "puñetazo",
        ["quick teleport"] = "teletransporte rápido",
        ["range"] = "alcance",
        ["rebirth"] = "renacimiento",
        ["rescue"] = "rescate",
        ["rewards"] = "recompensas",
        ["role colors"] = "colores de roles",
        ["roles"] = "roles",
        ["safety"] = "seguridad",
        ["script"] = "script",
        ["self"] = "personaje",
        ["selling"] = "venta",
        ["server"] = "servidor",
        ["server actions"] = "acciones del servidor",
        ["session"] = "sesión",
        ["session stats"] = "estadísticas de la sesión",
        ["sheriff"] = "sheriff",
        ["shooting"] = "disparos",
        ["silent aim"] = "puntería silenciosa",
        ["sky & weather"] = "cielo y clima",
        ["special thanks"] = "agradecimientos especiales",
        ["spectate"] = "espectar",
        ["speed"] = "velocidad",
        ["stats"] = "estadísticas",
        ["survival"] = "supervivencia",
        ["tapping"] = "toques",
        ["targets"] = "objetivos",
        ["team"] = "equipo",
        ["team colors"] = "colores de equipos",
        ["toggles"] = "interruptores",
        ["tool manipulations"] = "manipulación de herramientas",
        ["tools"] = "herramientas",
        ["trigger"] = "gatillo",
        ["unlock all"] = "desbloquear todo",
        ["upgrade limits"] = "límites de mejoras",
        ["upgrades"] = "mejoras",
        ["utility"] = "utilidades",
        ["welcome"] = "bienvenida",
        ["workers and restockers"] = "trabajadores y reponedores",
        ["world"] = "mundo",
    },
}
local EZ_WordPresets = {
    en = {},
    ["pt-BR"] = {
        provide = "oferece", game = "jogo", games = "jogos", experience = "experiência", experiences = "experiências",
        casual = "casual", lightweight = "leve", undetectable = "indetectável", utility = "utilitário", utilities = "utilitários",
        focused = "focado", focus = "foco", quality = "qualidade", life = "vida", without = "sem", breaking = "prejudicar",
        server = "servidor", servers = "servidores", player = "jogador", players = "jogadores", character = "personagem",
        movement = "movimentação", combat = "combate", visual = "visual", visuals = "visuais", tool = "ferramenta", tools = "ferramentas",
        automation = "automação", automatic = "automático", automatically = "automaticamente", collect = "coletar", collecting = "coletando", data = "dados",
        loading = "carregando", update = "atualização", updates = "atualizações", settings = "configurações", configuration = "configuração", config = "configuração",
        show = "mostrar", color = "cor", colors = "cores", jump = "pulo", speed = "velocidade", walk = "caminhar", fly = "voar", teleport = "teletransporte",
        join = "entrar", copy = "copiar", link = "link", credits = "créditos", community = "comunidade", mode = "modo", modes = "modos",
        information = "informação", info = "informações", security = "segurança", source = "fonte", open = "abrir", found = "encontrado", selected = "selecionado",
        nearest = "mais próximo", distance = "distância", target = "alvo", targets = "alvos", invite = "convite", ["local"] = "local", same = "mesmo", every = "cada",
        after = "após", before = "antes", ["while"] = "enquanto", when = "quando", more = "mais", less = "menos", only = "apenas",
        ["for"] = "para", ["and"] = "e", ["of"] = "de", ["from"] = "de", ["with"] = "com", ["by"] = "por", ["in"] = "em", ["on"] = "em", ["through"] = "por",
        you = "você", your = "seu", this = "este", these = "estes", new = "novo", better = "melhor",
    },
    es = {
        provide = "ofrece", game = "juego", games = "juegos", experience = "experiencia", experiences = "experiencias",
        casual = "casual", lightweight = "ligero", undetectable = "indetectable", utility = "utilidad", utilities = "utilidades",
        focused = "enfocado", focus = "enfoque", quality = "calidad", life = "vida", without = "sin", breaking = "perjudicar",
        server = "servidor", servers = "servidores", player = "jugador", players = "jugadores", character = "personaje",
        movement = "movimiento", combat = "combate", visual = "visual", visuals = "visuales", tool = "herramienta", tools = "herramientas",
        automation = "automatización", automatic = "automático", automatically = "automáticamente", collect = "recoger", collecting = "recopilando", data = "datos",
        loading = "cargando", update = "actualización", updates = "actualizaciones", settings = "ajustes", configuration = "configuración", config = "configuración",
        show = "mostrar", color = "color", colors = "colores", jump = "salto", speed = "velocidad", walk = "caminar", fly = "volar", teleport = "teletransporte",
        join = "unirse", copy = "copiar", link = "enlace", credits = "créditos", community = "comunidad", mode = "modo", modes = "modos",
        information = "información", info = "información", security = "seguridad", source = "fuente", open = "abrir", found = "encontrado", selected = "seleccionado",
        nearest = "más cercano", distance = "distancia", target = "objetivo", targets = "objetivos", invite = "invitación", ["local"] = "local", same = "mismo", every = "cada",
        after = "después", before = "antes", ["while"] = "mientras", when = "cuando", more = "más", less = "menos", only = "solo",
        ["for"] = "para", ["and"] = "y", ["of"] = "de", ["from"] = "de", ["with"] = "con", ["by"] = "por", ["in"] = "en", ["on"] = "en", ["through"] = "por",
        you = "tú", your = "tu", this = "este", these = "estos", new = "nuevo", better = "mejor",
    },
}
for language, preset in pairs(EZ_TextPresets) do
    local wordPreset = EZ_WordPresets[language]
    if wordPreset then
        for source, translated in pairs(preset) do
            if source:match("^[%a]+$") and wordPreset[source:lower()] == nil then
                wordPreset[source:lower()] = translated
            end
        end
    end
end
local EZ_ProtectedPhrases = {
    "Flee the Facility", "Hide and Seek Extreme", "Tower of Hell", "Blade Ball", "Prison Life",
    "Tap Simulator Reborn", "Lumber Tycoon 2", "Illegal Soccer", "Muscle Legends", "Cookie Factory",
    "Murder Mystery 2", "[FPS] Flick", "OP NINJA", "AkiraDev", "OctoHatch", "Eazy UI", "EazyUI", "Green Hub", "Juice Hub", "Kron Hub", "Free Land",
}
local EZ_CustomTexts = { en = {}, ["pt-BR"] = {}, es = {} }
local EZ_TextBindings = {}
local EZ_TextBindingsByOwner = {}
local EZ_TextOwnerConnections = {}
local EZ_ClearTextBindings

local function EZ_ResolveLanguage(language)
    if type(language) ~= "string" then return nil end
    local code = language:lower():gsub("_", "-"):gsub("^%s+", ""):gsub("%s+$", "")
    return ({ en = "en", ["en-us"] = "en", ["en-gb"] = "en", pt = "pt-BR", ["pt-br"] = "pt-BR", es = "es", ["es-es"] = "es", ["es-mx"] = "es" })[code]
end

local function EZ_TranslateWordFallback(value, custom, preset)
    local words = EZ_WordPresets[EZ_CurrentLanguage]
    if not words and not custom and not preset then return value end
    local protected = {}
    local function isAscii(value)
        for index = 1, #value do
            if string.byte(value, index) > 127 then return false end
        end
        return true
    end
    local function hold(fragment)
        protected[#protected + 1] = fragment
        return string.char(1) .. tostring(#protected) .. string.char(2)
    end
    local text = value
    text = text:gsub("<[^>]*>", hold)
    text = text:gsub("{[^}]*}", hold)
    text = text:gsub("`[^`]*`", hold)
    text = text:gsub("https?://[^%s]+", hold)
    text = text:gsub("getgenv%(%)[%w_%.]*", hold)
    text = text:gsub("[%a_][%w_]*:[%a_][%w_]*%s*%b()", hold)
    text = text:gsub("[%w_%-]+%.[%a][%w%.%-]+", hold)
    text = text:gsub("[%a_][%w_]*_[%w_]+", hold)
    for _, phrase in ipairs(EZ_ProtectedPhrases) do
        local lowerPhrase = phrase:lower()
        local lowerText = text:lower()
        local start = 1
        while true do
            local first, last = lowerText:find(lowerPhrase, start, true)
            if not first then break end
            local before = first > 1 and text:sub(first - 1, first - 1) or ""
            local after = text:sub(last + 1, last + 1)
            local leftBoundary = before == "" or not before:match("[%w_]")
            local rightBoundary = after == "" or not after:match("[%w_]")
            if leftBoundary and rightBoundary then
                local replacement = hold(text:sub(first, last))
                text = text:sub(1, first - 1) .. replacement .. text:sub(last + 1)
                lowerText = text:lower()
                start = first + #replacement
            else
                start = last + 1
            end
        end
    end
    text = text:gsub("()([%a]+)()", function(first, word, last)
        local before = text:sub(first - 1, first - 1)
        local after = text:sub(last, last)
        if before == "_" or after == "_" then return word end
        local lower = word:lower()
        local title = lower:sub(1, 1):upper() .. lower:sub(2)
        local translated = custom and (custom[lower] or custom[word] or custom[title]) or nil
        if translated == nil and words then translated = words[lower] end
        if translated == nil and preset then translated = preset[lower] or preset[word] or preset[title] end
        if translated == nil then return word end
        if word:match("%a") and word == word:upper() and isAscii(translated) then return translated:upper() end
        local firstChar = word:sub(1, 1)
        if firstChar:match("%u") then
            local translatedFirst = translated:sub(1, 1)
            if translatedFirst:match("%a") then
                return translatedFirst:upper() .. translated:sub(2)
            end
        end
        return translated
    end)
    local marker = string.char(1) .. "(%d+)" .. string.char(2)
    text = text:gsub(marker, function(index) return protected[tonumber(index)] or "" end)
    return text
end

local function EZ_TranslateText(value)
    if type(value) ~= "string" then return tostring(value or "") end
    local key = value:match("^loc:(.+)$")
    local lookup = key or value
    local custom = EZ_CustomTexts[EZ_CurrentLanguage]
    local preset = EZ_TextPresets[EZ_CurrentLanguage]
    local translated = (custom and custom[lookup]) or (preset and preset[lookup])
    if translated ~= nil then return translated end
    if key then return EZ_CustomTexts.en[key] or EZ_TextPresets.en[key] or ("[" .. key .. "]") end
    return EZ_TranslateWordFallback(value, custom, preset)
end

local function EZ_TranslateError(value)
    local message = tostring(value or "")
    local legacyPath = message:match("Legacy file must be removed manually: (.+)$")
    if legacyPath then return string.format(EZ_Locale.LegacyConfigManual, legacyPath) end
    if message:match("Config not found$") then return EZ_TranslateText("Config not found") end
    return EZ_TranslateText(message)
end

local function EZ_SearchOriginal(value)
    local source = tostring(value or "")
    local key = source:match("^loc:(.+)$")
    if key then
        local english = EZ_CustomTexts.en[key] or EZ_TextPresets.en[key]
        if english then return source .. " " .. english end
    end
    return source
end

local function EZ_ApplyTextBinding(binding)
    local target = binding.target
    if not target or not target.Parent then return end
    if binding.apply then
        binding.apply()
        return
    end
    local text = EZ_TranslateText(binding.source)
    if binding.transform then text = binding.transform(text) end
    target[binding.property] = text
    if binding.onChange then binding.onChange(text) end
end

local function EZ_TrackTextBinding(binding, owner)
    owner = owner or binding.target
    binding.owner = owner
    EZ_TextBindings[binding] = true
    if not EZ_TextBindingsByOwner[owner] then
        EZ_TextBindingsByOwner[owner] = {}
        local ok, connection = pcall(function()
            return owner.Destroying:Connect(function() EZ_ClearTextBindings(owner) end)
        end)
        if ok then EZ_TextOwnerConnections[owner] = connection end
    end
    EZ_TextBindingsByOwner[owner][binding] = true
    EZ_ApplyTextBinding(binding)
    return binding
end

local function EZ_BindText(target, property, source, owner, onChange, transform)
    return EZ_TrackTextBinding({ target = target, property = property, source = source, onChange = onChange, transform = transform }, owner)
end

local function EZ_BindLocaleRefresh(owner, callback)
    return EZ_TrackTextBinding({ target = owner, apply = callback }, owner)
end

local function EZ_SetTextSource(binding, source)
    binding.source = source
    EZ_ApplyTextBinding(binding)
end

EZ_ClearTextBindings = function(owner)
    local list = EZ_TextBindingsByOwner[owner]
    if list then
        for binding in pairs(list) do EZ_TextBindings[binding] = nil end
        EZ_TextBindingsByOwner[owner] = nil
    end
    local connection = EZ_TextOwnerConnections[owner]
    if connection then
        if connection.Connected then connection:Disconnect() end
        EZ_TextOwnerConnections[owner] = nil
    end
end

local function EZ_OnLocaleChange(fn)
    table.insert(EZ_LocaleListeners, fn)
    return fn
end

local function EZ_RefreshLocale()
    for binding in pairs(EZ_TextBindings) do
        local ok, err = pcall(EZ_ApplyTextBinding, binding)
        if not ok then warn("[Eazy UI] Could not update localized text: " .. tostring(err)) end
    end
    for _, fn in ipairs(EZ_LocaleListeners) do pcall(fn) end
end

function EZ:SetLocale(key, value)
    if EZ_Destroyed then return false, "Library was destroyed" end
    if type(key) == "table" then
        for k, v in pairs(key) do EZ_Locale[k] = v end
    elseif key and value then
        EZ_Locale[key] = value
    else
        return
    end
    EZ_RefreshLocale()
end

function EZ:SetLanguage(language)
    if EZ_Destroyed then return false, "Library was destroyed" end
    local resolved = EZ_ResolveLanguage(language)
    if not resolved then return false, "Unknown language: " .. tostring(language) end
    for k, v in pairs(EZ_DefaultLocale) do EZ_Locale[k] = v end
    for k, v in pairs(EZ_Languages[resolved]) do EZ_Locale[k] = v end
    EZ_CurrentLanguage = resolved
    EZ_RefreshLocale()
    return true
end

function EZ:GetLanguage()
    return EZ_CurrentLanguage
end

function EZ:ListLanguages()
    return { "en", "pt-BR", "es" }
end

function EZ:Translate(text)
    return EZ_TranslateText(text)
end

function EZ:RegisterTranslations(language, translations)
    if EZ_Destroyed then return false, "Library was destroyed" end
    local incoming
    if type(language) == "table" and translations == nil then
        incoming = language
    elseif type(language) == "string" and type(translations) == "table" then
        incoming = { [language] = translations }
    else
        return false, "Expected a language and a translation table"
    end
    local pending = {}
    for name, values in pairs(incoming) do
        local resolved = EZ_ResolveLanguage(name)
        if not resolved or type(values) ~= "table" then return false, "Invalid translation language: " .. tostring(name) end
        pending[resolved] = pending[resolved] or {}
        for key, value in pairs(values) do
            if type(key) ~= "string" or key == "" or type(value) ~= "string" then return false, "Translations must map non-empty strings to strings" end
            pending[resolved][key] = value
        end
    end
    for name, values in pairs(pending) do
        for key, value in pairs(values) do EZ_CustomTexts[name][key] = value end
    end
    EZ_RefreshLocale()
    return true
end

EZ:SetLanguage("pt-BR")

local EZ_Themes = {
    Default = {
        Background = EZ_C(11, 13, 18),
        Card = EZ_C(18, 21, 29),
        CardHover = EZ_C(28, 33, 45),
        Border = EZ_C(46, 53, 70),
        BorderHover = EZ_C(72, 83, 108),
        TabActive = EZ_C(35, 42, 58),
        Text = EZ_C(243, 245, 249),
        TextDim = EZ_C(156, 166, 184),
        Accent = EZ_C(232, 234, 238),
        AccentDim = EZ_C(177, 180, 188),
        Success = EZ_C(115, 200, 150),
        Warning = EZ_C(240, 180, 90),
        Error = EZ_C(230, 95, 95),
        Info = EZ_C(186, 200, 224),
        Radius = 10,
        RadiusWindow = 18,
    },
    Purple = {
        Background = EZ_C(10, 11, 16),
        Card = EZ_C(20, 21, 29),
        CardHover = EZ_C(29, 30, 40),
        Border = EZ_C(53, 53, 67),
        BorderHover = EZ_C(77, 76, 96),
        TabActive = EZ_C(30, 28, 43),
        Text = EZ_C(243, 243, 248),
        TextDim = EZ_C(166, 165, 181),
        Accent = EZ_C(132, 115, 250),
        AccentDim = EZ_C(105, 88, 208),
        Success = EZ_C(115, 200, 150),
        Warning = EZ_C(240, 180, 90),
        Error = EZ_C(230, 95, 95),
        Info = EZ_C(132, 115, 250),
        Radius = 8,
        RadiusWindow = 14,
    },
    Pitch = {
        Background = EZ_C(5, 5, 6), Card = EZ_C(12, 12, 14), CardHover = EZ_C(20, 20, 23),
        Border = EZ_C(28, 28, 32), BorderHover = EZ_C(48, 48, 54), TabActive = EZ_C(30, 12, 16),
        Text = EZ_C(235, 235, 238), TextDim = EZ_C(145, 145, 152),
        Accent = EZ_C(244, 63, 94), AccentDim = EZ_C(190, 40, 70),
        Success = EZ_C(115, 200, 150), Warning = EZ_C(240, 180, 90), Error = EZ_C(230, 95, 95), Info = EZ_C(244, 63, 94),
        Radius = 6, RadiusWindow = 10,
    },
    Light = {
        Background = EZ_C(246, 247, 249), Card = EZ_C(255, 255, 255), CardHover = EZ_C(240, 242, 245),
        Border = EZ_C(220, 224, 230), BorderHover = EZ_C(190, 196, 205), TabActive = EZ_C(224, 234, 252),
        Text = EZ_C(25, 28, 35), TextDim = EZ_C(100, 107, 117),
        Accent = EZ_C(37, 99, 235), AccentDim = EZ_C(28, 74, 176),
        Success = EZ_C(22, 163, 74), Warning = EZ_C(217, 119, 6), Error = EZ_C(220, 38, 38), Info = EZ_C(37, 99, 235),
        Radius = 8, RadiusWindow = 12,
    },
    Ocean = {
        Background = EZ_C(6, 14, 26), Card = EZ_C(10, 20, 36), CardHover = EZ_C(15, 27, 46),
        Border = EZ_C(24, 40, 62), BorderHover = EZ_C(38, 60, 90), TabActive = EZ_C(10, 32, 56),
        Text = EZ_C(222, 234, 246), TextDim = EZ_C(108, 128, 148),
        Accent = EZ_C(56, 189, 248), AccentDim = EZ_C(37, 140, 190),
        Success = EZ_C(115, 200, 150), Warning = EZ_C(240, 180, 90), Error = EZ_C(230, 95, 95), Info = EZ_C(56, 189, 248),
        Radius = 8, RadiusWindow = 12,
    },
    Sunset = {
        Background = EZ_C(32, 15, 22), Card = EZ_C(42, 20, 29), CardHover = EZ_C(52, 26, 36),
        Border = EZ_C(70, 34, 46), BorderHover = EZ_C(100, 50, 64), TabActive = EZ_C(58, 32, 20),
        Text = EZ_C(246, 232, 226), TextDim = EZ_C(158, 124, 118),
        Accent = EZ_C(250, 204, 21), AccentDim = EZ_C(196, 158, 12),
        Success = EZ_C(115, 200, 150), Warning = EZ_C(240, 180, 90), Error = EZ_C(230, 95, 95), Info = EZ_C(250, 204, 21),
        Radius = 10, RadiusWindow = 14,
    },
    Mono = {
        Background = EZ_C(18, 18, 18), Card = EZ_C(26, 26, 26), CardHover = EZ_C(34, 34, 34),
        Border = EZ_C(48, 48, 48), BorderHover = EZ_C(72, 72, 72), TabActive = EZ_C(40, 40, 40),
        Text = EZ_C(238, 238, 238), TextDim = EZ_C(132, 132, 132),
        Accent = EZ_C(238, 238, 238), AccentDim = EZ_C(179, 179, 179),
        Success = EZ_C(238, 238, 238), Warning = EZ_C(240, 180, 90), Error = EZ_C(230, 95, 95), Info = EZ_C(238, 238, 238),
        Radius = 4, RadiusWindow = 8,
    },
    Amethyst = {
        Background = EZ_C(22, 17, 32), Card = EZ_C(29, 23, 42), CardHover = EZ_C(37, 30, 53),
        Border = EZ_C(50, 42, 72), BorderHover = EZ_C(74, 62, 104), TabActive = EZ_C(40, 28, 62),
        Text = EZ_C(238, 232, 248), TextDim = EZ_C(138, 128, 158),
        Accent = EZ_C(192, 132, 252), AccentDim = EZ_C(147, 98, 196),
        Success = EZ_C(115, 200, 150), Warning = EZ_C(240, 180, 90), Error = EZ_C(230, 95, 95), Info = EZ_C(192, 132, 252),
        Radius = 8, RadiusWindow = 12,
    },
    Rose = {
        Background = EZ_C(26, 14, 20), Card = EZ_C(35, 19, 27), CardHover = EZ_C(44, 25, 34),
        Border = EZ_C(62, 34, 48), BorderHover = EZ_C(92, 50, 70), TabActive = EZ_C(52, 22, 38),
        Text = EZ_C(248, 232, 238), TextDim = EZ_C(158, 128, 140),
        Accent = EZ_C(244, 114, 182), AccentDim = EZ_C(190, 80, 138),
        Success = EZ_C(115, 200, 150), Warning = EZ_C(240, 180, 90), Error = EZ_C(230, 95, 95), Info = EZ_C(244, 114, 182),
        Radius = 8, RadiusWindow = 12,
    },
    Aqua = {
        Background = EZ_C(8, 20, 20), Card = EZ_C(12, 27, 27), CardHover = EZ_C(17, 35, 35),
        Border = EZ_C(28, 52, 50), BorderHover = EZ_C(42, 76, 73), TabActive = EZ_C(14, 42, 40),
        Text = EZ_C(226, 242, 240), TextDim = EZ_C(116, 140, 138),
        Accent = EZ_C(45, 212, 191), AccentDim = EZ_C(30, 160, 144),
        Success = EZ_C(45, 212, 191), Warning = EZ_C(240, 180, 90), Error = EZ_C(230, 95, 95), Info = EZ_C(45, 212, 191),
        Radius = 8, RadiusWindow = 12,
    },
    Nocturne = {
        Background = EZ_C(9, 11, 22), Card = EZ_C(14, 17, 30), CardHover = EZ_C(20, 24, 40),
        Border = EZ_C(30, 36, 58), BorderHover = EZ_C(46, 54, 86), TabActive = EZ_C(20, 24, 50),
        Text = EZ_C(228, 232, 246), TextDim = EZ_C(122, 130, 156),
        Accent = EZ_C(129, 140, 248), AccentDim = EZ_C(96, 105, 196),
        Success = EZ_C(115, 200, 150), Warning = EZ_C(240, 180, 90), Error = EZ_C(230, 95, 95), Info = EZ_C(129, 140, 248),
        Radius = 6, RadiusWindow = 10,
    },
    Pumpkin = {
        Background = EZ_C(24, 17, 12), Card = EZ_C(32, 23, 16), CardHover = EZ_C(41, 29, 20),
        Border = EZ_C(58, 42, 28), BorderHover = EZ_C(87, 63, 42), TabActive = EZ_C(52, 36, 20),
        Text = EZ_C(244, 236, 228), TextDim = EZ_C(156, 140, 124),
        Accent = EZ_C(249, 115, 22), AccentDim = EZ_C(194, 87, 14),
        Success = EZ_C(115, 200, 150), Warning = EZ_C(240, 180, 90), Error = EZ_C(230, 95, 95), Info = EZ_C(249, 115, 22),
        Radius = 10, RadiusWindow = 14,
    },
}

local EZ_Theme = {}
for k, v in pairs(EZ_Themes.Default) do EZ_Theme[k] = v end

local EZ_ThemeAliases = {
    default = "Default", padrao = "Default",
    purple = "Purple",
    pitch = "Pitch", escuro = "Pitch", dark = "Pitch",
    light = "Light", claro = "Light",
    ocean = "Ocean", oceano = "Ocean",
    sunset = "Sunset",
    mono = "Mono",
    amethyst = "Amethyst", ametista = "Amethyst",
    rose = "Rose", rosa = "Rose",
    aqua = "Aqua", agua = "Aqua",
    nocturne = "Nocturne", noite = "Nocturne",
    pumpkin = "Pumpkin", abobora = "Pumpkin",
}

local EZ_CurrentThemeName = "Default"
local EZ_AccentMode = "theme"
local EZ_ThemeNames = { "Default", "Purple", "Pitch", "Light", "Ocean", "Sunset", "Mono", "Amethyst", "Rose", "Aqua", "Nocturne", "Pumpkin" }
local EZ_CustomThemes = {}
local EZ_ThemeListListeners = {}
local EZ_Painters = {}
local EZ_PaintersByElement = {}
local EZ_TransSurf = {}
local EZ_TransFactors = {}
local EZ_StrokeSurf = {}
local EZ_Connections = {}
local EZ_ThemeListeners = {}
local EZ_GlobalTransparency = 0
local EZ_ReducedMotion = false
local EZ_LogoAsset = nil
local EZ_LogoLoading = false
local EZ_LogoRequest = 0
local EZ_LogoTask = nil
local EZ_LogoWatchers = {}
local EZ_CurrentWindow = nil
local EZ_ScaleConns = {}
local EZ_MIN_SIZE = Vector2.new(420, 300)
local EZ_Destroying = false
local EZ_DestroyState = { complete = false, focused = {}, notifications = nil, transient = nil, gui = false, notifyGui = false }
local EZ_Windows = {}
local EZ_ServiceConnections = {}
local EZ_TransientGuis = {}
EZ._Windows = EZ_Windows

function EZ:SetReducedMotion(enabled)
    if EZ_Destroyed then return false, "Library was destroyed" end
    if type(enabled) ~= "boolean" then return false, "Expected a boolean" end
    EZ_ReducedMotion = enabled
    for _, window in ipairs(EZ_Windows) do
        if window._motionToggle then window._motionToggle:Set(enabled, true) end
    end
    return true
end

function EZ:GetReducedMotion() return EZ_ReducedMotion end

local function EZ_ConnectGlobal(signal, callback)
    local connection = signal:Connect(function(...)
        if not EZ_Destroyed then callback(...) end
    end)
    EZ_ServiceConnections[connection] = true
    return connection
end

local function EZ_SafeCall(callback, ...)
    if type(callback) ~= "function" then return true end
    local ok, result = pcall(callback, ...)
    if not ok then warn("[Eazy UI] Callback failed: " .. tostring(result)) end
    return ok, result
end





local function EZ_SafeUserCall(callback, ...)
    if type(callback) ~= "function" then return true end
    local caller = coroutine.running()
    if not caller or not coroutine.isyieldable() then return EZ_SafeCall(callback, ...) end
    local args = table.pack(...)
    local finished, waiting = false, false
    local callOk, result
    local started, startErr = pcall(task.spawn, function()
        callOk, result = pcall(callback, table.unpack(args, 1, args.n))
        if not callOk then warn("[Eazy UI] Callback failed: " .. tostring(result)) end
        finished = true
        if waiting and coroutine.status(caller) == "suspended" then
            local ok, err = pcall(task.spawn, caller)
            if not ok then warn("[Eazy UI] Could not resume callback caller: " .. tostring(err)) end
        end
    end)
    if not started then
        warn("[Eazy UI] Callback isolation unavailable; running directly: " .. tostring(startErr))
        return EZ_SafeCall(callback, table.unpack(args, 1, args.n))
    end
    if not finished then
        waiting = true
        repeat coroutine.yield() until finished
    end
    return callOk, result
end

local function EZ_Copy(value)
    if type(value) ~= "table" then return value end
    local copy = {}
    for k, v in pairs(value) do copy[k] = EZ_Copy(v) end
    return copy
end

local EZ_Ease = {
    Fast = TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
    Med = TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
    Slow = TweenInfo.new(0.32, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
    Pop = TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
}

local function EZ_Animate(target, info, properties)
    if EZ_ReducedMotion then
        local duration = math.min(tonumber(info.Time) or 0.05, 0.05)
        info = TweenInfo.new(duration, info.EasingStyle or Enum.EasingStyle.Quart, info.EasingDirection or Enum.EasingDirection.Out)
    end
    return TweenService:Create(target, info, properties)
end

local EZ_Notify = { Position = "BottomRight" }
EZ_Notify.Queue = {}
EZ_Notify.Visible = {}
EZ_Notify.Max = 6

local EZ_HoveredSlider = nil
local EZ_Pointer = { input = nil, move = nil, finish = nil, ready = false }
local function EZ_StartPointer(input, move, finish)
    if EZ_Pointer.finish then EZ_SafeCall(EZ_Pointer.finish) end
    EZ_Pointer.input, EZ_Pointer.move, EZ_Pointer.finish = input, move, finish
    if EZ_Pointer.ready then return end
    EZ_Pointer.ready = true
    EZ_ConnectGlobal(UserInputService.InputChanged, function(event)
        local active = EZ_Pointer.input
        if not active or not EZ_Pointer.move then return end
        if (active.UserInputType == Enum.UserInputType.Touch and event == active) or
           (active.UserInputType == Enum.UserInputType.MouseButton1 and event.UserInputType == Enum.UserInputType.MouseMovement) then
            EZ_SafeCall(EZ_Pointer.move, event)
        end
    end)
    EZ_ConnectGlobal(UserInputService.InputEnded, function(event)
        local active = EZ_Pointer.input
        if active and (event == active or (active.UserInputType == Enum.UserInputType.MouseButton1 and event.UserInputType == Enum.UserInputType.MouseButton1)) then
            local done = EZ_Pointer.finish
            EZ_Pointer.input, EZ_Pointer.move, EZ_Pointer.finish = nil, nil, nil
            EZ_SafeCall(done)
        end
    end)
end
local EZ_CapturingKeybind = nil
local EZ_LastCaptureInput = nil
local EZ_KeybindHandlers, EZ_KeybindDispatcherReady = {}, false
local function EZ_RegisterKeybind(callback)
    table.insert(EZ_KeybindHandlers, callback)
    if EZ_KeybindDispatcherReady then return end
    EZ_KeybindDispatcherReady = true
    EZ_ConnectGlobal(UserInputService.InputBegan, function(input, processed)
        for _, handler in ipairs(EZ_KeybindHandlers) do EZ_SafeCall(handler, input, processed) end
    end)
    EZ_ConnectGlobal(UserInputService.InputEnded, function(input)
        local capture = EZ_CapturingKeybind
        if capture and capture._captureEnded then EZ_SafeCall(capture._captureEnded, input) end
    end)
end
local function EZ_CurrentModifiers(excluded)
    local function down(key) return key ~= excluded and UserInputService:IsKeyDown(key) end
    local result = ""
    if down(Enum.KeyCode.LeftControl) or down(Enum.KeyCode.RightControl) then result = result .. "Ctrl+" end
    if down(Enum.KeyCode.LeftShift) or down(Enum.KeyCode.RightShift) then result = result .. "Shift+" end
    if down(Enum.KeyCode.LeftAlt) or down(Enum.KeyCode.RightAlt) then result = result .. "Alt+" end
    return result
end
local function EZ_ModifierToken(key)
    if key == Enum.KeyCode.LeftControl or key == Enum.KeyCode.RightControl then return "Ctrl+" end
    if key == Enum.KeyCode.LeftShift or key == Enum.KeyCode.RightShift then return "Shift+" end
    if key == Enum.KeyCode.LeftAlt or key == Enum.KeyCode.RightAlt then return "Alt+" end
    return nil
end
local function EZ_UpgradeMinimizeKey(data)
    local entry, meta = data._minimize_key, data._meta
    if type(entry) ~= "table" or type(entry.value) ~= "string" or type(entry.mods) ~= "string" then return end
    if type(meta) == "table" and type(meta.minimizeKeyFormat) == "number" and meta.minimizeKeyFormat >= 2 then return end
    local key = Enum.KeyCode[entry.value]
    local token = key and EZ_ModifierToken(key)
    if not token then return end
    local first, last = entry.mods:find(token, 1, true)
    if first then entry.mods = entry.mods:sub(1, first - 1) .. entry.mods:sub(last + 1) end
end
local EZ_SliderDispatcherReady = false
local function EZ_EnsureSliderDispatcher()
    if EZ_SliderDispatcherReady then return end
    EZ_SliderDispatcherReady = true
    EZ_ConnectGlobal(UserInputService.InputBegan, function(i, p)
        if p or EZ_CapturingKeybind then return end
        local slider = EZ_HoveredSlider
        if not slider or UserInputService:GetFocusedTextBox() then return end
        local left = i.KeyCode == Enum.KeyCode.Left or i.KeyCode == Enum.KeyCode.DPadLeft
        local right = i.KeyCode == Enum.KeyCode.Right or i.KeyCode == Enum.KeyCode.DPadRight
        if not left and not right then return end
        if not slider.isVisible() then
            if EZ_HoveredSlider == slider then EZ_HoveredSlider = nil end
            return
        end
        if left then slider.dec() else slider.inc() end
    end)
end

local function EZ_Paint(fn, element)
    local entry = { fn = fn, element = element }
    table.insert(EZ_Painters, entry)
    if element then
        if not EZ_PaintersByElement[element] then
            EZ_PaintersByElement[element] = {}
        end
        table.insert(EZ_PaintersByElement[element], entry)
    end
    return entry
end

local function EZ_ClearPaintersFor(elementOrElements)
    local elements = typeof(elementOrElements) == "Instance" and { elementOrElements } or elementOrElements
    local removed, any = {}, false
    for _, element in ipairs(elements) do
        local list = EZ_PaintersByElement[element]
        if list then
            for _, entry in ipairs(list) do removed[entry] = true end
            EZ_PaintersByElement[element] = nil
            any = true
        end
    end
    if not any then return end
    local count, write = #EZ_Painters, 1
    for read = 1, count do
        local entry = EZ_Painters[read]
        if not removed[entry] then
            if read ~= write then EZ_Painters[write] = entry end
            write = write + 1
        end
    end
    for i = write, count do EZ_Painters[i] = nil end
end


local function EZ_Connect(element, signal, fn)
    local conn = signal:Connect(function(...)
        if not EZ_Destroyed then fn(...) end
    end)
    if not EZ_Connections[element] then EZ_Connections[element] = {} end
    table.insert(EZ_Connections[element], conn)
    return conn
end

local function EZ_RegTrans(inst, factor)
    local f = factor or 0.55
    table.insert(EZ_TransSurf, inst)
    EZ_TransFactors[inst] = f
    inst.BackgroundTransparency = EZ_GlobalTransparency * f
    return inst
end

local function EZ_OnThemeChange(fn)
    table.insert(EZ_ThemeListeners, fn)
    return fn
end

local EZ_RepaintQueued = false
local function EZ_Repaint()
    if EZ_RepaintQueued then return end
    EZ_RepaintQueued = true
    task.defer(function()
        EZ_RepaintQueued = false
        for i = #EZ_Painters, 1, -1 do
            local entry = EZ_Painters[i]
            local ok = pcall(entry.fn)
            if not ok then table.remove(EZ_Painters, i) end
        end
    end)
end

EZ_OnLocaleChange(function() EZ_Repaint() end)

local function EZ_ColorsEqual(a, b)
    return typeof(a) == "Color3" and typeof(b) == "Color3" and
        math.abs(a.R - b.R) < 0.00001 and math.abs(a.G - b.G) < 0.00001 and math.abs(a.B - b.B) < 0.00001
end

local function EZ_SyncAccentControls(cancelPending)
    for _, window in ipairs(EZ_Windows) do
        local picker = window._accentPicker
        if picker and picker._row and picker._row.Parent and (not EZ_ColorsEqual(picker.Value, EZ_Theme.Accent) or (cancelPending and window._pendingColorUpdates and window._pendingColorUpdates[picker])) then
            picker:Set(EZ_Theme.Accent, true)
        end
    end
end

local function EZ_SetAccentColor(color, useThemeAccent)
    if typeof(color) ~= "Color3" then return false, "Expected a Color3" end
    EZ_AccentMode = useThemeAccent and "theme" or "custom"
    EZ_Theme.Accent = color
    local original = EZ_Themes[EZ_CurrentThemeName] or EZ_Themes.Default
    if EZ_ColorsEqual(color, original.Accent) then
        EZ_Theme.AccentDim = original.AccentDim
    else
        EZ_Theme.AccentDim = EZ_C(math.floor(color.R * 255 * 0.75), math.floor(color.G * 255 * 0.75), math.floor(color.B * 255 * 0.75))
    end
    EZ_Repaint()
    EZ_SyncAccentControls(useThemeAccent)
    return true
end

local function EZ_ApplyThemeAndRepaint(name)
    local clean = tostring(name):lower():gsub("^%s+", ""):gsub("%s+$", "")
    local resolved = EZ_ThemeAliases[clean] or name
    local t = EZ_Themes[resolved] or EZ_Themes.Default
    EZ_CurrentThemeName = resolved
    EZ_AccentMode = "theme"
    for k, v in pairs(t) do EZ_Theme[k] = v end
    if not EZ_Theme.Radius then EZ_Theme.Radius = 6 end
    if not EZ_Theme.RadiusWindow then EZ_Theme.RadiusWindow = 10 end
    EZ_Repaint()
    EZ_SyncAccentControls(true)
    for _, fn in ipairs(EZ_ThemeListeners) do
        pcall(fn, EZ_CurrentThemeName)
    end
end

function EZ:SetTheme(name)
    if EZ_Destroyed then return false, "Library was destroyed" end
    EZ_ApplyThemeAndRepaint(name)
end

function EZ:GetTheme()
    return EZ_CurrentThemeName
end

function EZ:ListThemes()
    return table.clone(EZ_ThemeNames)
end

function EZ:RegisterTheme(name, colors, base)
    if EZ_Destroyed then return false, "Library was destroyed" end
    if type(name) ~= "string" or type(colors) ~= "table" then return false, "Expected a theme name and a table of colors" end
    name = name:gsub("^%s+", ""):gsub("%s+$", "")
    if name == "" or #name > 80 then return false, "Invalid theme name" end
    local key = name:lower()
    local existing = EZ_ThemeAliases[key]
    if existing and not EZ_CustomThemes[existing] then return false, "A built-in theme or alias already uses this name" end
    if existing then name = existing end
    local baseName = type(base) == "string" and (EZ_ThemeAliases[base:lower()] or base) or "Default"
    local parent = EZ_Themes[baseName]
    if not parent then return false, "Unknown base theme" end
    local result = {}
    for k, v in pairs(parent) do result[k] = v end
    for k, v in pairs(colors) do
        if EZ_Themes.Default[k] == nil then return false, "Unknown theme field: " .. tostring(k) end
        if typeof(v) ~= typeof(EZ_Themes.Default[k]) then return false, "Invalid value for theme field: " .. tostring(k) end
        if type(v) == "number" and (v ~= v or v < 0 or v > 100) then return false, "Invalid radius: " .. tostring(k) end
        result[k] = v
    end
    if colors.Accent and colors.AccentDim == nil then
        result.AccentDim = Color3.new(colors.Accent.R * 0.75, colors.Accent.G * 0.75, colors.Accent.B * 0.75)
    end
    if not EZ_CustomThemes[name] then table.insert(EZ_ThemeNames, name) end
    EZ_CustomThemes[name] = true
    EZ_Themes[name] = result
    EZ_ThemeAliases[key] = name
    for _, fn in ipairs(EZ_ThemeListListeners) do pcall(fn, table.clone(EZ_ThemeNames)) end
    if EZ_CurrentThemeName == name then EZ_ApplyThemeAndRepaint(name) end
    return true
end

function EZ:SetAccent(color)
    if EZ_Destroyed then return false, "Library was destroyed" end
    return EZ_SetAccentColor(color)
end

EZ.Compat = {
    files = (writefile and readfile and isfile) and true or false,
    folders = (makefolder and isfolder) and true or false,
    list = listfiles and true or false,
    hui = gethui and true or false,
    protect = protectgui and true or false,
    http = request and true or false,
    hooks = hookmetamethod and true or false,
}

local EZ_DefaultLogoUrl = "https://raw.githubusercontent.com/akiradv/eazyuilib/3bc2a6f72ddd57e9a603dacf0501e7171b29e296/assets/logonobg.png"
local EZ_DefaultLogoData = "iVBORw0KGgoAAAANSUhEUgAAAQsAAAE6CAYAAAABc3daAAAACXBIWXMAAAsTAAALEwEAmpwYAAAAAXNSR0IArs4c6QAAAARnQU1BAACxjwv8YQUAAAAOdEVYdFNvZnR3YXJlAEZpZ21hnrGWYwAABWpJREFUeAHt3NFRI0cUQNGWi3/IYJWBCWlDWWdiZ+AUnIGdgTORh7XGKyiJvawRmpHOqepqSRR/cKv7IbTZTQbAd/w0AAKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxABKxAJK7waV92Ww2vwxYOCcLIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELIBELILkbwFXZ7XbbaXuY1rx/Ong87182m81v4w3EAlbgSADux/MAzI8fxpmIBVzIFID5l3u7X/fjeRAO94sTC3hnr1wDnjyObyeAs50CzkEsIDhxCtiOD7wGXJpYcLPWdg24NLHg6py4BrwMw1WfAs5BLFiN/UlgO/699x9eAx72r43hFHA2YsFinIjB/NxJ4MLEgg9zcD0QgxUSC97NkRg8HjwXg5UTCzIxuG1iwX9exODw/wnEALG4Jd+JwXbAK8TiiuxjMC8x4F2JxYqciMHhgrMRiwURA5ZMLC7v8xSJz0MMWDixuLztgBXwGZxAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAIhZAcje4tF/3Cz7SX+ONxOLy/t5sNn8MWDjXECARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyARCyC5GwAHdrvddtoepvU4rftpfX0uFnBDphA8RWC7X5/2++Fr21PfKxZwJfYhmE8ET/scg3nNX/8hYgEr8EoIDl/74RAUYgELsJ8TzOt+PD8RPK2zhqAQCzizUwPD8e1EsB0rIBbwPxyE4Gk/djXYjishFnDCuQeGayMW3KQlDAzXRiy4Si8GhsfeTyAEbyQWrM61DAzXRixYlFsaGK6NWPBhXrzV+NjAcDtYLLHgXRgYXj+xIHllYCgEN0IsODUwnJc5AV+JxZXzlwPei1is2JGB4c8jfjYBvJVYLJSBIUuzmX4od4NL+n1afw4hYOHEAkh8ujeQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQiAWQ/APUH6mCV+sc5wAAAABJRU5ErkJggg=="

local function EZ_DecodeLogo(value)
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local bytes, accumulator, bits = {}, 0, 0
    for i = 1, #value do
        local character = value:sub(i, i)
        if character == "=" then break end
        local index = alphabet:find(character, 1, true)
        if not index then return nil end
        accumulator = accumulator * 64 + index - 1
        bits = bits + 6
        if bits >= 8 then
            bits = bits - 8
            local divisor = 2 ^ bits
            table.insert(bytes, string.char(math.floor(accumulator / divisor)))
            accumulator = accumulator % divisor
        end
    end
    return table.concat(bytes)
end

local function EZ_SetLogoAsset(asset)
    if type(asset) ~= "string" or asset == "" then return false end
    EZ_LogoAsset = asset
    for owner, callback in pairs(EZ_LogoWatchers) do
        if owner.Parent then EZ_SafeCall(callback, asset) end
    end
    table.clear(EZ_LogoWatchers)
    return true
end

local function EZ_CancelTask(pending)
    if not pending then return end
    if type(pending) == "thread" and (pending == coroutine.running() or coroutine.status(pending) ~= "suspended") then return end
    pcall(task.cancel, pending)
end

local function EZ_CancelLogoTask()
    local pending = EZ_LogoTask
    EZ_LogoTask = nil
    EZ_CancelTask(pending)
end

local function EZ_LoadLogo(options)
    local supplied = options.LogoAsset
    if type(supplied) == "number" then supplied = "rbxassetid://" .. tostring(supplied) end
    if type(supplied) == "string" and supplied ~= "" then
        EZ_LogoRequest = EZ_LogoRequest + 1
        EZ_CancelLogoTask()
        EZ_LogoLoading = false
        EZ_SetLogoAsset(supplied)
        return
    end
    if options.LoadLogo == false or EZ_LogoAsset or EZ_LogoLoading then return end
    local customAsset = type(getcustomasset) == "function" and getcustomasset or
        (type(getsynasset) == "function" and getsynasset or nil)
    if not customAsset or type(isfile) ~= "function" then return end
    local customUrl = type(options.LogoUrl) == "string" and options.LogoUrl ~= "" and options.LogoUrl or nil
    local url = customUrl or EZ_DefaultLogoUrl
    local maxBytes = math.clamp(tonumber(options.LogoMaxBytes) or 4 * 1024 * 1024, 1024, 16 * 1024 * 1024)
    local hash = 0
    for i = 1, #url do hash = (hash * 131 + string.byte(url, i)) % 2147483647 end
    local filename = type(options.LogoCacheFile) == "string" and options.LogoCacheFile ~= "" and options.LogoCacheFile or
        ("eazyui_logo_" .. tostring(hash) .. ".png")
    local cached, existing = pcall(function()
        if isfile(filename) then return customAsset(filename) end
    end)
    if cached and type(existing) == "string" and existing ~= "" then
        EZ_SetLogoAsset(existing)
        return
    end
    if type(writefile) ~= "function" then return end
    EZ_LogoRequest = EZ_LogoRequest + 1
    local requestId = EZ_LogoRequest
    EZ_LogoLoading = true
    EZ_LogoTask = task.defer(function()
        if EZ_Destroyed or requestId ~= EZ_LogoRequest then return end
        local ok, result = pcall(function()
            local data
            if customUrl then data = game:HttpGet(customUrl) else data = EZ_DecodeLogo(EZ_DefaultLogoData) end
            if type(data) ~= "string" or data:sub(1, 8) ~= string.char(137, 80, 78, 71, 13, 10, 26, 10) then
                error("The logo response is not a PNG image")
            end
            if #data > maxBytes then error("The logo exceeds the configured size limit") end
            if EZ_Destroyed or requestId ~= EZ_LogoRequest then return nil end
            writefile(filename, data)
            return customAsset(filename)
        end)
        if EZ_Destroyed or requestId ~= EZ_LogoRequest then return end
        EZ_LogoTask = nil
        EZ_LogoLoading = false
        if ok and EZ_SetLogoAsset(result) then return end
        table.clear(EZ_LogoWatchers)
        warn("[Eazy UI] Logo could not be loaded; using the built-in mark: " .. tostring(result))
    end)
end

local function EZ_CreateLogo(parent, size, color)
    local root = Instance.new("Frame")
    root.Name = "EZ_Logo"
    root.Size = UDim2.fromOffset(size, size)
    root.BackgroundTransparency = 1
    root.Parent = parent
    local mark = Instance.new("Frame")
    mark.Name = "EZ_LogoFallback"
    mark.AnchorPoint = Vector2.new(0.5, 0.5)
    mark.Position = UDim2.fromScale(0.5, 0.5)
    mark.Size = UDim2.fromScale(0.85, 1)
    mark.BackgroundTransparency = 1
    mark.Parent = root
    local bars = {}
    local function bar(x, y, w, h)
        local part = Instance.new("Frame")
        part.Position = UDim2.fromScale(x, y)
        part.Size = UDim2.fromScale(w, h)
        part.BorderSizePixel = 0
        part.Parent = mark
        table.insert(bars, part)
    end
    bar(0, 0, 0.36, 1)
    bar(0, 0, 1, 0.233)
    bar(0, 0.425, 0.95, 0.22)
    bar(0, 0.77, 1, 0.23)
    local image = Instance.new("ImageLabel")
    image.Name = "EZ_LogoImage"
    image.Size = UDim2.fromScale(1, 1)
    image.BackgroundTransparency = 1
    image.ScaleType = Enum.ScaleType.Fit
    image.Active = false
    image.Image = ""
    image.Visible = false
    image.Parent = root
    local function repaint()
        local shade = color()
        image.ImageColor3 = shade
        for _, part in ipairs(bars) do part.BackgroundColor3 = shade end
    end
    repaint()
    EZ_Paint(repaint, root)
    local fetchConnection
    local function setImage(asset)
        if not image.Parent then return end
        if fetchConnection then fetchConnection:Disconnect(); fetchConnection = nil end
        mark.Visible = false
        image.Image = asset
        image.Visible = true
        if asset:match("^rbxassetid://%d+$") then
            pcall(function()
                local provider = game:GetService("ContentProvider")
                local function updateStatus(status)
                    if not image.Parent or image.Image ~= asset then return end
                    if status == Enum.AssetFetchStatus.Failure then
                        image.Visible = false
                        mark.Visible = true
                    else
                        mark.Visible = false
                        image.Visible = true
                    end
                end
                fetchConnection = provider:GetAssetFetchStatusChangedSignal(asset):Connect(updateStatus)
                updateStatus(provider:GetAssetFetchStatus(asset))
            end)
        end
    end
    if EZ_LogoAsset then
        setImage(EZ_LogoAsset)
    elseif EZ_LogoLoading then
        EZ_LogoWatchers[root] = setImage
    end
    root.Destroying:Connect(function()
        if fetchConnection then fetchConnection:Disconnect(); fetchConnection = nil end
        EZ_LogoWatchers[root] = nil
        EZ_ClearPaintersFor(root)
    end)
    return root
end

local EZ_IconSource = "https://raw.githubusercontent.com/akiradv/eazyuilib/main/icons.lua"
local EZ_IconSets = { lucide = {}, phosphor = {} }
local EZ_IconAliases = {
    home = "house", edit = "pencil", refresh = "refresh-cw", sliders = "sliders-horizontal",
    warning = "triangle-alert", unlock = "lock-open", error = "circle-x", success = "circle-check",
}
local EZ_IconState, EZ_IconTask = "idle", nil
local EZ_IconWatchers = setmetatable({}, { __mode = "k" })

local function EZ_ResolveIcon(icon)
    if type(icon) == "string" then
        if icon:match("^rbxassetid://%d+$") then return icon end
        local set, name = icon:match("^(%w+):(.+)$")
        set, name = (set or "lucide"):lower(), (name or icon):lower():gsub(" ", "-")
        local iconSet = EZ_IconSets[set]
        if not iconSet then return nil end
        local asset = iconSet[name]
        if not asset and set == "lucide" then
            local alias = EZ_IconAliases[name]
            asset = alias and iconSet[alias] or nil
        end
        return asset
    elseif type(icon) == "number" then
        return "rbxassetid://" .. tostring(icon)
    end
    return nil
end

local function EZ_SetIconImage(image, icon)
    local asset = EZ_ResolveIcon(icon)
    image.Image = asset or ""
    local placeholder = image:FindFirstChild("EZ_IconPlaceholder")
    if asset then
        image.BackgroundTransparency = 1
        if placeholder then placeholder:Destroy() end
    else
        image.BackgroundColor3 = EZ_Theme.TextDim
        image.BackgroundTransparency = 0.7
        if not placeholder then
            placeholder = Instance.new("UICorner")
            placeholder.Name = "EZ_IconPlaceholder"
            placeholder.CornerRadius = UDim.new(0, 3)
            placeholder.Parent = image
        end
    end
    if EZ_IconState == "loading" and type(icon) == "string" and not icon:match("^rbxassetid://%d+$") then
        EZ_IconWatchers[image] = icon
    else
        EZ_IconWatchers[image] = nil
    end
end

local function EZ_LoadIconList()
    if EZ_IconState ~= "idle" then return end
    EZ_IconState = "loading"
    EZ_IconTask = task.defer(function()
        local ok, source = pcall(function() return game:HttpGet(EZ_IconSource) end)
        if EZ_Destroyed then return end
        local icons, count = {}, 0
        if ok and type(source) == "string" and #source <= 2 * 1024 * 1024 then


            for name, asset in source:gmatch('%[%s*"([%w_%-]+)"%s*%]%s*=%s*"(rbxassetid://%d+)"') do
                icons[name:lower()] = asset
                count = count + 1
            end
        end
        if count > 0 then
            EZ_IconSets.lucide = icons
            EZ_IconState = "ready"
        else
            EZ_IconState = "failed"
            warn("[Eazy UI] Could not load icons.lua; named icons will use placeholders.")
        end
        EZ_IconTask = nil
        local pending = EZ_IconWatchers
        EZ_IconWatchers = setmetatable({}, { __mode = "k" })
        for image, icon in pairs(pending) do
            if image.Parent then EZ_SetIconImage(image, icon) end
        end
        table.clear(pending)
    end)
end

local function EZ_CreateIcon(parent, icon, size)
    local img = Instance.new("ImageLabel")
    img.BackgroundTransparency = 1
    img.Size = UDim2.fromOffset(size or 16, size or 16)
    img.ScaleType = Enum.ScaleType.Fit
    img.Parent = parent
    if type(icon) == "string" and not icon:match("^rbxassetid://%d+$") then EZ_LoadIconList() end
    EZ_SetIconImage(img, icon)
    if icon == "chevron-down" then
        local fallback = Instance.new("Frame")
        fallback.Name = "EZ_IconFallback"
        fallback.Size = UDim2.fromScale(1, 1)
        fallback.BackgroundTransparency = 1
        fallback.BorderSizePixel = 0
        fallback.Active = false
        fallback.Parent = img
        local parts = {}
        local function part(x, y, width, height, rotation)
            local stroke = Instance.new("Frame")
            stroke.AnchorPoint = Vector2.new(0.5, 0.5)
            stroke.Position = UDim2.new(0.5, x, 0.5, y)
            stroke.Size = UDim2.fromOffset(width, height)
            stroke.Rotation = rotation
            stroke.BorderSizePixel = 0
            stroke.Active = false
            stroke.Parent = fallback
            table.insert(parts, stroke)
        end
        part(-2.3, 0, 6, 1.5, 45)
        part(2.3, 0, 6, 1.5, -45)
        local function syncFallback()
            local show = img.Image == ""
            fallback.Visible = show
            if show and img.BackgroundTransparency ~= 1 then img.BackgroundTransparency = 1 end
            local color = img.ImageColor3 or EZ_Theme.TextDim
            for _, stroke in ipairs(parts) do stroke.BackgroundColor3 = color end
        end
        img:GetPropertyChangedSignal("Image"):Connect(syncFallback)
        img:GetPropertyChangedSignal("ImageColor3"):Connect(syncFallback)
        img:GetPropertyChangedSignal("BackgroundTransparency"):Connect(function()
            if img.Image == "" and img.BackgroundTransparency ~= 1 then img.BackgroundTransparency = 1 end
        end)
        syncFallback()
    end
    if EZ_IconWatchers[img] then
        img.Destroying:Connect(function() EZ_IconWatchers[img] = nil end)
    end
    return img
end

local EZ_Visual = {
    RowInset = 16,
    RowHeight = 54,
    ControlText = 14,
    DetailText = 12,
    SectionHeight = 38,
    SectionPadding = 4,
    SectionTitleText = 12,
}
local EZ_TITLEBAR_HEIGHT = 54
local EZ_NOTIFY_WIDTH = 300
local EZ_ConfigFolder = "EazyUI_Configs"

local function EZ_KeyFilePath(configId)
    local safeId = tostring(configId or "global"):gsub("[^%w%-_]", "_")
    return "eazyui_key_" .. safeId .. ".json"
end

local function EZ_RandName(base)
    return base .. "_" .. tostring(math.random(10000000, 99999999))
end

local function EZ_GuiParent()
    if type(gethui) == "function" then
        local ok, parent = pcall(gethui)
        if ok and parent then return parent end
    end
    local playerGui
    pcall(function()
        local player = game:GetService("Players").LocalPlayer
        if player then playerGui = player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui") end
    end)
    return playerGui or CoreGui
end

local function EZ_InitGui(gui, order)
    gui.DisplayOrder = 1000 + order
    local applied = pcall(function() gui.OnTopOfCoreBlur = true end)
    if applied then
        local readable, value = pcall(function() return gui.OnTopOfCoreBlur end)
        if readable and value == false then applied = false end
    end
    if not applied and type(sethiddenproperty) == "function" then
        applied = pcall(sethiddenproperty, gui, "OnTopOfCoreBlur", true)
        if applied and type(gethiddenproperty) == "function" then
            local readable, value = pcall(gethiddenproperty, gui, "OnTopOfCoreBlur")
            if readable and value == false then applied = false end
        end
    end
    if not applied and type(setscriptable) == "function" and type(isscriptable) == "function" then
        local known, previous = pcall(isscriptable, gui, "OnTopOfCoreBlur")
        if known and type(previous) == "boolean" then
            local opened = pcall(setscriptable, gui, "OnTopOfCoreBlur", true)
            if opened then pcall(function() gui.OnTopOfCoreBlur = true end) end
            pcall(setscriptable, gui, "OnTopOfCoreBlur", previous)
        end
    end
    gui.Parent = EZ_GuiParent()
    if protectgui then pcall(function() protectgui(gui) end) end
end

local function EZ_Clamp(v, lo, hi) return math.clamp(v, lo, hi) end
local function EZ_ResponsiveMinimum(base, available)
    return math.min(base, available, math.max(1, available - 96))
end

local function EZ_Snap(v, minimum, maximum, step)
    v = EZ_Clamp(tonumber(v) or minimum, minimum, maximum)
    if step <= 0 then return v end
    local snapped = minimum + math.floor((v - minimum) / step + 0.5) * step
    return EZ_Clamp(snapped, minimum, maximum)
end

local function EZ_NumberPrecision(number)
    local decimals, scaled = 0, math.abs(number)
    while decimals < 15 do
        local difference = math.abs(scaled - math.floor(scaled + 0.5))
        local tolerance = math.max(1, scaled) * 0.000000000000002
        if difference <= tolerance and (scaled == 0 or scaled >= 0.5) then break end
        decimals = decimals + 1
        scaled = scaled * 10
    end
    return decimals
end

local function EZ_FormatStep(value, step)
    local decimals = math.max(EZ_NumberPrecision(step), EZ_NumberPrecision(value))
    local text = string.format("%." .. decimals .. "f", value)
    if value ~= 0 and tonumber(text) == 0 then return string.format("%.15g", value) end
    return text
end

local EZ_SearchParents = {}
local EZ_SearchRefresh = {}
local EZ_SearchAccents = {
    ["á"] = "a", ["à"] = "a", ["â"] = "a", ["ã"] = "a", ["ä"] = "a", ["Á"] = "a", ["À"] = "a", ["Â"] = "a", ["Ã"] = "a", ["Ä"] = "a",
    ["é"] = "e", ["è"] = "e", ["ê"] = "e", ["ë"] = "e", ["É"] = "e", ["È"] = "e", ["Ê"] = "e", ["Ë"] = "e",
    ["í"] = "i", ["ì"] = "i", ["î"] = "i", ["ï"] = "i", ["Í"] = "i", ["Ì"] = "i", ["Î"] = "i", ["Ï"] = "i",
    ["ó"] = "o", ["ò"] = "o", ["ô"] = "o", ["õ"] = "o", ["ö"] = "o", ["Ó"] = "o", ["Ò"] = "o", ["Ô"] = "o", ["Õ"] = "o", ["Ö"] = "o",
    ["ú"] = "u", ["ù"] = "u", ["û"] = "u", ["ü"] = "u", ["Ú"] = "u", ["Ù"] = "u", ["Û"] = "u", ["Ü"] = "u",
    ["ç"] = "c", ["Ç"] = "c", ["ñ"] = "n", ["Ñ"] = "n",
}
local function EZ_SearchText(value)
    local text = tostring(value or ""):lower()
    return (text:gsub("[\194-\244][\128-\191]*", function(c) return EZ_SearchAccents[c] or c end))
end
local EZ_UpperAccents = {
    ["á"] = "Á", ["à"] = "À", ["â"] = "Â", ["ã"] = "Ã", ["ä"] = "Ä", ["ç"] = "Ç",
    ["é"] = "É", ["è"] = "È", ["ê"] = "Ê", ["ë"] = "Ë", ["í"] = "Í", ["ì"] = "Ì", ["î"] = "Î", ["ï"] = "Ï",
    ["ó"] = "Ó", ["ò"] = "Ò", ["ô"] = "Ô", ["õ"] = "Õ", ["ö"] = "Ö", ["ñ"] = "Ñ",
    ["ú"] = "Ú", ["ù"] = "Ù", ["û"] = "Û", ["ü"] = "Ü",
}
local function EZ_Upper(value)
    return (tostring(value or ""):upper():gsub("[\194-\244][\128-\191]*", function(c) return EZ_UpperAccents[c] or c end))
end
local function EZ_SetSearchText(row, title, description, originalTitle, originalDescription)
    if not row then return end
    local displayTitle, displayDescription = tostring(title or ""), tostring(description or "")
    local previousTitle, previousDescription = row:GetAttribute("EZ_SearchTitle"), row:GetAttribute("EZ_SearchDescription")
    row:SetAttribute("EZ_SearchTitle", displayTitle)
    row:SetAttribute("EZ_SearchDescription", displayDescription)
    local text = displayTitle .. " " .. displayDescription .. " " .. EZ_SearchOriginal(originalTitle) .. " " .. EZ_SearchOriginal(originalDescription)
    if row:GetAttribute("EZ_SearchText") == text and previousTitle == displayTitle and previousDescription == displayDescription then return end
    row:SetAttribute("EZ_SearchText", text)
    row:SetAttribute("EZ_SearchFolded", EZ_SearchText(text))
    local refresh = EZ_SearchRefresh[row]
    if refresh then refresh() end
end
local function EZ_LayoutChild(parent, child, skipSearch)
    local order = (parent:GetAttribute("EZ_LayoutOrder") or 0) + 1
    parent:SetAttribute("EZ_LayoutOrder", order)
    child.LayoutOrder = order
    child.Parent = parent
    local register = EZ_SearchParents[parent]
    if register and not skipSearch then register(child) end
end

local function EZ_Normalize(a, b)
    if type(a) == "string" then
        b = type(b) == "table" and b or {}
        b.Title = b.Title or a
        return b
    end
    return type(a) == "table" and a or {}
end

local EZ_Environment
local function EZ_TryEnvironment(candidate)
    if type(candidate) ~= "table" then return false end
    local ok = pcall(function()
        if type(candidate.EazyUIInstances) ~= "table" then candidate.EazyUIInstances = {} end
        candidate.EazyUI = candidate.EazyUI
    end)
    if ok then EZ_Environment = candidate end
    return ok
end
pcall(function() if type(getgenv) == "function" then EZ_TryEnvironment(getgenv()) end end)
if not EZ_Environment then pcall(function() EZ_TryEnvironment(shared) end) end
if not EZ_Environment then pcall(function() EZ_TryEnvironment(_G) end) end
EZ.Compat.instances = EZ_Environment ~= nil
local EZ_PreviousInstance = EZ_Environment and EZ_Environment.EazyUI or nil
local EZ_InstanceRegistry
if EZ_Environment then
    EZ_InstanceRegistry = EZ_Environment.EazyUIInstances
    if EZ_PreviousInstance then
        local found = false
        for _, instance in ipairs(EZ_InstanceRegistry) do if instance == EZ_PreviousInstance then found = true; break end end
        if not found then table.insert(EZ_InstanceRegistry, EZ_PreviousInstance) end
    end
end
local EZ_InstancePrepared = false
local function EZ_PrepareInstance(allowMultiple)
    if EZ_InstancePrepared then return 0 end
    EZ_InstancePrepared = true
    local previous = {}
    if EZ_InstanceRegistry then
        for _, instance in ipairs(EZ_InstanceRegistry) do
            if instance ~= EZ and type(instance) == "table" and type(instance.Destroy) == "function" then table.insert(previous, instance) end
        end
    elseif EZ_PreviousInstance and EZ_PreviousInstance ~= EZ then
        table.insert(previous, EZ_PreviousInstance)
    end
    if not allowMultiple then
        local failures = {}
        for _, instance in ipairs(previous) do
            local ok, result, reason = pcall(instance.Destroy, instance)
            local failure
            if not ok then
                failure = tostring(result)
            elseif result == false then
                failure = tostring(reason or "Cleanup is already in progress")
            elseif EZ_InstanceRegistry then
                local tracked = false
                for _, registered in ipairs(EZ_InstanceRegistry) do
                    if registered == instance then tracked = true; break end
                end
                if tracked then
                    if result == true or type(instance._Windows) ~= "table" then
                        for i = #EZ_InstanceRegistry, 1, -1 do
                            if EZ_InstanceRegistry[i] == instance then table.remove(EZ_InstanceRegistry, i) end
                        end
                    else
                        failure = "Previous execution did not confirm cleanup and remains registered"
                    end
                end
            end
            if failure then
                warn("[Eazy UI] Could not close a previous execution: " .. failure)
                table.insert(failures, failure)
            end
        end
        pcall(function()
            if EZ_Environment and EZ_Environment.EazyUI == nil then EZ_Environment.EazyUI = EZ end
        end)
        EZ_PreviousInstance = nil
        if #failures > 0 then
            EZ_InstancePrepared = false
            return 0, table.concat(failures, "; ")
        end
        return 0
    end
    EZ_PreviousInstance = nil
    return #previous
end

local EZ_Gui = Instance.new("ScreenGui")
EZ_Gui.Name = EZ_RandName("UI")
EZ_Gui.ResetOnSpawn = false
EZ_Gui.IgnoreGuiInset = true
EZ_Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
EZ_InitGui(EZ_Gui, 0)

EZ_Notify.Gui = Instance.new("ScreenGui")
EZ_Notify.Gui.Name = EZ_RandName("Notify")
EZ_Notify.Gui.ResetOnSpawn = false
EZ_Notify.Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
EZ_InitGui(EZ_Notify.Gui, 100)

EZ_Notify.Container = Instance.new("Frame")
EZ_Notify.Container.Size = UDim2.fromOffset(EZ_NOTIFY_WIDTH, 600)
EZ_Notify.Container.BackgroundTransparency = 1
EZ_Notify.Container.Parent = EZ_Notify.Gui

EZ_Notify.Layout = Instance.new("UIListLayout")
EZ_Notify.Layout.Padding = UDim.new(0, 8)
EZ_Notify.Layout.Parent = EZ_Notify.Container

function EZ_Notify.UpdatePosition()
    local viewport = Vector2.new(1280, 720)
    pcall(function() viewport = workspace.CurrentCamera.ViewportSize end)
    EZ_NOTIFY_WIDTH = math.min(300, math.max(1, viewport.X - 32))
    EZ_Notify.Container.Size = UDim2.new(0, EZ_NOTIFY_WIDTH, 1, -40)
    for _, entry in ipairs(EZ_Notify.Visible) do
        if not entry.closed and entry.holder and entry.holder.Parent then
            if entry.resize then
                entry.resize(EZ_NOTIFY_WIDTH)
            else
                entry.holder.Size = UDim2.fromOffset(EZ_NOTIFY_WIDTH, entry.height)
                if entry.card then entry.card.Size = UDim2.fromOffset(EZ_NOTIFY_WIDTH, entry.height) end
            end
        end
    end
    local insetY = 0
    pcall(function()
        local top, bottom = GuiService:GetGuiInset()
        insetY = (top and top.Y or 0) + (bottom and bottom.Y or 0)
    end)
    local available = math.max(1, viewport.Y - insetY - 40)
    local function usedHeight()
        local height = 0
        for _, entry in ipairs(EZ_Notify.Visible) do height = height + entry.height + 8 end
        return height
    end
    while #EZ_Notify.Visible > 1 and usedHeight() - 8 > available do
        local oldest = EZ_Notify.Visible[1]
        if oldest and oldest.destroy then oldest.destroy("Overflow") else break end
        if EZ_Destroyed then break end
    end
    local pos = EZ_Notify.Position
    if pos == "BottomRight" then
        EZ_Notify.Container.AnchorPoint = Vector2.new(1, 1)
        EZ_Notify.Container.Position = UDim2.new(1, -20, 1, -20)
        EZ_Notify.Layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
        EZ_Notify.Layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    elseif pos == "BottomLeft" then
        EZ_Notify.Container.AnchorPoint = Vector2.new(0, 1)
        EZ_Notify.Container.Position = UDim2.new(0, 20, 1, -20)
        EZ_Notify.Layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
        EZ_Notify.Layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    elseif pos == "TopRight" then
        EZ_Notify.Container.AnchorPoint = Vector2.new(1, 0)
        EZ_Notify.Container.Position = UDim2.new(1, -20, 0, 20)
        EZ_Notify.Layout.VerticalAlignment = Enum.VerticalAlignment.Top
        EZ_Notify.Layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    elseif pos == "TopLeft" then
        EZ_Notify.Container.AnchorPoint = Vector2.new(0, 0)
        EZ_Notify.Container.Position = UDim2.new(0, 20, 0, 20)
        EZ_Notify.Layout.VerticalAlignment = Enum.VerticalAlignment.Top
        EZ_Notify.Layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    end
end
EZ_OnLocaleChange(EZ_Notify.UpdatePosition)
EZ_Notify.UpdatePosition()

local function EZ_AddStroke(parent, color, thickness, owner, colorProvider)
    local s = Instance.new("UIStroke")
    s.Color = colorProvider and colorProvider() or color or EZ_Theme.Border
    local fixedColor = color and color ~= EZ_Theme.Border and color or nil
    s.Thickness = thickness or 1
    local isTextObj = parent:IsA("TextBox") or parent:IsA("TextLabel") or parent:IsA("TextButton")
    s.ApplyStrokeMode = isTextObj and Enum.ApplyStrokeMode.Border or Enum.ApplyStrokeMode.Contextual
    s.Parent = parent
    table.insert(EZ_StrokeSurf, s)
    s.Transparency = 0.72
    EZ_Paint(function()
        if colorProvider then
            s.Color = colorProvider()
        elseif isTextObj and parent:IsA("TextBox") then
            if UserInputService:GetFocusedTextBox() ~= parent then s.Color = EZ_Theme.Border end
        else
            s.Color = fixedColor or EZ_Theme.Border
        end
    end, owner or parent)
    return s
end

local function EZ_AddRadius(parent, radius, owner)
    local c = Instance.new("UICorner")
    local themeField = radius == "Window" and "RadiusWindow" or (radius == "Theme" and "Radius" or nil)
    c.CornerRadius = UDim.new(0, themeField and EZ_Theme[themeField] or radius or EZ_Theme.Radius)
    c.Parent = parent
    if themeField then
        EZ_Paint(function() c.CornerRadius = UDim.new(0, EZ_Theme[themeField]) end, owner or parent)
    end
    return c
end

local function EZ_ApplyTransparency(t)
    EZ_GlobalTransparency = EZ_Clamp(t, 0, 0.9)
    for _, inst in ipairs(EZ_TransSurf) do
        if inst.Parent then
            inst.BackgroundTransparency = EZ_GlobalTransparency * (EZ_TransFactors[inst] or 0.55)
        end
    end
    for _, s in ipairs(EZ_StrokeSurf) do
        if s.Parent then
            s.Transparency = EZ_Clamp(0.72 + EZ_GlobalTransparency * 0.1, 0, 1)
        end
    end
    for _, window in ipairs(EZ_Windows) do
        if window._refreshTabTransparency then window:_refreshTabTransparency() end
    end
end

local EZ_DropdownPopup = Instance.new("Frame")
EZ_DropdownPopup.Name = "EZ_DropdownPopup"
EZ_DropdownPopup.BackgroundColor3 = EZ_Theme.Card:Lerp(EZ_Theme.Background, 0.25)
EZ_DropdownPopup.BorderSizePixel = 0
EZ_DropdownPopup.ClipsDescendants = true
EZ_DropdownPopup.Visible = false
EZ_DropdownPopup.ZIndex = 60
EZ_DropdownPopup.Parent = EZ_Gui
EZ_AddStroke(EZ_DropdownPopup, EZ_Theme.BorderHover, 1, EZ_DropdownPopup, function() return EZ_Theme.BorderHover end)
EZ_AddRadius(EZ_DropdownPopup, 10)
EZ_RegTrans(EZ_DropdownPopup)
EZ_Paint(function()
    EZ_DropdownPopup.BackgroundColor3 = EZ_Theme.Card:Lerp(EZ_Theme.Background, 0.25)
end)

local EZ_DropdownList = Instance.new("ScrollingFrame")
EZ_DropdownList.Size = UDim2.new(1, 0, 1, 0)
EZ_DropdownList.BackgroundTransparency = 1
EZ_DropdownList.ClipsDescendants = true
EZ_DropdownList.ZIndex = 61
EZ_DropdownList.ScrollBarThickness = 3
EZ_DropdownList.ScrollBarImageColor3 = EZ_Theme.BorderHover
EZ_DropdownList.AutomaticCanvasSize = Enum.AutomaticSize.Y
EZ_DropdownList.CanvasSize = UDim2.new(0, 0, 0, 0)
EZ_DropdownList.Visible = false
EZ_DropdownList.Parent = EZ_DropdownPopup

local EZ_DropdownLayout = Instance.new("UIListLayout")
EZ_DropdownLayout.Padding = UDim.new(0, 0)
EZ_DropdownLayout.SortOrder = Enum.SortOrder.LayoutOrder
EZ_DropdownLayout.Parent = EZ_DropdownList

local EZ_DropdownPad = Instance.new("UIPadding")
EZ_DropdownPad.PaddingTop = UDim.new(0, 4)
EZ_DropdownPad.PaddingBottom = UDim.new(0, 4)
EZ_DropdownPad.Parent = EZ_DropdownList

local EZ_DropdownCurrent = nil
local EZ_DropdownTransition = { Version = 0, Tween = nil }
function EZ_DropdownTransition.CancelTween()
    local tween = EZ_DropdownTransition.Tween
    EZ_DropdownTransition.Tween = nil
    if tween then pcall(function() tween:Cancel() end) end
end
function EZ_DropdownTransition.HideBar()
    local state = EZ_DropdownTransition.BarState
    if not state then
        state = { thickness = EZ_DropdownList.ScrollBarThickness, transparency = EZ_DropdownList.ScrollBarImageTransparency }
        EZ_DropdownTransition.BarState = state
    else
        if EZ_DropdownList.ScrollBarThickness ~= 0 then state.thickness = EZ_DropdownList.ScrollBarThickness end
        if EZ_DropdownList.ScrollBarImageTransparency ~= 1 then state.transparency = EZ_DropdownList.ScrollBarImageTransparency end
    end
    EZ_DropdownList.ScrollBarThickness = 0
    EZ_DropdownList.ScrollBarImageTransparency = 1
end
function EZ_DropdownTransition.RestoreBar()
    local state = EZ_DropdownTransition.BarState
    if not state then return end
    EZ_DropdownTransition.BarState = nil
    if EZ_DropdownList.ScrollBarThickness ~= 0 then state.thickness = EZ_DropdownList.ScrollBarThickness end
    if EZ_DropdownList.ScrollBarImageTransparency ~= 1 then state.transparency = EZ_DropdownList.ScrollBarImageTransparency end
    EZ_DropdownList.ScrollBarThickness = state.thickness
    EZ_DropdownList.ScrollBarImageTransparency = state.transparency
end
EZ_Paint(function()
    EZ_DropdownList.ScrollBarImageColor3 = EZ_Theme.BorderHover
    if EZ_DropdownCurrent and EZ_DropdownCurrent.refreshTheme then EZ_DropdownCurrent.refreshTheme() end
end, EZ_DropdownPopup)
EZ_OnLocaleChange(function()
    local search = EZ_DropdownList:FindFirstChild("EZ_DropdownSearch")
    if search then search.PlaceholderText = EZ_Locale.Search end
    if EZ_DropdownCurrent and EZ_DropdownCurrent.refreshOptions then EZ_DropdownCurrent.refreshOptions() end
end)

local function EZ_CloseDropdown(immediate)
    local prev = EZ_DropdownCurrent
    if not prev and not immediate then return end
    EZ_DropdownCurrent = nil
    EZ_DropdownTransition.Version = EZ_DropdownTransition.Version + 1
    local version = EZ_DropdownTransition.Version
    EZ_DropdownTransition.CancelTween()
    EZ_DropdownTransition.HideBar()
    if prev then
        prev.refreshOptions, prev.refreshTheme = nil, nil
        local focused = UserInputService:GetFocusedTextBox()
        if focused and focused:IsDescendantOf(EZ_DropdownPopup) then focused:ReleaseFocus() end
        if prev.sign and prev.sign.Parent then
            EZ_Animate(prev.sign, EZ_Ease.Med, { Rotation = 0 }):Play()
        end
    end
    if immediate then
        EZ_DropdownList.Visible = false
        EZ_DropdownPopup.Visible = false
        return
    end
    local w = EZ_DropdownPopup.Size.X.Offset
    local tween = EZ_Animate(EZ_DropdownPopup, TweenInfo.new(0.15, Enum.EasingStyle.Quint), { Size = UDim2.fromOffset(w, 0) })
    EZ_DropdownTransition.Tween = tween
    tween.Completed:Connect(function(state)
        if state == Enum.PlaybackState.Completed and not EZ_Destroyed and version == EZ_DropdownTransition.Version and not EZ_DropdownCurrent then
            EZ_DropdownList.Visible = false
            EZ_DropdownPopup.Visible = false
            if EZ_DropdownTransition.Tween == tween then EZ_DropdownTransition.Tween = nil end
        end
    end)
    tween:Play()
end

local function EZ_OpenDropdown(entry)
    if not entry or not entry.trigger or not entry.trigger.Parent then return end
    if EZ_DropdownCurrent == entry then
        EZ_CloseDropdown()
        return
    end
    if EZ_DropdownCurrent then
        if EZ_DropdownCurrent.sign and EZ_DropdownCurrent.sign.Parent then
            EZ_Animate(EZ_DropdownCurrent.sign, EZ_Ease.Med, { Rotation = 0 }):Play()
        end
        EZ_DropdownCurrent.refreshOptions, EZ_DropdownCurrent.refreshTheme = nil, nil
    end
    EZ_DropdownCurrent = entry
    EZ_DropdownTransition.Version = EZ_DropdownTransition.Version + 1
    local version = EZ_DropdownTransition.Version
    EZ_DropdownTransition.CancelTween()
    EZ_DropdownTransition.HideBar()
    for _, child in ipairs(EZ_DropdownList:GetChildren()) do
        if child:IsA("TextButton") or child:IsA("TextBox") then child:Destroy() end
    end
    local optionButtons = {}
    local searchBox
    local function filterOptions()
        local q = searchBox and EZ_SearchText(searchBox.Text) or ""
        for _, data in ipairs(optionButtons) do
            local visible = true
            if q ~= "" then
                local display = data.btn.Text
                if not data.folded or data.foldedDisplay ~= display then
                    data.foldedDisplay = display
                    data.folded = EZ_SearchText(EZ_SearchOriginal(data.name) .. " " .. display)
                end
                visible = data.folded:find(q, 1, true) ~= nil
            end
            if data.btn.Visible ~= visible then data.btn.Visible = visible end
        end
        EZ_DropdownList.CanvasPosition = Vector2.new(0, 0)
    end
    entry.refreshOptions = function()
        for _, data in ipairs(optionButtons) do
            local display = entry.getDisplay(data.value)
            data.btn.Text = display
            data.label.Text = display
            data.folded, data.foldedDisplay = nil, nil
        end
        filterOptions()
    end
    local popupScale = math.clamp(tonumber(entry.windowFrame:GetAttribute("EZ_Scale")) or 1, 0.1, 1.2)
    local function px(value) return math.max(1, math.floor(value * popupScale + 0.5)) end
    EZ_DropdownPad.PaddingTop = UDim.new(0, px(4))
    EZ_DropdownPad.PaddingBottom = UDim.new(0, px(4))
    local optionHeight = px(UserInputService.TouchEnabled and 40 or 30)
    if entry.searchable then
        local search = Instance.new("TextBox")
        search.Name = "EZ_DropdownSearch"
        search.Size = UDim2.new(1, 0, 0, optionHeight)
        search.LayoutOrder = 0
        search.BackgroundColor3 = EZ_Theme.Card
        search.BorderSizePixel = 0
        search.Text = ""
        search.PlaceholderText = EZ_Locale.Search
        search.Font = EZ_Brand.FontBody
        search.TextSize = px(13)
        search.TextColor3 = EZ_Theme.Text
        search.PlaceholderColor3 = EZ_Theme.TextDim
        search.TextXAlignment = Enum.TextXAlignment.Left
        search.ClearTextOnFocus = false
        search.ZIndex = 61
        search.Parent = EZ_DropdownList
        searchBox = search
        local sp = Instance.new("UIPadding")
        sp.PaddingLeft = UDim.new(0, px(10))
        sp.Parent = search
        search:GetPropertyChangedSignal("Text"):Connect(filterOptions)
    end
    local values = entry.getValues()
    local function isSelected(v)
        local selected = entry.getValue()
        if type(selected) == "table" then
            for _, sv in ipairs(selected) do if sv == v then return true end end
            return false
        end
        return v == selected
    end
    entry.refreshTheme = function()
        if searchBox then
            searchBox.BackgroundColor3 = EZ_Theme.Background
            searchBox.TextColor3 = EZ_Theme.Text
            searchBox.PlaceholderColor3 = EZ_Theme.TextDim
        end
        for _, data in ipairs(optionButtons) do
            local selected = isSelected(data.value)
            data.btn.TextColor3 = selected and EZ_Theme.Accent or EZ_Theme.Text
            data.label.TextColor3 = data.btn.TextColor3
            data.btn.BackgroundColor3 = selected and EZ_Theme.TabActive or EZ_Theme.CardHover
            data.btn.BackgroundTransparency = selected and 0.45 or 1
            data.indicator.BackgroundColor3 = EZ_Theme.Accent
            data.indicator.Visible = selected
        end
    end
    for index, v in ipairs(values) do
        local selected = isSelected(v)
        local op = Instance.new("TextButton")
        op.LayoutOrder = index
        op.Size = UDim2.new(1, 0, 0, optionHeight)
        op.BackgroundColor3 = selected and EZ_Theme.TabActive or EZ_Theme.CardHover
        op.BackgroundTransparency = selected and 0.45 or 1
        op.Text = entry.getDisplay(v)
        op.TextTransparency = 1
        op.Font = EZ_Brand.FontBody
        op.TextSize = px(13)
        op.TextColor3 = selected and EZ_Theme.Accent or EZ_Theme.Text
        op.TextXAlignment = Enum.TextXAlignment.Left
        op.TextTruncate = Enum.TextTruncate.AtEnd
        op.AutoButtonColor = false
        op.ZIndex = 61
        op.Parent = EZ_DropdownList
        local optionLabel = Instance.new("TextLabel")
        optionLabel.Name = "EZ_OptionLabel"
        optionLabel.Position = UDim2.fromOffset(px(14), 0)
        optionLabel.Size = UDim2.new(1, -px(28), 1, 0)
        optionLabel.BackgroundTransparency = 1
        optionLabel.Text = op.Text
        optionLabel.Font = op.Font
        optionLabel.TextSize = op.TextSize
        optionLabel.TextColor3 = op.TextColor3
        optionLabel.TextXAlignment = Enum.TextXAlignment.Left
        optionLabel.TextTruncate = Enum.TextTruncate.AtEnd
        optionLabel.ZIndex = 62
        optionLabel.Parent = op
        local selectedDot = Instance.new("Frame")
        selectedDot.Name = "EZ_SelectedDot"
        selectedDot.AnchorPoint = Vector2.new(0, 0.5)
        selectedDot.Position = UDim2.new(0, px(5), 0.5, 0)
        selectedDot.Size = UDim2.fromOffset(px(3), px(14))
        selectedDot.BackgroundColor3 = EZ_Theme.Accent
        selectedDot.BorderSizePixel = 0
        selectedDot.Visible = selected
        selectedDot.ZIndex = 62
        selectedDot.Parent = op
        EZ_AddRadius(selectedDot, px(2))
        table.insert(optionButtons, { btn = op, label = optionLabel, name = tostring(v), value = v, indicator = selectedDot })
        op.MouseEnter:Connect(function()
            EZ_Animate(op, TweenInfo.new(0.1), { BackgroundTransparency = isSelected(v) and 0.25 or 0.2, BackgroundColor3 = isSelected(v) and EZ_Theme.TabActive or EZ_Theme.CardHover }):Play()
            if not isSelected(v) then
                EZ_Animate(op, TweenInfo.new(0.1), { TextColor3 = EZ_Theme.Text }):Play()
                EZ_Animate(optionLabel, TweenInfo.new(0.1), { TextColor3 = EZ_Theme.Text }):Play()
            end
        end)
        op.MouseLeave:Connect(function()
            local nowSelected = isSelected(v)
            local color = nowSelected and EZ_Theme.Accent or EZ_Theme.Text
            EZ_Animate(op, TweenInfo.new(0.1), {
                TextColor3 = color,
                BackgroundColor3 = nowSelected and EZ_Theme.TabActive or EZ_Theme.CardHover,
                BackgroundTransparency = nowSelected and 0.45 or 1
            }):Play()
            EZ_Animate(optionLabel, TweenInfo.new(0.1), { TextColor3 = color }):Play()
        end)
        op.Activated:Connect(function()
            entry.pick(v)
            if not entry.multi then
                EZ_CloseDropdown()
            else
                if entry.refreshTheme then entry.refreshTheme() end
            end
        end)
    end
    local trigPos = entry.trigger.AbsolutePosition
    local trigSize = entry.trigger.AbsoluteSize
    local guiPos = EZ_Gui.AbsolutePosition
    local winPos = entry.windowFrame.AbsolutePosition
    local winSize = entry.windowFrame.AbsoluteSize
    local popH = math.min(#values * optionHeight + px(entry.searchable and (UserInputService.TouchEnabled and 48 or 38) or 8), px(240), math.max(8, winSize.Y - px(12)))
    local popW = math.min(math.max(px(entry.width or 160), trigSize.X), math.max(1, winSize.X - px(12)))
    local winX = winPos.X - guiPos.X
    local winY = winPos.Y - guiPos.Y
    local x = trigPos.X - guiPos.X + trigSize.X - popW
    local y = trigPos.Y - guiPos.Y + trigSize.Y + px(4)
    if y + popH > winY + winSize.Y - px(6) then
        y = trigPos.Y - guiPos.Y - popH - px(4)
    end
    x = EZ_Clamp(x, winX + px(6), winX + winSize.X - popW - px(6))
    y = EZ_Clamp(y, winY + px(6), winY + winSize.Y - popH - px(6))
    EZ_DropdownList.CanvasPosition = Vector2.new(0, 0)
    EZ_DropdownPopup.Position = UDim2.fromOffset(x, y)
    EZ_DropdownList.Visible = true
    EZ_DropdownPopup.Visible = true
    EZ_DropdownPopup.Size = UDim2.fromOffset(popW, 0)
    if entry.sign then
        EZ_Animate(entry.sign, EZ_Ease.Med, { Rotation = 180 }):Play()
    end
    local tween = EZ_Animate(EZ_DropdownPopup, EZ_Ease.Med, { Size = UDim2.fromOffset(popW, popH) })
    EZ_DropdownTransition.Tween = tween
    tween.Completed:Connect(function(state)
        if EZ_DropdownTransition.Tween == tween then
            EZ_DropdownTransition.Tween = nil
            if state == Enum.PlaybackState.Completed and version == EZ_DropdownTransition.Version and EZ_DropdownCurrent == entry and EZ_DropdownPopup.Visible then
                EZ_DropdownTransition.RestoreBar()
            end
        end
    end)
    tween:Play()
end

EZ_ConnectGlobal(UserInputService.InputBegan, function(input, processed)
    if not EZ_DropdownCurrent then return end
    if input.KeyCode == Enum.KeyCode.Escape then
        EZ_CloseDropdown()
        return
    end
    if EZ_DropdownCurrent and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        local current = EZ_DropdownCurrent
        if not current.trigger or not current.trigger.Parent then
            EZ_CloseDropdown(true)
            return
        end
        local pos = input.Position
        local popPos = EZ_DropdownPopup.AbsolutePosition
        local popSize = EZ_DropdownPopup.AbsoluteSize
        local inPopup = pos.X >= popPos.X and pos.X <= popPos.X + popSize.X and pos.Y >= popPos.Y and pos.Y <= popPos.Y + popSize.Y
        local trigPos = current.trigger.AbsolutePosition
        local trigSize = current.trigger.AbsoluteSize
        local inTrig = pos.X >= trigPos.X and pos.X <= trigPos.X + trigSize.X and pos.Y >= trigPos.Y and pos.Y <= trigPos.Y + trigSize.Y
        if not inPopup and not inTrig then
            EZ_CloseDropdown()
        end
    end
end)

local function EZ_ViewportUsable()
    local vp = Vector2.new(1280, 720)
    pcall(function() vp = workspace.CurrentCamera.ViewportSize end)
    local inset, bottom = Vector2.new(0, 0), Vector2.new(0, 0)
    pcall(function()
        local a, b = GuiService:GetGuiInset()
        inset, bottom = a or inset, b or bottom
    end)
    return Vector2.new(math.max(1, vp.X - inset.X - bottom.X), math.max(1, vp.Y - inset.Y - bottom.Y)), inset, bottom
end

local function EZ_MobileViewport(usable)
    return UserInputService.TouchEnabled and (not UserInputService.MouseEnabled or math.min(usable.X, usable.Y) <= 600)
end

local function EZ_AutoViewportScale(usable)
    if EZ_MobileViewport(usable) or (math.min(usable.X, usable.Y) <= 420 and math.max(usable.X, usable.Y) <= 900) then return 0.85 end
    return 1
end

local function EZ_ViewportMargin(usable, frame)
    if EZ_AutoViewportScale(usable) >= 1 then return 24 end
    local padding = frame and math.max(0, tonumber(frame:GetAttribute("EZ_ViewportPadding")) or 0) or 0
    local limit = math.max(8, math.min(usable.X, usable.Y) - 1)
    return math.min(math.max(24, padding * 2), limit)
end

local function EZ_BaseLogicalSize(baseSize, autoScale)
    local widthFactor = autoScale < 1 and 0.95 or 1
    return Vector2.new(baseSize.X * widthFactor / autoScale, baseSize.Y / autoScale)
end

local function EZ_RebaseDesiredSize(frame, autoScale, fallbackSize)
    local previous = tonumber(frame:GetAttribute("EZ_AutoScaleFactor"))
    if previous and previous > 0 and previous ~= autoScale and frame:GetAttribute("EZ_UserResized") then
        local ratio = previous / autoScale
        local width = tonumber(frame:GetAttribute("EZ_DesiredWidth")) or (fallbackSize and fallbackSize.X.Offset)
        local height = tonumber(frame:GetAttribute("EZ_DesiredHeight")) or (fallbackSize and fallbackSize.Y.Offset)
        if width then frame:SetAttribute("EZ_DesiredWidth", width * ratio) end
        if height then frame:SetAttribute("EZ_DesiredHeight", height * ratio) end
    end
    frame:SetAttribute("EZ_AutoScaleFactor", autoScale)
end

local function EZ_ApplyResponsiveScale(frame, baseSize)
    local usable, inset, bottom = EZ_ViewportUsable()
    local margin = EZ_ViewportMargin(usable, frame)
    local autoScale = EZ_AutoViewportScale(usable)
    EZ_RebaseDesiredSize(frame, autoScale, frame.Size)
    local scale = math.clamp(tonumber(frame:GetAttribute("EZ_UserScale")) or 1, 0.8, 1.2) * autoScale
    local maxW, maxH = math.max(1, (usable.X - margin) / scale), math.max(1, (usable.Y - margin) / scale)
    local base = EZ_BaseLogicalSize(baseSize, autoScale)
    local desiredW = frame:GetAttribute("EZ_UserResized") and (frame:GetAttribute("EZ_DesiredWidth") or frame.Size.X.Offset) or base.X
    local desiredH = frame:GetAttribute("EZ_UserResized") and (frame:GetAttribute("EZ_DesiredHeight") or frame.Size.Y.Offset) or base.Y
    frame.Size = UDim2.fromOffset(math.min(math.max(1, desiredW), maxW), math.min(math.max(1, desiredH), maxH))
    local scaler = frame:FindFirstChild("EZ_WindowScale")
    if not scaler then
        scaler = Instance.new("UIScale")
        scaler.Name = "EZ_WindowScale"
        scaler.Parent = frame
    end
    frame:SetAttribute("EZ_Scale", scale)
    if not frame:GetAttribute("EZ_ScaleTweening") then
        scaler.Scale = scale * (tonumber(frame:GetAttribute("EZ_FadeFactor")) or 1)
    end
    if not frame:GetAttribute("EZ_Moved") then
        frame.Position = UDim2.new(0.5, (inset.X - bottom.X) / 2, 0.5, (inset.Y - bottom.Y) / 2)
    end
    return scale
end

local EZ_Canvas = {}
function EZ_Canvas.FrameVisualScale(frame)
    local scaler = frame:FindFirstChild("EZ_WindowScale")
    return math.max(0.01, tonumber(scaler and scaler.Scale) or tonumber(frame:GetAttribute("EZ_Scale")) or 1)
end

function EZ_Canvas.CreateManager(frame, window)
    local manager = { suspended = false }
    local entries, byScroll, snapshots = {}, {}, {}
    local pending, flushQueued, generation, visibilityRefreshQueued = {}, false, 0, false
    local observed = {}
    local beganConnection, changedConnection
    local queuePendingRestore
    local heldBars = {}
    local barAddedConnection, barRemovingConnection
    local function releaseBar(scroll)
        local state = heldBars[scroll]
        if not state then return end
        heldBars[scroll] = nil
        state.thicknessConnection:Disconnect()
        state.transparencyConnection:Disconnect()
        pcall(function()
            if scroll.ScrollBarThickness ~= 0 then state.thickness = scroll.ScrollBarThickness end
            if scroll.ScrollBarImageTransparency ~= 1 then state.transparency = scroll.ScrollBarImageTransparency end
            scroll.ScrollBarThickness = state.thickness
            scroll.ScrollBarImageTransparency = state.transparency
            if not byScroll[scroll] and state.position then scroll.CanvasPosition = state.position end
        end)
    end
    local function holdBar(scroll)
        if heldBars[scroll] or not scroll:IsA("ScrollingFrame") then return end
        local state = {
            thickness = scroll.ScrollBarThickness,
            transparency = scroll.ScrollBarImageTransparency,
            position = scroll.CanvasPosition,
        }
        heldBars[scroll] = state
        state.thicknessConnection = scroll:GetPropertyChangedSignal("ScrollBarThickness"):Connect(function()
            if heldBars[scroll] ~= state then return end
            local value = scroll.ScrollBarThickness
            if value ~= 0 then state.thickness = value; scroll.ScrollBarThickness = 0 end
        end)
        state.transparencyConnection = scroll:GetPropertyChangedSignal("ScrollBarImageTransparency"):Connect(function()
            if heldBars[scroll] ~= state then return end
            local value = scroll.ScrollBarImageTransparency
            if value ~= 1 then state.transparency = value; scroll.ScrollBarImageTransparency = 1 end
        end)
        scroll.ScrollBarThickness = 0
        scroll.ScrollBarImageTransparency = 1
    end
    local function holdBars()
        if not barAddedConnection then
            barAddedConnection = frame.DescendantAdded:Connect(function(node)
                if manager.suspended and node:IsA("ScrollingFrame") and node:IsDescendantOf(frame) then holdBar(node) end
            end)
            barRemovingConnection = frame.DescendantRemoving:Connect(function(node)
                if not heldBars[node] then return end
                task.defer(function()
                    if heldBars[node] and not node:IsDescendantOf(frame) then releaseBar(node) end
                end)
            end)
        end
        for _, node in ipairs(frame:GetDescendants()) do
            if node:IsA("ScrollingFrame") then holdBar(node) end
        end
    end
    local function releaseBars()
        if barAddedConnection then barAddedConnection:Disconnect(); barAddedConnection = nil end
        if barRemovingConnection then barRemovingConnection:Disconnect(); barRemovingConnection = nil end
        for scroll in pairs(heldBars) do releaseBar(scroll) end
    end
    local function actuallyVisible(scroll)
        local current = scroll
        while current and current ~= frame do
            if current:IsA("GuiObject") and not current.Visible then return false end
            current = current.Parent
        end
        return current == frame and frame.Visible
    end

    local function canMeasure(entry)
        return not EZ_Destroyed and frame.Parent and frame.Visible and not manager.suspended and
            not window.Minimized and entry.scroll.Parent and entry.scroll.Visible
    end
    local function updateNow(entry)
        if not canMeasure(entry) then entry.dirty = true; return false end
        local size = entry.layout.AbsoluteContentSize
        if not size or size.Y ~= size.Y then entry.dirty = true; return false end
        local scale = EZ_Canvas.FrameVisualScale(frame)
        local top = entry.padding.PaddingTop.Offset
        local bottom = entry.padding.PaddingBottom.Offset
        local height = math.max(0, math.ceil(size.Y / scale)) + top + bottom
        local canvas = entry.scroll.CanvasSize
        if canvas.X.Scale ~= 0 or canvas.X.Offset ~= 0 or canvas.Y.Scale ~= 0 or canvas.Y.Offset ~= height then
            entry.scroll.CanvasSize = UDim2.fromOffset(0, height)
        end
        entry.dirty = false
        return true
    end
    local function flush()
        flushQueued = false
        local batch = pending
        pending = {}
        for entry in pairs(batch) do updateNow(entry) end
    end
    local function requestCanvas(entry)
        entry.dirty = true
        if not canMeasure(entry) then return end
        pending[entry] = true
        if flushQueued then return end
        flushQueued = true
        task.defer(flush)
    end

    local function disconnectObservers()
        if beganConnection then
            beganConnection:Disconnect()
            EZ_ServiceConnections[beganConnection] = nil
            beganConnection = nil
        end
        if changedConnection then
            changedConnection:Disconnect()
            EZ_ServiceConnections[changedConnection] = nil
            changedConnection = nil
        end
    end
    local function unobserve(snapshot)
        if snapshot then observed[snapshot] = nil end
        if not next(observed) then disconnectObservers() end
    end
    local function stopObserving()
        table.clear(observed)
        disconnectObservers()
    end
    local function cancelFromInput(input, keyboard)
        if not frame.Parent or not frame.Visible or window.Minimized then return end
        local point = input.Position
        for snapshot, entry in pairs(observed) do
            local scroll = entry.scroll
            if actuallyVisible(scroll) then
                local hit = keyboard
                if not hit and point then
                    local pos, size = scroll.AbsolutePosition, scroll.AbsoluteSize
                    hit = point.X >= pos.X and point.X <= pos.X + size.X and
                        point.Y >= pos.Y and point.Y <= pos.Y + size.Y
                end
                if hit then snapshot.cancelled = true end
            end
        end
    end
    local function observe(entry, snapshot)
        if not snapshot or snapshot.cancelled then return end
        observed[snapshot] = entry
        if beganConnection then return end
        beganConnection = EZ_ConnectGlobal(UserInputService.InputBegan, function(input)
            local kind, key = input.UserInputType, input.KeyCode
            if kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch then
                cancelFromInput(input, false)
            elseif key == Enum.KeyCode.Up or key == Enum.KeyCode.Down or key == Enum.KeyCode.PageUp or
                   key == Enum.KeyCode.PageDown or key == Enum.KeyCode.Home or key == Enum.KeyCode.End or
                   key == Enum.KeyCode.DPadUp or key == Enum.KeyCode.DPadDown then
                cancelFromInput(input, true)
            end
        end)
        changedConnection = EZ_ConnectGlobal(UserInputService.InputChanged, function(input)
            if input.UserInputType == Enum.UserInputType.MouseWheel or input.UserInputType == Enum.UserInputType.Touch then
                cancelFromInput(input, false)
            end
        end)
    end
    local function capture(entry)
        local scroll = entry.scroll
        local position = scroll.CanvasPosition
        local atBottom = false
        if position.Y > 0 and scroll.Visible and frame.Visible and scroll.AbsoluteWindowSize.Y > 0 then
            local lastBottom
            for _, child in ipairs(scroll:GetChildren()) do
                if child:IsA("GuiObject") and child.Visible then
                    local y = child.AbsolutePosition.Y + child.AbsoluteSize.Y
                    lastBottom = lastBottom and math.max(lastBottom, y) or y
                end
            end
            if lastBottom then
                local scale = EZ_Canvas.FrameVisualScale(frame)
                local visibleBottom = scroll.AbsolutePosition.Y + scroll.AbsoluteWindowSize.Y
                local paddedBottom = lastBottom + entry.padding.PaddingBottom.Offset * scale
                atBottom = math.abs(visibleBottom - paddedBottom) <= math.max(4, scale * 3)
            end
        end
        return { position = position, atBottom = atBottom }
    end
    local function applySnapshot(entry)
        local snapshot = snapshots[entry]
        if not snapshot then return end
        if snapshot.cancelled then
            snapshots[entry] = nil
            unobserve(snapshot)
            return
        end
        if not canMeasure(entry) then return end
        local scroll = entry.scroll
        local target = snapshot.position
        if snapshot.atBottom then
            local endPosition = math.max(scroll.CanvasSize.Y.Offset, scroll.AbsoluteCanvasSize.Y) + 4
            target = Vector2.new(target.X, endPosition)
        end
        scroll.CanvasPosition = target
        snapshots[entry] = nil
        unobserve(snapshot)
    end
    queuePendingRestore = function(entry)
        local snapshot = snapshots[entry]
        if not snapshot or entry.restoreQueued or not canMeasure(entry) then return end
        if snapshot.cancelled then applySnapshot(entry); return end
        entry.restoreQueued = true
        local serial = generation
        observe(entry, snapshot)
        task.spawn(function()
            task.wait(); task.wait()
            if serial == generation and snapshots[entry] == snapshot and canMeasure(entry) then
                updateNow(entry)
                task.wait()
                if serial == generation and snapshots[entry] == snapshot and canMeasure(entry) then
                    applySnapshot(entry)
                end
            end
            entry.restoreQueued = false
            unobserve(snapshot)
            if snapshots[entry] and snapshots[entry] ~= snapshot then queuePendingRestore(entry) end
        end)
    end

    function manager:Register(scroll, layout, padding)
        local entry = { scroll = scroll, layout = layout, padding = padding, dirty = true }
        table.insert(entries, entry)
        byScroll[scroll] = entry
        if self.suspended then holdBar(scroll) end
        layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() requestCanvas(entry) end)
        scroll:GetPropertyChangedSignal("Visible"):Connect(function()
            entry.visibilityVersion = (entry.visibilityVersion or 0) + 1
            if scroll.Visible then
                requestCanvas(entry)
                queuePendingRestore(entry)
                local version = entry.visibilityVersion
                task.delay(0.05, function()
                    if entry.visibilityVersion == version and scroll.Parent and scroll.Visible then requestCanvas(entry) end
                end)
            end
        end)
        requestCanvas(entry)
    end
    function manager:Forget(scroll)
        local entry = byScroll[scroll]
        local snapshot = entry and snapshots[entry]
        if snapshot then snapshots[entry] = nil; unobserve(snapshot) end
    end
    function manager:GetPosition(scroll)
        local entry = byScroll[scroll]
        local snapshot = entry and snapshots[entry]
        if snapshot and not snapshot.cancelled then return snapshot.position end
        return scroll and scroll.CanvasPosition
    end
    function manager:RestorePosition(scroll, position)
        local entry = byScroll[scroll]
        if not entry or not position then return end
        local previous = snapshots[entry]
        if previous then unobserve(previous) end
        local snapshot = { position = position, atBottom = false }
        snapshots[entry] = snapshot
        if canMeasure(entry) then
            observe(entry, snapshot)
            scroll.CanvasPosition = position
        end
        requestCanvas(entry)
        task.defer(function()
            if snapshots[entry] == snapshot and not snapshot.cancelled and canMeasure(entry) then
                scroll.CanvasPosition = position
            end
        end)
        queuePendingRestore(entry)
    end
    function manager:Suspend()
        generation = generation + 1
        stopObserving()
        for _, entry in ipairs(entries) do
            local previous = snapshots[entry]
            if entry.scroll.Parent and (not previous or previous.cancelled) then
                snapshots[entry] = capture(entry)
            end
        end
        self.suspended = true
        holdBars()
    end
    function manager:WatchRestoration()
        for _, entry in ipairs(entries) do
            local snapshot = snapshots[entry]
            if snapshot and entry.scroll.Visible then observe(entry, snapshot) end
        end
    end
    function manager:Resume(isCurrent)
        generation = generation + 1
        local serial = generation
        self:WatchRestoration()
        task.spawn(function()
            task.wait(); task.wait()
            if serial ~= generation or not isCurrent() then return end
            manager.suspended = false
            releaseBars()
            for _, update in ipairs(window._responsiveItems or {}) do update(window._compact, window._twoColumns) end
            for _, entry in ipairs(entries) do requestCanvas(entry) end
            task.wait(); task.wait()
            if serial ~= generation or not isCurrent() then return end
            for _, entry in ipairs(entries) do updateNow(entry) end
            task.wait()
            if serial ~= generation or not isCurrent() then return end
            for _, entry in ipairs(entries) do
                local snapshot = snapshots[entry]
                if snapshot then
                    if snapshot.cancelled or canMeasure(entry) then applySnapshot(entry) else unobserve(snapshot) end
                end
            end
        end)
    end
    frame:GetPropertyChangedSignal("Visible"):Connect(function()
        if not frame.Visible or manager.suspended or window.Minimized then return end
        for _, entry in ipairs(entries) do
            if entry.dirty then requestCanvas(entry) end
            if snapshots[entry] then queuePendingRestore(entry) end
        end
        if not visibilityRefreshQueued then
            visibilityRefreshQueued = true
            task.delay(0.05, function()
                visibilityRefreshQueued = false
                if not frame.Parent or not frame.Visible or manager.suspended or window.Minimized then return end
                for _, entry in ipairs(entries) do
                    if entry.scroll.Visible then requestCanvas(entry) end
                end
            end)
        end
    end)
    return manager
end

local function EZ_ViewportLimits(frame)
    local origin, screenSize = EZ_Gui.AbsolutePosition, EZ_Gui.AbsoluteSize
    if screenSize.X <= 1 or screenSize.Y <= 1 then
        local ok, area = pcall(function() return GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets) end)
        if ok and area and area.Max.X > area.Min.X and area.Max.Y > area.Min.Y then
            origin = area.Min
            screenSize = area.Max - area.Min
        else
            local usable, inset, bottom = EZ_ViewportUsable()
            origin = Vector2.new(-inset.X, -inset.Y)
            screenSize = Vector2.new(usable.X + inset.X + bottom.X, usable.Y + inset.Y + bottom.Y)
        end
    end
    local padding = math.max(0, tonumber(frame:GetAttribute("EZ_ViewportPadding")) or 0)
    padding = math.min(padding, screenSize.X / 2, screenSize.Y / 2)
    local size = frame.AbsoluteSize
    local minX, minY = origin.X + padding, origin.Y + padding
    local maxX = math.max(minX, origin.X + screenSize.X - size.X - padding)
    local maxY = math.max(minY, origin.Y + screenSize.Y - size.Y - padding)
    return minX, maxX, minY, maxY
end

local function EZ_ClampToViewport(frame)
    local minX, maxX, minY, maxY = EZ_ViewportLimits(frame)
    local abs = frame.AbsolutePosition
    local dx = math.clamp(abs.X, minX, maxX) - abs.X
    local dy = math.clamp(abs.Y, minY, maxY) - abs.Y
    if dx ~= 0 or dy ~= 0 then
        local pos = frame.Position
        frame.Position = UDim2.new(pos.X.Scale, pos.X.Offset + dx, pos.Y.Scale, pos.Y.Offset + dy)
    end
end

local function EZ_CleanupTransientGui(gui)
    local data = EZ_TransientGuis[gui]
    if not data then return end
    EZ_TransientGuis[gui] = nil
    EZ_ClearTextBindings(gui)
    if data.connection then
        if data.connection.Connected then data.connection:Disconnect() end
        EZ_ServiceConnections[data.connection] = nil
    end
    local painterOwners = gui:GetDescendants()
    table.insert(painterOwners, gui)
    EZ_ClearPaintersFor(painterOwners)
    for i = #EZ_TransSurf, 1, -1 do
        local inst = EZ_TransSurf[i]
        if inst:IsDescendantOf(gui) then EZ_TransFactors[inst] = nil; table.remove(EZ_TransSurf, i) end
    end
    for i = #EZ_StrokeSurf, 1, -1 do
        if EZ_StrokeSurf[i]:IsDescendantOf(gui) then table.remove(EZ_StrokeSurf, i) end
    end
end
local function EZ_CloseTransientGui(gui)
    EZ_CleanupTransientGui(gui)
    gui:Destroy()
end
local function EZ_TrackTransientGui(gui, card, width, height)
    local data = {}
    EZ_TransientGuis[gui] = data
    local scaler = Instance.new("UIScale")
    scaler.Name = "EZ_DialogScale"
    scaler.Parent = card
    local function update()
        local usable = EZ_ViewportUsable()
        scaler.Scale = math.min(1, math.max(0.1, (usable.X - 24) / width), math.max(0.1, (usable.Y - 24) / height))
    end
    update()
    pcall(function() data.connection = EZ_ConnectGlobal(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), update) end)
    gui.Destroying:Connect(function() EZ_CleanupTransientGui(gui) end)
end

local function EZ_TopResizeDirection(frame, input)
    if frame:GetAttribute("EZ_ShrinkBusy") then return nil end
    local rightMouse = input.UserInputType == Enum.UserInputType.MouseButton2
    local altMouse = input.UserInputType == Enum.UserInputType.MouseButton1 and
        (UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt) or UserInputService:IsKeyDown(Enum.KeyCode.RightAlt))
    if not rightMouse and not altMouse then return nil end
    local x = input.Position.X - frame.AbsolutePosition.X
    local y = input.Position.Y - frame.AbsolutePosition.Y
    local width = frame.AbsoluteSize.X
    if x < 0 or x > width or y < 0 then return nil end
    if y < 24 and x < 24 then return "NW" end
    if y < 24 and x >= width - 24 then return "NE" end
    if y < 10 then return "N" end
    return nil
end

local function EZ_SamePointer(started, ended)
    return started and (started == ended or
        ((started.UserInputType == Enum.UserInputType.MouseButton1 or started.UserInputType == Enum.UserInputType.MouseButton2) and
            ended.UserInputType == started.UserInputType))
end

local function EZ_OverTitleControl(input, controls)
    if not input.Position then return false end
    for _, control in ipairs(controls) do
        if control.Visible then
            local position, size = control.AbsolutePosition, control.AbsoluteSize
            if input.Position.X >= position.X and input.Position.X < position.X + size.X and
               input.Position.Y >= position.Y and input.Position.Y < position.Y + size.Y then return true end
        end
    end
    return false
end

local function EZ_MakeDraggable(frame, handle, interaction, controls)
    handle.Active = true
    local dragging, start, startPos, startAbsolute, dragInput = false, nil, nil, nil, nil
    local function finish()
        if not dragging then return end
        local finished = dragInput
        dragging, dragInput = false, nil
        if interaction.input == finished then interaction.mode, interaction.input, interaction.cancel = nil, nil, nil end
    end
    local function stop(i)
        if dragging and EZ_SamePointer(dragInput, i) then finish() end
    end
    handle.InputBegan:Connect(function(i)
        if dragging or interaction.mode or EZ_OverTitleControl(i, controls) or EZ_TopResizeDirection(frame, i) then return end
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging, dragInput = true, i
            interaction.mode, interaction.input, interaction.cancel = "drag", i, finish
            start, startPos, startAbsolute = i.Position, frame.Position, frame.AbsolutePosition
            frame:SetAttribute("EZ_Moved", true)
            EZ_CloseDropdown()
        end
    end)
    handle.InputEnded:Connect(stop)
    EZ_ConnectGlobal(UserInputService.InputEnded, stop)
    EZ_ConnectGlobal(UserInputService.InputChanged, function(i)
        if not dragging or not frame.Parent then return end
        if (dragInput.UserInputType == Enum.UserInputType.Touch and i == dragInput) or
           (dragInput.UserInputType == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseMovement) then
            local d = i.Position - start
            local minX, maxX, minY, maxY = EZ_ViewportLimits(frame)
            local x = math.clamp(startAbsolute.X + d.X, minX, maxX) - startAbsolute.X
            local y = math.clamp(startAbsolute.Y + d.Y, minY, maxY) - startAbsolute.Y
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + x, startPos.Y.Scale, startPos.Y.Offset + y)
        end
    end)
end

local EZ_RESIZE_DEFS = {
    { id = "S",  pos = UDim2.new(0, 24, 1, -10), size = UDim2.new(1, -48, 0, 10) },
    { id = "W",  pos = UDim2.new(0, 0, 0, EZ_TITLEBAR_HEIGHT), size = UDim2.new(0, 10, 1, -(EZ_TITLEBAR_HEIGHT + 24)) },
    { id = "E",  pos = UDim2.new(1, -14, 0, EZ_TITLEBAR_HEIGHT), size = UDim2.new(0, 10, 1, -(EZ_TITLEBAR_HEIGHT + 24)) },
    { id = "SW", pos = UDim2.new(0, 0, 1, -24),  size = UDim2.fromOffset(24, 24) },
    { id = "SE", pos = UDim2.new(1, -28, 1, -24),size = UDim2.fromOffset(24, 24) },
}

local function EZ_MakeResizable(frame, titlebar, interaction, controls, baseSize)
    local resizing, direction, startInput, startPoint, startSize, startPos, startAnchor = false, nil, nil, nil, nil, nil, nil
    local function finish()
        if not resizing then return end
        local finished = startInput
        resizing, direction, startInput = false, nil, nil
        if interaction.input == finished then interaction.mode, interaction.input, interaction.cancel = nil, nil, nil end
        if frame.Parent then EZ_ClampToViewport(frame) end
    end
    local function stop(i)
        if resizing and EZ_SamePointer(startInput, i) then finish() end
    end
    local function begin(i, dir, allowRight)
        if resizing or interaction.mode or frame:GetAttribute("EZ_ShrinkBusy") then return end
        if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch and
           not (allowRight and i.UserInputType == Enum.UserInputType.MouseButton2) then return end
        resizing, direction, startInput = true, dir, i
        interaction.mode, interaction.input, interaction.cancel = "resize", i, finish
        startPoint = i.Position
        startSize = Vector2.new(frame.Size.X.Offset, frame.Size.Y.Offset)
        startPos, startAnchor = frame.Position, frame.AnchorPoint
        if not frame:GetAttribute("EZ_UserResized") then
            local base = EZ_BaseLogicalSize(baseSize, tonumber(frame:GetAttribute("EZ_AutoScaleFactor")) or 1)
            frame:SetAttribute("EZ_DesiredWidth", base.X)
            frame:SetAttribute("EZ_DesiredHeight", base.Y)
        end
        frame:SetAttribute("EZ_UserResized", true)
        frame:SetAttribute("EZ_Moved", true)
        EZ_CloseDropdown()
    end
    for _, def in ipairs(EZ_RESIZE_DEFS) do
        local h = Instance.new("Frame")
        h.Name = "EZ_Resize_" .. def.id
        h.Active = true
        h.BackgroundTransparency = 1
        h.Position, h.Size = def.pos, def.size
        h.ZIndex = 200
        h.Parent = frame
        h.InputBegan:Connect(function(i) begin(i, def.id) end)
        h.InputEnded:Connect(stop)
    end
    titlebar.InputBegan:Connect(function(i)
        if EZ_OverTitleControl(i, controls) then return end
        local direction = EZ_TopResizeDirection(frame, i)
        if direction then begin(i, direction, true) end
    end)
    EZ_ConnectGlobal(UserInputService.InputEnded, stop)
    EZ_ConnectGlobal(UserInputService.InputChanged, function(i)
        if not resizing or not frame.Parent then return end
        if frame:GetAttribute("EZ_ShrinkBusy") then finish(); return end
        if not ((startInput.UserInputType == Enum.UserInputType.Touch and i == startInput) or
                ((startInput.UserInputType == Enum.UserInputType.MouseButton1 or startInput.UserInputType == Enum.UserInputType.MouseButton2) and
                 i.UserInputType == Enum.UserInputType.MouseMovement)) then return end
        local usable = EZ_ViewportUsable()
        local scale = frame:GetAttribute("EZ_Scale") or 1
        local margin = EZ_AutoViewportScale(usable) < 1 and EZ_ViewportMargin(usable, frame) or 8
        local maxW, maxH = math.max(1, (usable.X - margin) / scale), math.max(1, (usable.Y - margin) / scale)
        local minW, minH = EZ_ResponsiveMinimum(EZ_MIN_SIZE.X, maxW), EZ_ResponsiveMinimum(EZ_MIN_SIZE.Y, maxH)
        local d = i.Position - startPoint
        local w, hgt, dx, dy = startSize.X, startSize.Y, 0, 0
        if direction:find("E") then w = EZ_Clamp(startSize.X + d.X / scale, minW, maxW); dx = (w - startSize.X) * scale * startAnchor.X end
        if direction:find("W") then w = EZ_Clamp(startSize.X - d.X / scale, minW, maxW); dx = -(w - startSize.X) * scale * (1 - startAnchor.X) end
        if direction:find("S") then hgt = EZ_Clamp(startSize.Y + d.Y / scale, minH, maxH); dy = (hgt - startSize.Y) * scale * startAnchor.Y end
        if direction:find("N") then hgt = EZ_Clamp(startSize.Y - d.Y / scale, minH, maxH); dy = -(hgt - startSize.Y) * scale * (1 - startAnchor.Y) end
        if direction:find("E") or direction:find("W") then frame:SetAttribute("EZ_DesiredWidth", w) end
        if direction:find("S") or direction:find("N") then frame:SetAttribute("EZ_DesiredHeight", hgt) end
        frame.Size = UDim2.fromOffset(w, hgt)
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + dx, startPos.Y.Scale, startPos.Y.Offset + dy)
    end)
end

local function EZ_NewRow(page, height, element, useHitbox)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, height)
    row.BackgroundColor3 = EZ_Theme.CardHover
    row.BackgroundTransparency = 1
    row.BorderSizePixel = 0
    row.ClipsDescendants = true
    EZ_LayoutChild(page, row)
    EZ_AddRadius(row, "Theme")
    local divider = Instance.new("ImageLabel")
    divider.Name = "EZ_RowDivider"
    divider.Position = UDim2.new(0, EZ_Visual.RowInset, 1, -1)
    divider.Size = UDim2.new(1, -2 * EZ_Visual.RowInset, 0, 1)
    divider.BackgroundColor3 = EZ_Theme.Border
    divider.BackgroundTransparency = 0.86
    divider.BorderSizePixel = 0
    divider.Image = ""
    divider.Active = false
    divider.Parent = row

    local hoverTarget = row
    local hitbox = nil
    if useHitbox then
        hitbox = Instance.new("TextButton")
        hitbox.Name = "Hitbox"
        hitbox.Size = UDim2.new(1, 0, 1, 0)
        hitbox.BackgroundTransparency = 1
        hitbox.Text = ""
        hitbox.ZIndex = 2
        hitbox.AutoButtonColor = false
        hitbox.Parent = row
        hoverTarget = hitbox
    end

    local hovering = false
    local hoverTween
    local function setHover(value)
        hovering = value and not (element and element.Disabled)
        if hoverTween then pcall(function() hoverTween:Cancel() end) end
        hoverTween = EZ_Animate(row, EZ_Ease.Fast, { BackgroundTransparency = hovering and (0.68 + EZ_GlobalTransparency * 0.2) or 1 })
        hoverTween:Play()
    end
    if element then
        element._clearRowHover = function()
            hovering = false
            if hoverTween then pcall(function() hoverTween:Cancel() end); hoverTween = nil end
            row.BackgroundTransparency = 1
        end
    end
    EZ_Paint(function()
        if hoverTween then pcall(function() hoverTween:Cancel() end); hoverTween = nil end
        row.BackgroundColor3 = EZ_Theme.CardHover
        row.BackgroundTransparency = hovering and not (element and element.Disabled) and (0.68 + EZ_GlobalTransparency * 0.2) or 1
        divider.BackgroundColor3 = EZ_Theme.Border
    end, element)
    EZ_Connect(hoverTarget, hoverTarget.MouseEnter, function() setHover(true) end)
    EZ_Connect(hoverTarget, hoverTarget.MouseLeave, function() setHover(false) end)
    return row, hitbox
end

local function EZ_RowTitle(row, text, desc, rightPad, element)
    local pad = rightPad or 130
    local hasDescription = desc and desc ~= ""
    local l = Instance.new("TextLabel")
    l.Position = UDim2.fromOffset(EZ_Visual.RowInset, hasDescription and 9 or 0)
    l.Size = hasDescription and UDim2.new(1, -pad, 0, 16) or UDim2.new(1, -pad, 1, 0)
    l.BackgroundTransparency = 1
    l.Text = EZ_TranslateText(text)
    l.Font = EZ_Brand.FontMedium
    l.TextSize = EZ_Visual.ControlText
    l.TextColor3 = EZ_Theme.Text
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.TextTruncate = Enum.TextTruncate.AtEnd
    l.Parent = row
    if element then element._titleLabel = l end
    EZ_Paint(function() l.TextColor3 = EZ_Theme.Text end, element)
    local descriptionLabel
    if hasDescription then
        local d = Instance.new("TextLabel")
        descriptionLabel = d
        d.Position = UDim2.fromOffset(EZ_Visual.RowInset, 27)
        d.Size = UDim2.new(1, -pad, 0, 14)
        d.BackgroundTransparency = 1
        d.Text = EZ_TranslateText(desc)
        d.Font = EZ_Brand.FontBody
        d.TextSize = EZ_Visual.DetailText
        d.TextColor3 = EZ_Theme.TextDim
        d.TextXAlignment = Enum.TextXAlignment.Left
        d.TextTruncate = Enum.TextTruncate.AtEnd
        d.Parent = row
        if element then element._descriptionLabel = d end
        EZ_Paint(function() d.TextColor3 = EZ_Theme.TextDim end, element)
    end
    local function updateSearch()
        EZ_SetSearchText(row, l.Text, descriptionLabel and descriptionLabel.Text or "", text, desc)
    end
    EZ_BindText(l, "Text", text, row, updateSearch)
    if descriptionLabel then EZ_BindText(descriptionLabel, "Text", desc, row, updateSearch) end
    return l, descriptionLabel
end

local function EZ_InstallDisabled(element, row, options, render)
    local initial = options.Disabled == true or options.Enabled == false
    function element:SetDisabled(disabled)
        if EZ_Destroyed or not row.Parent then return false, "Control was destroyed" end
        if type(disabled) ~= "boolean" then return false, "Expected a boolean" end
        self.Disabled = disabled
        row:SetAttribute("EZ_Disabled", disabled)
        if self._titleLabel then self._titleLabel.TextTransparency = disabled and 0.5 or 0 end
        if self._descriptionLabel then self._descriptionLabel.TextTransparency = disabled and 0.5 or 0 end
        if self._clearRowHover then self._clearRowHover() end
        if render then render(disabled) end
        return true
    end
    function element:SetEnabled(enabled)
        if type(enabled) ~= "boolean" then return false, "Expected a boolean" end
        return self:SetDisabled(not enabled)
    end
    function element:IsDisabled() return self.Disabled == true end
    element:SetDisabled(initial)
end

local function EZ_ValidConfigName(name)
    if type(name) ~= "string" then return false end
    if name == "" or name == "_autoload" or #name > 80 or name:match("^%s*$") then return false end
    if name:find("..", 1, true) or name:find('[\\/%c:*?"<>|]') then return false end
    return true
end

local function EZ_ConfigDirectory(configId)
    return EZ_ConfigFolder .. "/" .. tostring(configId)
end
local function EZ_ConfigPath(configId, name)
    return EZ_ConfigDirectory(configId) .. "/" .. name .. ".json"
end
local function EZ_LegacyConfigPath(configId, name)
    return EZ_ConfigFolder .. "/" .. tostring(configId) .. "_" .. name .. ".json"
end
local function EZ_EnsureConfigDirectory(configId)
    if not isfolder(EZ_ConfigFolder) then makefolder(EZ_ConfigFolder) end
    local dir = EZ_ConfigDirectory(configId)
    if not isfolder(dir) then makefolder(dir) end
end

local function EZ_SaveConfig(placeId, configName, data)
    if not EZ_ValidConfigName(configName) then return false, "Invalid config name" end
    if type(writefile) ~= "function" or type(isfolder) ~= "function" or type(makefolder) ~= "function" then
        return false, "Filesystem is unavailable"
    end
    local ok, err = pcall(function()
        EZ_EnsureConfigDirectory(placeId)
        writefile(EZ_ConfigPath(placeId, configName), HttpService:JSONEncode(data))
    end)
    if not ok then return false, tostring(err) end
    return true
end

local function EZ_LoadConfig(placeId, configName)
    if not EZ_ValidConfigName(configName) then return nil, "Invalid config name" end
    if type(readfile) ~= "function" or type(isfile) ~= "function" then return nil, "Filesystem is unavailable" end
    local ok, data = pcall(function()
        local path = EZ_ConfigPath(placeId, configName)
        if not isfile(path) then path = EZ_LegacyConfigPath(placeId, configName) end
        if not isfile(path) then return nil end
        return HttpService:JSONDecode(readfile(path))
    end)
    if not ok then return nil, tostring(data) end
    if type(data) ~= "table" then return nil, "Config not found or invalid" end
    return data
end

local function EZ_DeleteConfig(placeId, configName)
    if not EZ_ValidConfigName(configName) then return false, "Invalid config name" end
    if type(delfile) ~= "function" or type(isfile) ~= "function" then return false, "Filesystem is unavailable" end
    local ok, err = pcall(function()
        local path = EZ_ConfigPath(placeId, configName)
        local legacy = EZ_LegacyConfigPath(placeId, configName)

        if isfile(legacy) then error("Legacy file must be removed manually: " .. legacy) end
        if not isfile(path) then error("Config not found") end
        delfile(path)
    end)
    if not ok then return false, tostring(err) end
    return true
end

local function EZ_ListConfigs(placeId)
    if type(listfiles) ~= "function" or type(isfolder) ~= "function" then return {} end
    local configs, seen = {}, {}
    local function add(name)
        if EZ_ValidConfigName(name) and not seen[name] then seen[name] = true; table.insert(configs, name) end
    end
    local ok, files = pcall(function()
        local dir = EZ_ConfigDirectory(placeId)
        return isfolder(dir) and listfiles(dir) or {}
    end)
    if ok then
        for _, file in ipairs(files) do
            local name = file:match("([^/\\]+)$") or file
            if name:sub(-5) == ".json" then add(name:sub(1, #name - 5)) end
        end
    end

    local legacyOk, legacyFiles = pcall(function()
        return isfolder(EZ_ConfigFolder) and listfiles(EZ_ConfigFolder) or {}
    end)
    if legacyOk then
        local base = tostring(placeId) .. "_"
        for _, file in ipairs(legacyFiles) do
            local name = file:match("([^/\\]+)$") or file
            if name:sub(1, #base) == base and name:sub(-5) == ".json" then add(name:sub(#base + 1, #name - 5)) end
        end
    end
    table.sort(configs)
    return configs
end

local function EZ_AutoloadPath(configId)
    return EZ_ConfigDirectory(configId) .. "/_autoload.json"
end
local function EZ_LegacyAutoloadPath(configId)
    return EZ_ConfigFolder .. "/" .. tostring(configId) .. "__autoload.json"
end
local function EZ_GetAutoloadName(configId)
    if type(readfile) ~= "function" or type(isfile) ~= "function" then return nil end
    local ok, name = pcall(function()
        local path = EZ_AutoloadPath(configId)
        if not isfile(path) then path = EZ_LegacyAutoloadPath(configId) end
        if isfile(path) then
            local data = HttpService:JSONDecode(readfile(path))
            return type(data) == "table" and data.name or nil
        end
        return nil
    end)
    return ok and EZ_ValidConfigName(name) and name or nil
end
local function EZ_SetAutoloadName(configId, name)
    if not EZ_ValidConfigName(name) then return false, "Invalid config name" end
    if type(writefile) ~= "function" or type(isfolder) ~= "function" or type(makefolder) ~= "function" then
        return false, "Filesystem is unavailable"
    end
    local ok, err = pcall(function()
        EZ_EnsureConfigDirectory(configId)
        writefile(EZ_AutoloadPath(configId), HttpService:JSONEncode({ name = name }))
    end)
    if not ok then return false, tostring(err) end
    return true
end

local function EZ_SaveKey(key, duration, filename)
    if not writefile then return false end
    return pcall(function()
        writefile(filename, HttpService:JSONEncode({ key = key, timestamp = os.time(), expiresAt = os.time() + (duration or 86400) }))
    end)
end

local function EZ_ClearKey(filename)
    if not delfile then return false end
    return pcall(function() if isfile(filename) then delfile(filename) end end)
end

local function EZ_LoadKey(filename)
    if not readfile or not isfile then return nil end
    local ok, data = pcall(function()
        if isfile(filename) then
            local d = HttpService:JSONDecode(readfile(filename))
            if d.expiresAt and os.time() > d.expiresAt then EZ_ClearKey(filename) return nil end
            return d.key
        end
        return nil
    end)
    return ok and data or nil
end

local EZ_Startup = {}

function EZ_Startup.ValidateKey(key, validator)
    if not key or key == "" then return false end
    if type(validator) == "function" then
        local success, result = pcall(validator, key)
        return success and result == true
    end
    return false
end

function EZ_Startup.ValidateCachedKey(key, validator)
    if not key or key == "" then return false end
    local resolved, valid, cancelled = false, false, false
    local start = tick()
    local pending = task.spawn(function()
        local result = EZ_Startup.ValidateKey(key, validator)
        if cancelled or EZ_Destroyed or tick() - start >= 5 then return end
        valid, resolved = result, true
    end)
    while not resolved and not EZ_Destroyed and tick() - start < 5 do task.wait(0.05) end
    if not resolved then
        cancelled = true
        EZ_CancelTask(pending)
    end
    return resolved and valid
end

function EZ_Startup.ShowLoadingScreen(title, subtitle, duration)
    local gui = Instance.new("ScreenGui")
    gui.Name = EZ_RandName("Loading")
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    EZ_InitGui(gui, 300)
    local card = Instance.new("Frame")
    card.AnchorPoint = Vector2.new(0.5, 0.5)
    card.Position = UDim2.new(0.5, 0, 0.5, 0)
    card.Size = UDim2.fromOffset(460, 170)
    card.BackgroundColor3 = EZ_Theme.Background
    card.BorderSizePixel = 0
    card.Parent = gui
    EZ_TrackTransientGui(gui, card, 460, 170)
    EZ_AddRadius(card, "Window")
    local cardStroke = EZ_AddStroke(card, EZ_Theme.Border)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 1, 0)
    holder.BackgroundTransparency = 1
    holder.Parent = card
    local lay = Instance.new("UIListLayout")
    lay.FillDirection = Enum.FillDirection.Vertical
    lay.HorizontalAlignment = Enum.HorizontalAlignment.Center
    lay.VerticalAlignment = Enum.VerticalAlignment.Center
    lay.Padding = UDim.new(0, 10)
    lay.Parent = holder
    local letter = Instance.new("CanvasGroup")
    letter.Size = UDim2.fromOffset(58, 58)
    letter.BackgroundTransparency = 1
    letter.GroupTransparency = 1
    letter.Parent = holder
    local loadingLogo = EZ_CreateLogo(letter, 58, function() return EZ_Theme.Accent end)
    loadingLogo.Size = UDim2.fromScale(1, 1)
    local fadeProp = "GroupTransparency"
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.fromOffset(420, 24)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title and EZ_TranslateText(title) or EZ_Locale.Loading
    titleLabel.Font = EZ_Brand.Font
    titleLabel.TextSize = 18
    titleLabel.TextColor3 = EZ_Theme.Text
    titleLabel.TextXAlignment = Enum.TextXAlignment.Center
    titleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    titleLabel.TextTransparency = 1
    titleLabel.Parent = holder
    EZ_Paint(function() titleLabel.TextColor3 = EZ_Theme.Text end, gui)
    local subLabel = Instance.new("TextLabel")
    subLabel.Size = UDim2.fromOffset(420, 18)
    subLabel.BackgroundTransparency = 1
    subLabel.Text = subtitle and EZ_TranslateText(subtitle) or EZ_Locale.PleaseWait
    subLabel.Font = EZ_Brand.FontBody
    subLabel.TextSize = 13
    subLabel.TextColor3 = EZ_Theme.TextDim
    subLabel.TextXAlignment = Enum.TextXAlignment.Center
    subLabel.TextTruncate = Enum.TextTruncate.AtEnd
    subLabel.TextTransparency = 1
    subLabel.Parent = holder
    EZ_Paint(function() subLabel.TextColor3 = EZ_Theme.TextDim end, gui)
    EZ_BindLocaleRefresh(gui, function()
        titleLabel.Text = title and EZ_TranslateText(title) or EZ_Locale.Loading
        subLabel.Text = subtitle and EZ_TranslateText(subtitle) or EZ_Locale.PleaseWait
    end)
    local fadeInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    EZ_Animate(letter, fadeInfo, { [fadeProp] = 0 }):Play()
    EZ_Animate(titleLabel, fadeInfo, { TextTransparency = 0 }):Play()
    EZ_Animate(subLabel, fadeInfo, { TextTransparency = 0 }):Play()
    local loadingDuration = tonumber(duration) or 2
    if loadingDuration ~= loadingDuration then loadingDuration = 2 end
    local loadingEnd = tick() + math.max(0, loadingDuration)
    while not EZ_Destroyed and gui.Parent do
        local remaining = loadingEnd - tick()
        if remaining <= 0 then break end
        task.wait(math.min(remaining, 0.1))
    end
    if EZ_Destroyed or not gui.Parent then return end
    local outInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
    EZ_Animate(letter, outInfo, { [fadeProp] = 1 }):Play()
    EZ_Animate(titleLabel, outInfo, { TextTransparency = 1 }):Play()
    EZ_Animate(subLabel, outInfo, { TextTransparency = 1 }):Play()
    EZ_Animate(card, outInfo, { BackgroundTransparency = 1 }):Play()
    EZ_Animate(cardStroke, outInfo, { Transparency = 1 }):Play()
    local dialogScale = card:FindFirstChild("EZ_DialogScale")
    if dialogScale then EZ_Animate(dialogScale, outInfo, { Scale = dialogScale.Scale * 0.92 }):Play() end
    task.wait(0.32)
    if not EZ_Destroyed then EZ_CloseTransientGui(gui) end
end

function EZ_Startup.ShowDiscordPrompt(invite, callback)
    local gui = Instance.new("ScreenGui")
    gui.Name = EZ_RandName("Discord")
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    EZ_InitGui(gui, 250)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(460, 280)
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame.BackgroundColor3 = EZ_Theme.Background
    frame.BorderSizePixel = 0
    frame.Parent = gui
    EZ_TrackTransientGui(gui, frame, 460, 280)
    EZ_AddStroke(frame, EZ_Theme.Border)
    EZ_AddRadius(frame, "Window")
    EZ_RegTrans(frame)
    EZ_Paint(function() frame.BackgroundColor3 = EZ_Theme.Background end, gui)
    local iconFrame = Instance.new("Frame")
    iconFrame.Size = UDim2.fromOffset(44, 44)
    iconFrame.Position = UDim2.new(0.5, -22, 0, 20)
    iconFrame.BackgroundColor3 = EZ_Theme.Accent
    iconFrame.BorderSizePixel = 0
    iconFrame.Parent = frame
    EZ_AddRadius(iconFrame, 10)
    EZ_Paint(function() iconFrame.BackgroundColor3 = EZ_Theme.Accent end, gui)
    local iconLetter = EZ_CreateLogo(iconFrame, 34, function() return EZ_Theme.Background end)
    iconLetter.Position = UDim2.fromOffset(5, 5)
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -40, 0, 24)
    title.Position = UDim2.new(0.5, 0, 0, 76)
    title.AnchorPoint = Vector2.new(0.5, 0)
    title.BackgroundTransparency = 1
    title.Text = EZ_Locale.JoinDiscord
    title.Font = EZ_Brand.Font
    title.TextSize = 18
    title.TextColor3 = EZ_Theme.Text
    title.TextXAlignment = Enum.TextXAlignment.Center
    title.Parent = frame
    EZ_Paint(function() title.TextColor3 = EZ_Theme.Text end, gui)
    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, -40, 0, 36)
    sub.Position = UDim2.new(0.5, 0, 0, 108)
    sub.AnchorPoint = Vector2.new(0.5, 0)
    sub.BackgroundTransparency = 1
    sub.Text = EZ_Locale.DiscordSubtitle
    sub.Font = EZ_Brand.FontBody
    sub.TextSize = EZ_Visual.DetailText
    sub.TextColor3 = EZ_Theme.TextDim
    sub.TextXAlignment = Enum.TextXAlignment.Center
    sub.TextWrapped = true
    sub.Parent = frame
    EZ_Paint(function() sub.TextColor3 = EZ_Theme.TextDim end, gui)
    local inviteLabel = Instance.new("Frame")
    inviteLabel.Size = UDim2.new(1, -40, 0, 44)
    inviteLabel.Position = UDim2.new(0.5, 0, 0, 156)
    inviteLabel.AnchorPoint = Vector2.new(0.5, 0)
    inviteLabel.BackgroundColor3 = EZ_Theme.Card
    inviteLabel.BorderSizePixel = 0
    inviteLabel.Parent = frame
    EZ_AddStroke(inviteLabel, EZ_Theme.Border)
    EZ_AddRadius(inviteLabel, "Theme")
    EZ_RegTrans(inviteLabel)
    EZ_Paint(function() inviteLabel.BackgroundColor3 = EZ_Theme.Card end, gui)
    local inviteText = Instance.new("TextLabel")
    inviteText.Position = UDim2.fromOffset(12, 0)
    inviteText.Size = UDim2.new(1, -24, 1, 0)
    inviteText.BackgroundTransparency = 1
    inviteText.Text = "discord.gg/" .. invite
    inviteText.Font = EZ_Brand.FontMono
    inviteText.TextSize = 14
    inviteText.TextColor3 = EZ_Theme.Accent
    inviteText.TextXAlignment = Enum.TextXAlignment.Center
    inviteText.Parent = inviteLabel
    EZ_Paint(function() inviteText.TextColor3 = EZ_Theme.Accent end, gui)
    local copyBtn = Instance.new("TextButton")
    copyBtn.Size = UDim2.new(0.5, -24, 0, 44)
    copyBtn.Position = UDim2.new(0, 20, 0, 216)
    copyBtn.BackgroundColor3 = EZ_Theme.Accent
    copyBtn.BorderSizePixel = 0
    copyBtn.Text = EZ_Locale.CopyLink
    copyBtn.Font = EZ_Brand.FontBody
    copyBtn.TextSize = 14
    copyBtn.TextColor3 = EZ_Theme.Background
    copyBtn.AutoButtonColor = false
    copyBtn.Parent = frame
    EZ_AddRadius(copyBtn, "Theme")
    EZ_Paint(function() copyBtn.BackgroundColor3 = EZ_Theme.Accent; copyBtn.TextColor3 = EZ_Theme.Background end, gui)
    local skipBtn = Instance.new("TextButton")
    skipBtn.Size = UDim2.new(0.5, -24, 0, 44)
    skipBtn.Position = UDim2.new(0.5, 4, 0, 216)
    skipBtn.BackgroundColor3 = EZ_Theme.Card
    skipBtn.BorderSizePixel = 0
    skipBtn.Text = EZ_Locale.Skip
    skipBtn.Font = EZ_Brand.FontBody
    skipBtn.TextSize = 14
    skipBtn.TextColor3 = EZ_Theme.Text
    skipBtn.AutoButtonColor = false
    skipBtn.Parent = frame
    local showingLink = false
    EZ_BindLocaleRefresh(gui, function()
        title.Text = EZ_Locale.JoinDiscord
        sub.Text = EZ_Locale.DiscordSubtitle
        skipBtn.Text = EZ_Locale.Skip
        if not showingLink then copyBtn.Text = EZ_Locale.CopyLink end
    end)
    local skipSt = EZ_AddStroke(skipBtn, EZ_Theme.Border)
    EZ_AddRadius(skipBtn, "Theme")
    EZ_Paint(function() skipBtn.BackgroundColor3 = EZ_Theme.Card; skipBtn.TextColor3 = EZ_Theme.Text end, gui)
    skipBtn.MouseEnter:Connect(function() EZ_Animate(skipSt, EZ_Ease.Fast, { Color = EZ_Theme.BorderHover }):Play() end)
    skipBtn.MouseLeave:Connect(function() EZ_Animate(skipSt, EZ_Ease.Fast, { Color = EZ_Theme.Border }):Play() end)
    copyBtn.Activated:Connect(function()
        local link = "https://discord.gg/" .. invite
        local copied = false
        if setclipboard then setclipboard(link); copied = true
        elseif toclipboard then toclipboard(link); copied = true end
        if copied then
            copyBtn.Text = EZ_Locale.Copied
            task.delay(1.5, function()
                if copyBtn.Parent then copyBtn.Text = EZ_Locale.CopyLink end
            end)
        else
            showingLink = true
            copyBtn.Text = link
            task.delay(3, function()
                showingLink = false
                if copyBtn.Parent then copyBtn.Text = EZ_Locale.CopyLink end
            end)
            return
        end
        EZ_CloseTransientGui(gui)
        callback(true)
    end)
    skipBtn.Activated:Connect(function() EZ_CloseTransientGui(gui); callback(false) end)
    return gui
end

function EZ_Startup.ShowKeyScreen(options, validator, callback)
    local gui = Instance.new("ScreenGui")
    gui.Name = EZ_RandName("Key")
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    EZ_InitGui(gui, 200)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(430, 280)
    frame.AnchorPoint = Vector2.new(0.5, 0.5)
    frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    frame.BackgroundColor3 = EZ_Theme.Background
    frame.BorderSizePixel = 0
    frame.Parent = gui
    EZ_TrackTransientGui(gui, frame, 430, 280)
    EZ_AddStroke(frame, EZ_Theme.Border)
    EZ_AddRadius(frame, "Window")
    EZ_RegTrans(frame)
    EZ_Paint(function() frame.BackgroundColor3 = EZ_Theme.Background end, gui)
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -24, 0, 24)
    title.Position = UDim2.fromOffset(16, 18)
    title.BackgroundTransparency = 1
    title.Text = options.Title and EZ_TranslateText(options.Title) or EZ_Locale.EnterKey
    title.Font = EZ_Brand.Font
    title.TextSize = 16
    title.TextColor3 = EZ_Theme.Text
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = frame
    EZ_Paint(function() title.TextColor3 = EZ_Theme.Text end, gui)
    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(1, -24, 0, 18)
    sub.Position = UDim2.fromOffset(16, 46)
    sub.BackgroundTransparency = 1
    sub.Text = options.Subtitle and EZ_TranslateText(options.Subtitle) or EZ_Locale.EnterKeySubtitle
    sub.Font = EZ_Brand.FontBody
    sub.TextSize = 12
    sub.TextColor3 = EZ_Theme.TextDim
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.Parent = frame
    EZ_Paint(function() sub.TextColor3 = EZ_Theme.TextDim end, gui)
    local input = Instance.new("TextBox")
    input.Size = UDim2.new(1, -32, 0, 38)
    input.Position = UDim2.fromOffset(16, 80)
    input.BackgroundColor3 = EZ_Theme.Card
    input.BorderSizePixel = 0
    input.Text = ""
    input.PlaceholderText = EZ_Locale.EnterKeyPlaceholder
    input.Font = EZ_Brand.FontMono
    input.TextSize = 13
    input.TextColor3 = EZ_Theme.Text
    input.PlaceholderColor3 = EZ_Theme.TextDim
    input.TextXAlignment = Enum.TextXAlignment.Left
    input.ClearTextOnFocus = false
    input.Parent = frame
    local ist = EZ_AddStroke(input, EZ_Theme.Border)
    EZ_AddRadius(input, "Theme")
    EZ_RegTrans(input)
    EZ_Paint(function() input.BackgroundColor3 = EZ_Theme.Card; input.TextColor3 = EZ_Theme.Text; input.PlaceholderColor3 = EZ_Theme.TextDim end, gui)
    local ip = Instance.new("UIPadding")
    ip.PaddingLeft = UDim.new(0, 12); ip.PaddingRight = UDim.new(0, 12); ip.Parent = input
    input.Focused:Connect(function() ist.Color = EZ_Theme.BorderHover end)
    input.FocusLost:Connect(function() ist.Color = EZ_Theme.Border end)
    local note = Instance.new("TextLabel")
    note.Size = UDim2.new(1, -32, 0, 18)
    note.Position = UDim2.fromOffset(16, 124)
    note.BackgroundTransparency = 1
    note.Text = EZ_TranslateText(options.Note or "")
    note.Font = EZ_Brand.FontBody
    note.TextSize = 11
    note.TextColor3 = EZ_Theme.TextDim
    note.TextXAlignment = Enum.TextXAlignment.Left
    note.Parent = frame
    EZ_Paint(function() note.TextColor3 = EZ_Theme.TextDim end, gui)
    local submit = Instance.new("TextButton")
    submit.Size = UDim2.new(0.5, -21, 0, 40)
    submit.Position = UDim2.new(0, 16, 0, 162)
    submit.BackgroundColor3 = EZ_Theme.Accent
    submit.BorderSizePixel = 0
    submit.Text = EZ_Locale.Submit
    submit.Font = EZ_Brand.FontBody
    submit.TextSize = 13
    submit.TextColor3 = EZ_Theme.Background
    submit.AutoButtonColor = false
    submit.Parent = frame
    EZ_AddRadius(submit, "Theme")
    EZ_Paint(function() submit.BackgroundColor3 = EZ_Theme.Accent; submit.TextColor3 = EZ_Theme.Background end, gui)
    local cancel = Instance.new("TextButton")
    cancel.Size = UDim2.new(0.5, -21, 0, 40)
    cancel.Position = UDim2.new(0.5, 5, 0, 162)
    cancel.BackgroundColor3 = EZ_Theme.CardHover
    cancel.BorderSizePixel = 0
    cancel.Text = EZ_Locale.Cancel
    cancel.Font = EZ_Brand.FontBody
    cancel.TextSize = 13
    cancel.TextColor3 = EZ_Theme.TextDim
    cancel.AutoButtonColor = false
    cancel.Parent = frame
    local cst = EZ_AddStroke(cancel, EZ_Theme.Border)
    EZ_AddRadius(cancel, "Theme")
    EZ_Paint(function() cancel.BackgroundColor3 = EZ_Theme.CardHover; cancel.TextColor3 = EZ_Theme.TextDim end, gui)
    cancel.MouseEnter:Connect(function() EZ_Animate(cst, EZ_Ease.Fast, { Color = EZ_Theme.BorderHover }):Play() end)
    cancel.MouseLeave:Connect(function() EZ_Animate(cst, EZ_Ease.Fast, { Color = EZ_Theme.Border }):Play() end)
    local err = Instance.new("TextLabel")
    err.Size = UDim2.new(1, -32, 0, 20)
    err.Position = UDim2.fromOffset(16, 214)
    err.BackgroundTransparency = 1
    err.Text = ""
    err.Font = EZ_Brand.FontBody
    err.TextSize = 11
    err.TextColor3 = EZ_Theme.Error
    err.TextXAlignment = Enum.TextXAlignment.Left
    err.Parent = frame
    local statusKey
    EZ_BindLocaleRefresh(gui, function()
        title.Text = options.Title and EZ_TranslateText(options.Title) or EZ_Locale.EnterKey
        sub.Text = options.Subtitle and EZ_TranslateText(options.Subtitle) or EZ_Locale.EnterKeySubtitle
        note.Text = EZ_TranslateText(options.Note or "")
        input.PlaceholderText = EZ_Locale.EnterKeyPlaceholder
        submit.Text = EZ_Locale.Submit
        cancel.Text = EZ_Locale.Cancel
        err.Text = statusKey and EZ_Locale[statusKey] or ""
    end)
    local submitting = false
    local validationTask, validationGeneration = nil, 0
    local function cancelValidation()
        validationGeneration = validationGeneration + 1
        local pending = validationTask
        validationTask = nil
        EZ_CancelTask(pending)
    end
    gui.Destroying:Connect(cancelValidation)
    local function doSubmit()
        if submitting or not gui.Parent then return end
        submitting = true
        validationGeneration = validationGeneration + 1
        local generation = validationGeneration
        local key = input.Text
        statusKey = "Validating"
        err.Text = EZ_Locale[statusKey]
        err.TextColor3 = EZ_Theme.TextDim
        task.spawn(function()
            if generation ~= validationGeneration or EZ_Destroyed or not gui.Parent then return end
            local resolved = false
            local result = false
            local start = tick()
            validationTask = task.defer(function()
                if generation ~= validationGeneration or EZ_Destroyed or not gui.Parent or tick() - start >= 5 then return end
                local value = EZ_Startup.ValidateKey(key, validator)
                if generation ~= validationGeneration or EZ_Destroyed or not gui.Parent or tick() - start >= 5 then return end
                result = value
                resolved = true
                validationTask = nil
            end)
            while not resolved and generation == validationGeneration and not EZ_Destroyed and gui.Parent and tick() - start < 5 do task.wait(0.05) end
            if generation ~= validationGeneration or EZ_Destroyed or not gui.Parent then return end
            submitting = false
            if not resolved then
                cancelValidation()
                statusKey = "KeyTimeout"
                err.Text = EZ_Locale[statusKey]
                err.TextColor3 = EZ_Theme.Error
                return
            end
            if result then
                EZ_SaveKey(key, options.Duration, options.FileName)
                EZ_CloseTransientGui(gui)
                callback(true, key)
            else
                statusKey = "InvalidKey"
                err.Text = EZ_Locale[statusKey]
                err.TextColor3 = EZ_Theme.Error
                input.Text = ""
            end
        end)
    end
    submit.Activated:Connect(doSubmit)
    input.FocusLost:Connect(function(enter) if enter then doSubmit() end end)
    cancel.Activated:Connect(function() EZ_CloseTransientGui(gui); callback(false, nil) end)
    input:CaptureFocus()
    return gui
end

function EZ_Notify.TextHeight(text, size, width, font)
    local ok, bounds = pcall(function()
        return TextService:GetTextSize(tostring(text or ""), size, font or EZ_Brand.FontBody, Vector2.new(math.max(1, width), 1000000))
    end)
    if ok and bounds and type(bounds.Y) == "number" and bounds.Y > 0 then return math.ceil(bounds.Y) end
    local chars = math.max(1, math.floor(math.max(1, width) / (size * 0.55)))
    local lines = 0
    for line in (tostring(text or "") .. "\n"):gmatch("(.-)\n") do
        lines = lines + math.max(1, math.ceil(#line / chars))
    end
    return math.max(size, math.ceil(lines * size * 1.2))
end

function EZ_Notify.Metrics(title, content, hasInput, hasButtons, width, available)
    available = math.max(1, available)
    local titleHeight = math.min(42, math.max(16, EZ_Notify.TextHeight(title, EZ_Visual.ControlText, width - 72, EZ_Brand.FontMedium)))
    local contentY = math.max(36, 13 + titleHeight + 4)
    local contentHeight = math.max(18, EZ_Notify.TextHeight(content, EZ_Visual.DetailText, width - 40))
    local extra = hasInput and 56 or (hasButtons and 54 or 14)
    local visibleHeight = math.min(contentHeight, math.max(1, available - contentY - extra))
    return {
        titleHeight = titleHeight, contentY = contentY, contentHeight = contentHeight,
        visibleHeight = visibleHeight, height = contentY + visibleHeight + extra,
    }
end

EZ_Notify.Flushing = false
function EZ_Notify.Flush()
    if EZ_Notify.Flushing or EZ_Destroyed then return end
    EZ_Notify.Flushing = true
    local ok, err = pcall(function()
        while #EZ_Notify.Queue > 0 and not EZ_Destroyed do
            local nextEntry = EZ_Notify.Queue[1]
            if nextEntry.measure then nextEntry.height = nextEntry.measure().height end
            local usable = EZ_ViewportUsable()
            local available = math.max(1, usable.Y - 40)
            local function usedHeight()
                local height = 0
                for _, entry in ipairs(EZ_Notify.Visible) do height = height + entry.height + 8 end
                return height
            end
            while #EZ_Notify.Visible > 0 and (#EZ_Notify.Visible >= EZ_Notify.Max or usedHeight() + nextEntry.height > available) do
                local oldest = EZ_Notify.Visible[1]
                if oldest and oldest.destroy then oldest.destroy("Overflow") else break end
                if EZ_Destroyed then break end
            end
            if EZ_Destroyed then break end
            local data = table.remove(EZ_Notify.Queue, 1)
            if data then data.render() end
        end
    end)
    EZ_Notify.Flushing = false
    if not ok then warn("[Eazy UI] Notification error: " .. tostring(err)) end
end

function EZ:Notify(options)
    if EZ_Destroyed then return false, "Library was destroyed" end
    options = options or {}
    local titleSource = tostring(options.Title or "Eazy UI")
    local contentSource = tostring(options.Content or "")
    local t, c
    local d = options.Duration
    local automaticDuration = d == nil
    local style = (options.Style or "Info"):lower()
    local buttons = options.Buttons or {}
    local onOpen = options.OnOpen
    local onClose = options.OnClose
    local inputCallback = options.InputCallback
    local hasInput = options.Input == true
    local hasButtons = #buttons > 0 or hasInput
    local cachedWidth, cachedAvailable, cachedMetrics
    local function resolveText(source, key, args, translateArg)
        local text = key and EZ_Locale[key] or nil
        if text == nil then return EZ_TranslateText(source) end
        if args then
            local formatted = table.clone(args)
            if translateArg and formatted[translateArg] ~= nil then
                formatted[translateArg] = EZ_TranslateError(formatted[translateArg])
            end
            local ok, result = pcall(string.format, text, table.unpack(formatted))
            if ok then return result end
        end
        return text
    end
    local function updateText()
        local newTitle = resolveText(titleSource, options._TitleKey, options._TitleArgs)
        local newContent = resolveText(contentSource, options._ContentKey, options._ContentArgs, options._TranslateArg)
        if t ~= newTitle or c ~= newContent then
            t, c = newTitle, newContent
            cachedWidth, cachedAvailable, cachedMetrics = nil, nil, nil
        end
    end
    local function measure(width)
        updateText()
        width = width or EZ_NOTIFY_WIDTH
        local usable = EZ_ViewportUsable()
        local available = math.max(1, usable.Y - 40)
        if width ~= cachedWidth or available ~= cachedAvailable then
            cachedWidth, cachedAvailable = width, available
            cachedMetrics = EZ_Notify.Metrics(t, c, hasInput, hasButtons, width, available)
        end
        return cachedMetrics
    end
    if d == nil then
        local metrics = measure()
        if metrics.contentHeight > metrics.visibleHeight then
            d = 0
        else
            d = math.clamp(math.ceil(#c / 20), 3, 20)
        end
    end
    local function styleColor()
        if style == "success" then return EZ_Theme.Success end
        if style == "warning" then return EZ_Theme.Warning end
        if style == "error" then return EZ_Theme.Error end
        return EZ_Theme.Info
    end
    local function borderColor()
        local base, tint = EZ_Theme.Border, styleColor()
        return Color3.new((base.R + tint.R) * 0.5, (base.G + tint.G) * 0.5, (base.B + tint.B) * 0.5)
    end

    local function render()
        if EZ_Destroyed then return end
        local destroyNotify, entry
        local holder = Instance.new("Frame")
        holder.Name = "EZ_Notification"
        holder.Size = UDim2.fromOffset(0, measure().height)
        holder.BackgroundTransparency = 1
        holder.ClipsDescendants = true
        holder.Parent = EZ_Notify.Container
        local card = Instance.new("Frame")
        card.Name = "EZ_NotificationCard"
        card.BackgroundColor3 = EZ_Theme.Card:Lerp(EZ_Theme.Background, 0.12)
        card.BorderSizePixel = 0
        card.ClipsDescendants = true
        card.Parent = holder
        EZ_AddStroke(card, nil, nil, holder, borderColor)
        EZ_AddRadius(card, 12, holder)
        EZ_RegTrans(card)
        local stripe = Instance.new("Frame")
        stripe.Name = "EZ_NotifyStripe"
        stripe.Position = UDim2.fromOffset(6, 12)
        stripe.Size = UDim2.new(0, 3, 1, -24)
        stripe.BackgroundColor3 = styleColor()
        stripe.BorderSizePixel = 0
        stripe.Active = false
        stripe.Parent = card
        EZ_AddRadius(stripe, 2)
        EZ_Paint(function()
            card.BackgroundColor3 = EZ_Theme.Card:Lerp(EZ_Theme.Background, 0.12)
            stripe.BackgroundColor3 = styleColor()
        end, holder)
        local tl = Instance.new("TextLabel")
        tl.Name = "EZ_NotificationTitle"
        tl.Position = UDim2.fromOffset(16, 13)
        tl.BackgroundTransparency = 1
        tl.Text = t
        tl.Font = EZ_Brand.FontMedium
        tl.TextSize = EZ_Visual.ControlText
        tl.TextColor3 = EZ_Theme.Text
        tl.TextXAlignment = Enum.TextXAlignment.Left
        tl.TextYAlignment = Enum.TextYAlignment.Top
        tl.TextWrapped = true
        tl.TextTruncate = Enum.TextTruncate.AtEnd
        tl.Parent = card
        EZ_Paint(function() tl.TextColor3 = EZ_Theme.Text end, holder)
        local close = Instance.new("TextButton")
        close.Size = UDim2.fromOffset(40, 36)
        close.Position = UDim2.new(1, -48, 0, 0)
        close.BackgroundTransparency = 1
        close.Text = "×"
        close.TextSize = 18
        close.Font = EZ_Brand.FontBody
        close.TextColor3 = EZ_Theme.TextDim
        close.AutoButtonColor = false
        close.Parent = card
        EZ_Paint(function() close.TextColor3 = EZ_Theme.TextDim end, holder)
        close.Activated:Connect(function() destroyNotify("Close") end)
        local scroll = Instance.new("ScrollingFrame")
        scroll.Name = "EZ_NotificationScroll"
        scroll.BackgroundTransparency = 1
        scroll.BorderSizePixel = 0
        scroll.ClipsDescendants = true
        scroll.ScrollingDirection = Enum.ScrollingDirection.Y
        scroll.VerticalScrollBarInset = Enum.ScrollBarInset.None
        scroll.ScrollBarImageColor3 = EZ_Theme.BorderHover
        scroll.Parent = card
        local cl = Instance.new("TextLabel")
        cl.Name = "EZ_NotificationContent"
        cl.BackgroundTransparency = 1
        cl.Text = c
        cl.Font = EZ_Brand.FontBody
        cl.TextSize = EZ_Visual.DetailText
        cl.TextColor3 = EZ_Theme.TextDim
        cl.TextXAlignment = Enum.TextXAlignment.Left
        cl.TextYAlignment = Enum.TextYAlignment.Top
        cl.TextWrapped = true
        cl.Parent = scroll
        EZ_Paint(function() cl.TextColor3 = EZ_Theme.TextDim; scroll.ScrollBarImageColor3 = EZ_Theme.BorderHover end, holder)

        local inputBox, submit, btnRow
        if hasInput then
            inputBox = Instance.new("TextBox")
            inputBox.Size = UDim2.new(1, -112, 0, 36)
            inputBox.BackgroundColor3 = EZ_Theme.Background
            inputBox.BorderSizePixel = 0
            inputBox.Text = ""
            inputBox.PlaceholderText = options.InputPlaceholder and EZ_TranslateText(options.InputPlaceholder) or EZ_Locale.InputPlaceholder
            inputBox.Font = EZ_Brand.FontMono
            inputBox.TextSize = 12
            inputBox.TextColor3 = EZ_Theme.Text
            inputBox.PlaceholderColor3 = EZ_Theme.TextDim
            inputBox.TextXAlignment = Enum.TextXAlignment.Left
            inputBox.ClearTextOnFocus = false
            inputBox.Parent = card
            local ibst = EZ_AddStroke(inputBox, EZ_Theme.Border, nil, holder)
            EZ_AddRadius(inputBox, 5)
            local ibpad = Instance.new("UIPadding")
            ibpad.PaddingLeft = UDim.new(0, 8); ibpad.PaddingRight = UDim.new(0, 8); ibpad.Parent = inputBox
            inputBox.Focused:Connect(function() ibst.Color = EZ_Theme.BorderHover end)
            local function submitInput()
                if EZ_Destroyed or not entry or entry.closed or entry.inputRunning then return end
                entry.inputRunning = true
                EZ_SafeUserCall(inputCallback, inputBox.Text)
                entry.inputRunning = false
                if options.CloseOnInput ~= false then destroyNotify("Input") end
            end
            inputBox.FocusLost:Connect(function(enter)
                if EZ_Destroyed then return end
                ibst.Color = EZ_Theme.Border
                if enter then submitInput() end
            end)
            submit = Instance.new("TextButton")
            submit.Size = UDim2.fromOffset(72, 36)
            submit.BackgroundColor3 = EZ_Theme.Background
            submit.BorderSizePixel = 0
            submit.Text = EZ_Locale.Submit
            submit.Font = EZ_Brand.FontBody
            submit.TextSize = 12
            submit.TextColor3 = EZ_Theme.Text
            submit.AutoButtonColor = false
            submit.Parent = card
            EZ_AddStroke(submit, EZ_Theme.Border, nil, holder)
            EZ_AddRadius(submit, 5)
            EZ_Paint(function()
                submit.BackgroundColor3 = EZ_Theme.Background
                submit.TextColor3 = EZ_Theme.Text
                submit.Text = EZ_Locale.Submit
                inputBox.PlaceholderText = options.InputPlaceholder and EZ_TranslateText(options.InputPlaceholder) or EZ_Locale.InputPlaceholder
            end, holder)
            submit.Activated:Connect(submitInput)
        end

        if hasButtons and not hasInput then
            btnRow = Instance.new("Frame")
            btnRow.Name = "EZ_NotificationActions"
            btnRow.Size = UDim2.new(1, -32, 0, 34)
            btnRow.BackgroundTransparency = 1
            btnRow.Parent = card
            local btnLayout = Instance.new("UIListLayout")
            btnLayout.FillDirection = Enum.FillDirection.Horizontal
            btnLayout.Padding = UDim.new(0, 6)
            btnLayout.Parent = btnRow
            for _, btnData in ipairs(buttons) do
                local btn = Instance.new("TextButton")
                btn.Size = UDim2.new(1 / #buttons, -6 * (#buttons - 1) / #buttons, 1, 0)
                btn.BackgroundColor3 = EZ_Theme.Background
                btn.BorderSizePixel = 0
                btn.Text = EZ_TranslateText(btnData.Title or "")
                btn.Font = EZ_Brand.FontBody
                btn.TextSize = 12
                btn.TextColor3 = EZ_Theme.Text
                btn.AutoButtonColor = false
                btn.Parent = btnRow
                if btnData._TitleKey then
                    EZ_BindLocaleRefresh(holder, function()
                        if btn.Parent then btn.Text = EZ_Locale[btnData._TitleKey] or tostring(btnData.Title or "") end
                    end)
                else
                    EZ_BindText(btn, "Text", btnData.Title or "", holder)
                end
                local bst = EZ_AddStroke(btn, EZ_Theme.Border, nil, holder)
                EZ_AddRadius(btn, 5)
                EZ_Paint(function() btn.BackgroundColor3 = EZ_Theme.Background; btn.TextColor3 = EZ_Theme.Text end, holder)
                btn.MouseEnter:Connect(function() EZ_Animate(bst, EZ_Ease.Fast, { Color = EZ_Theme.BorderHover }):Play() end)
                btn.MouseLeave:Connect(function() EZ_Animate(bst, EZ_Ease.Fast, { Color = EZ_Theme.Border }):Play() end)
                btn.Activated:Connect(function()
                    if EZ_Destroyed or not entry or entry.closed or entry.actionRunning then return end
                    entry.actionRunning = true
                    EZ_SafeUserCall(btnData.Callback)
                    destroyNotify("Action")
                end)
            end
        end

        local timer, timeoutTask, timerTween
        if d > 0 and not hasInput then
            timer = Instance.new("Frame")
            timer.Size = UDim2.new(1, -32, 0, 2)
            timer.Position = UDim2.new(0, 16, 1, -7)
            timer.BackgroundColor3 = styleColor()
            timer.BackgroundTransparency = 0.5
            timer.BorderSizePixel = 0
            timer.Parent = card
            EZ_AddRadius(timer, 1)
            EZ_Paint(function() timer.BackgroundColor3 = styleColor() end, holder)
        end
        entry = { holder = holder, card = card }
        entry.resize = function(width)
            if not holder.Parent then return end
            local metrics = measure(width)
            entry.height = metrics.height
            holder.Size = UDim2.fromOffset(width, metrics.height)
            card.Size = UDim2.fromOffset(width, metrics.height)
            tl.Size = UDim2.new(1, -72, 0, metrics.titleHeight)
            scroll.Position = UDim2.fromOffset(16, metrics.contentY)
            scroll.Size = UDim2.new(1, -32, 0, metrics.visibleHeight)
            scroll.CanvasSize = UDim2.fromOffset(0, metrics.contentHeight)
            scroll.ScrollBarThickness = metrics.contentHeight > metrics.visibleHeight and 3 or 0
            cl.Size = UDim2.new(1, -8, 0, metrics.contentHeight)
            local controlsY = metrics.contentY + metrics.visibleHeight + 8
            if inputBox then inputBox.Position = UDim2.fromOffset(16, controlsY) end
            if submit then submit.Position = UDim2.new(1, -88, 0, controlsY) end
            if btnRow then btnRow.Position = UDim2.fromOffset(16, controlsY) end
            if timer then timer.Visible = not (automaticDuration and metrics.contentHeight > metrics.visibleHeight) end
        end
        EZ_BindLocaleRefresh(holder, function()
            updateText()
            tl.Text, cl.Text = t, c
            if inputBox then inputBox.PlaceholderText = options.InputPlaceholder and EZ_TranslateText(options.InputPlaceholder) or EZ_Locale.InputPlaceholder end
            if submit then submit.Text = EZ_Locale.Submit end
        end)
        entry.resize(EZ_NOTIFY_WIDTH)
        table.insert(EZ_Notify.Visible, entry)
        local closeRunning, closeComplete, closeNotified, closeReason = false, false, false, nil
        destroyNotify = function(reason)
            if closeComplete or closeRunning then return end
            closeRunning = true
            entry.closed = true
            closeReason = closeReason or reason or "Closed"
            local ok, err = pcall(function()
                if timeoutTask then pcall(task.cancel, timeoutTask); timeoutTask = nil end
                if timerTween then pcall(function() timerTween:Cancel() end); timerTween = nil end
                EZ_ClearTextBindings(holder)
                for i, e in ipairs(EZ_Notify.Visible) do
                    if e == entry then table.remove(EZ_Notify.Visible, i); break end
                end
                if not closeNotified then
                    closeNotified = true
                    EZ_SafeUserCall(onClose, closeReason)
                end
                if holder.Parent then
                    if EZ_Destroyed then
                        holder:Destroy()
                    else
                        EZ_Animate(holder, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Size = UDim2.fromOffset(0, entry.height) }):Play()
                        task.delay(0.22, function()
                            EZ_ClearPaintersFor(holder)
                            for i = #EZ_TransSurf, 1, -1 do
                                local inst = EZ_TransSurf[i]
                                if inst == holder or inst:IsDescendantOf(holder) then EZ_TransFactors[inst] = nil; table.remove(EZ_TransSurf, i) end
                            end
                            for i = #EZ_StrokeSurf, 1, -1 do
                                if EZ_StrokeSurf[i]:IsDescendantOf(holder) then table.remove(EZ_StrokeSurf, i) end
                            end
                            holder:Destroy()
                            if not EZ_Destroyed then EZ_Notify.Flush() end
                        end)
                    end
                end
            end)
            closeRunning = false
            if not ok then error(err, 0) end
            closeComplete = true
        end
        entry.destroy = destroyNotify
        holder.Size = UDim2.fromOffset(0, entry.height)
        EZ_Animate(holder, TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = UDim2.fromOffset(EZ_NOTIFY_WIDTH, entry.height) }):Play()
        if timer then
            timerTween = TweenService:Create(timer, TweenInfo.new(d, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 0, 2) })
            timerTween:Play()
        end
        if d > 0 and not hasInput then
            timeoutTask = task.delay(d, function()
                timeoutTask = nil
                if holder.Parent then
                    local metrics = measure()
                    if not automaticDuration or metrics.contentHeight <= metrics.visibleHeight then destroyNotify("Timeout") end
                end
            end)
        end
        EZ_SafeUserCall(onOpen)
    end

    table.insert(EZ_Notify.Queue, { render = render, height = measure().height, measure = measure })
    EZ_Notify.Flush()
end

function EZ:CreateWindow(options)
    if EZ_Destroyed then return nil, "Library was destroyed" end
    options = options or {}
    if type(options.ReducedMotion) == "boolean" then EZ:SetReducedMotion(options.ReducedMotion) end
    local sidebarFont = options.SidebarFont
    if typeof(sidebarFont) ~= "EnumItem" or sidebarFont.EnumType ~= Enum.Font then sidebarFont = EZ_Brand.FontSidebar end
    local sidebarTextSize = tonumber(options.SidebarTextSize)
    if not sidebarTextSize or sidebarTextSize ~= sidebarTextSize then sidebarTextSize = 14 end
    sidebarTextSize = math.clamp(sidebarTextSize, 12, 20)
    local sectionTextCase = type(options.SectionTextCase) == "string" and options.SectionTextCase:lower() or "original"
    local layoutOptions = type(options.Layout) == "table" and options.Layout or {}
    local EZ_AllowTwoColumns = options.TwoColumns == true or layoutOptions.TwoColumns == true or tonumber(layoutOptions.Columns) == 2
    local EZ_PagePadding = math.clamp(tonumber(layoutOptions.PagePadding) or 16, 8, 32)
    local EZ_HeaderGap = math.max(4, math.floor(EZ_PagePadding / 4))
    local EZ_ColumnGap = math.clamp(tonumber(layoutOptions.ColumnGap) or 16, 6, 32)
    local EZ_MinColumnWidth = math.clamp(tonumber(layoutOptions.MinColumnWidth) or 236, 180, 400)
    local EZ_ColumnThreshold = EZ_PagePadding * 2 + EZ_ColumnGap + EZ_MinColumnWidth * 2
    local searchEnabled = options.SearchEnabled ~= false and options.Search ~= false
    local EZ_PreviousCount, EZ_PreviousError = EZ_PrepareInstance(options.AllowMultiple == true)
    if EZ_PreviousError then
        error("[Eazy UI] Cannot create a window while previous cleanup is incomplete: " .. EZ_PreviousError .. ". Retry after restoring access, or rejoin the server if the previous execution is stuck.", 2)
    end
    if options.Translations ~= nil then
        local ok, err = EZ:RegisterTranslations(options.Translations)
        if not ok then warn("[Eazy UI] Invalid translations: " .. tostring(err)) end
    end
    if options.AllowMultiple == true and not EZ_Environment then
        warn("[Eazy UI] No shared environment is available; use a unique ConfigId and MinimizeKey for each execution.")
    end
    local EZ_Name = options.Name or "Eazy UI"
    local EZ_SubTitle = options.SubTitle or ""
    if options.Language then EZ:SetLanguage(options.Language) end
    if options.Theme then EZ:SetTheme(options.Theme) end
    local EZ_Size = options.Size or UDim2.fromOffset(760, 500)
    local EZ_MinKey = options.MinimizeKey or Enum.KeyCode.RightControl
    local EZ_MinMods = type(options.MinimizeModifiers) == "string" and options.MinimizeModifiers or ""
    local EZ_MinMode = options.MinimizeMode or "fade"
    local EZ_TransparencyStrength = math.clamp(tonumber(options.TransparencyStrength) or 0.4, 0, 1)
    local EZ_ExpandedSidebarWidth = math.clamp(tonumber(options.SidebarWidth) or 178, 120, 300)
    local EZ_CollapsedSidebarWidth = math.clamp(tonumber(options.CollapsedSidebarWidth) or 56, 48, EZ_ExpandedSidebarWidth)
    local configId = options.ConfigId or game.PlaceId
    if options.ConfigId == nil and options.AllowMultiple == true then
        local base = tostring(game.PlaceId) .. "_" .. tostring(EZ_Name):gsub("[^%w%-_]", "_")
        if #base > 100 then base = base:sub(1, 100) end
        local used = {}
        if EZ_InstanceRegistry then
            for _, instance in ipairs(EZ_InstanceRegistry) do
                if type(instance) == "table" and type(instance._Windows) == "table" then
                    for _, window in ipairs(instance._Windows) do if window.ConfigId then used[window.ConfigId] = true end end
                end
            end
        end
        configId = base
        local suffix = 2
        while used[tostring(configId)] do configId = base .. "_" .. suffix; suffix = suffix + 1 end
    end
    local EZ_ConfigId = tostring(configId):gsub("[^%w%-%_ ]", "_")
    if EZ_ConfigId == "" or EZ_ConfigId:match("^%s*$") then EZ_ConfigId = "global" end
    if options.AllowMultiple == true and options.ConfigId ~= nil and EZ_InstanceRegistry then
        local duplicate = false
        for _, instance in ipairs(EZ_InstanceRegistry) do
            if type(instance) == "table" and type(instance._Windows) == "table" then
                for _, window in ipairs(instance._Windows) do
                    if window.ConfigId == EZ_ConfigId then duplicate = true; break end
                end
            end
            if duplicate then break end
        end
        if duplicate then warn("[Eazy UI] ConfigId '" .. EZ_ConfigId .. "' is already in use; simultaneous saves may overwrite each other.") end
    end
    local EZ_KeyFile = EZ_KeyFilePath(EZ_ConfigId)
    local EZ_KeyDuration = options.KeyDuration or 86400
    EZ_GlobalTransparency = EZ_Clamp(options.Transparency or 0, 0, 0.9)
    local EZ_AutoLoad = options.AutoLoad ~= false
    if options.NotifyPosition then
        EZ_Notify.Position = options.NotifyPosition
        EZ_Notify.UpdatePosition()
    end
    EZ_LoadLogo(options)

    if options.LoadingTitle then
        EZ_Startup.ShowLoadingScreen(options.LoadingTitle, options.LoadingSubtitle or "", options.LoadingDuration or 2)
        if EZ_Destroyed then return nil, "Library was destroyed" end
    end
    if options.Discord and options.Discord.Enabled then
        local resolved = false
        local prompt = EZ_Startup.ShowDiscordPrompt(options.Discord.Invite, function() resolved = true end)
        local start = tick()
        while not resolved and not EZ_Destroyed and tick() - start < 30 do task.wait(0.1) end
        if prompt and prompt.Parent then EZ_CloseTransientGui(prompt) end
        if EZ_Destroyed then return nil, "Library was destroyed" end
    end
    if options.KeySystem and options.KeySystem.Enabled then
        local keyOptions = { Title = options.KeySystem.Title, Subtitle = options.KeySystem.Subtitle, Note = options.KeySystem.Note, FileName = EZ_KeyFile, Duration = EZ_KeyDuration }
        local savedKey = EZ_LoadKey(EZ_KeyFile)
        if EZ_Destroyed then return nil, "Library was destroyed" end
        local savedKeyValid = savedKey and EZ_Startup.ValidateCachedKey(savedKey, options.KeySystem.validator)
        if EZ_Destroyed then return nil, "Library was destroyed" end
        if not savedKeyValid then
            local resolved, success = false, false
            local prompt = EZ_Startup.ShowKeyScreen(keyOptions, options.KeySystem.validator, function(s) success = s; resolved = true end)
            local start = tick()
            while not resolved and not EZ_Destroyed and tick() - start < 30 do task.wait(0.1) end
            if prompt and prompt.Parent then EZ_CloseTransientGui(prompt) end
            if EZ_Destroyed then return nil, "Library was destroyed" end
            if not success then
                EZ:Notify({ Title = "Eazy UI", _ContentKey = "AccessDenied", Style = "Error", Duration = 3 })
                return nil
            end
        end
    end

    local EZ_Window = {}
    EZ_Window.Minimized = false
    EZ_Window.ConfigData = {}
    EZ_Window.Elements = {}
    EZ_Window.CurrentConfig = "default"
    EZ_Window._pendingConfigSync = nil
    EZ_Window.MinimizeMode = EZ_MinMode
    EZ_Window.UIScale = tonumber(options.UIScale) or 1
    if EZ_Window.UIScale ~= EZ_Window.UIScale then EZ_Window.UIScale = 1 end
    EZ_Window.UIScale = math.clamp(EZ_Window.UIScale, 0.8, 1.2)
    EZ_Window.ConfigId = EZ_ConfigId
    EZ_Window.AutoSave = options.AutoSave ~= false
    EZ_Window._pendingSaves = {}
    EZ_Window._pendingColorUpdates = {}
    EZ_Window._configRevision = 0
    EZ_Window._elementFlags = {}
    EZ_Window._applying = false
    EZ_Window._hasLoadedConfig = false
    table.insert(EZ_Windows, EZ_Window)
    EZ_CurrentWindow = EZ_Window

    function EZ_Window:SetAccent(color)
        if EZ_Destroyed then return false, "Window was destroyed" end
        return EZ_SetAccentColor(color)
    end

    function EZ_Window:SetReducedMotion(enabled)
        return EZ:SetReducedMotion(enabled)
    end

    function EZ_Window:GetReducedMotion() return EZ_ReducedMotion end

    function EZ_Window:SetMinimizeMode(mode)
        if mode ~= "fade" and mode ~= "shrink" then return false end
        if mode == self.MinimizeMode then return true end
        local wasMinimized = self.Minimized
        if wasMinimized and self.SetMinimized then self:SetMinimized(false) end
        if self.MinimizeMode == "shrink" and self._finishShrink then self._finishShrink() end
        self.MinimizeMode = mode
        if self._minimizeModeDropdown then self._minimizeModeDropdown:Set(mode == "shrink" and "Shrink" or "Fade", true) end
        if wasMinimized and self.SetMinimized then self:SetMinimized(true) end
        return true
    end

    local function EZ_SyncConfigDropdown(name)
        EZ_Window._selectedConfig = name
        if not EZ_Window._configDropdown then
            EZ_Window._pendingConfigSync = name
            return
        end
        local currentValues = {}
        local getter = EZ_Window._configDropdown.getValues
        if getter then
            for _, v in ipairs(getter()) do table.insert(currentValues, v) end
        end
        local found = false
        for _, v in ipairs(currentValues) do if v == name then found = true break end end
        if not found then
            table.insert(currentValues, name)
            EZ_Window._configDropdown:SetValues(currentValues)
        end
        EZ_Window._configDropdown:Set(name, true)
    end

    local function EZ_ApplyElementData(el, data)
        if type(data) ~= "table" or data.type ~= el.Type then
            warn("[Eazy UI] Ignoring incompatible config field: " .. tostring(el.Id))
            return false
        end
        local value = data.value
        local ok, err = pcall(function()
            if el.Type == "color" then
                if type(value) ~= "table" or type(value[1]) ~= "number" or type(value[2]) ~= "number" or type(value[3]) ~= "number" then error("invalid color") end
                el:Set(Color3.fromRGB(value[1], value[2], value[3]), false)
            elseif el.Type == "keybind" then
                el.Mods = type(data.mods) == "string" and data.mods or ""
                local key = type(value) == "string" and Enum.KeyCode[value] or nil
                el:Set(key, false)
                if el.Id == "_minimize_key" and key then EZ_MinKey = key end
            elseif el.Type == "multi" or el.Type == "range" then
                if type(value) ~= "table" then error("expected an array") end
                el:Set(EZ_Copy(value), false)
            elseif el.Type == "toggle" then
                if type(value) ~= "boolean" then error("expected a boolean") end
                el:Set(value, false)
            elseif el.Type == "slider" then
                if type(value) ~= "number" then error("expected a number") end
                el:Set(value, false, true)
            elseif el.Type == "input" or el.Type == "textarea" then
                if type(value) ~= "string" then error("expected text") end
                el:Set(value, false)
            else
                el:Set(value, false)
            end
        end)
        if not ok then warn("[Eazy UI] Invalid config field " .. tostring(el.Id) .. ": " .. tostring(err)) end
        return ok
    end

    function EZ_Window:_RegisterElement(el)
        if not el.Flag then return end
        if type(el.Flag) ~= "string" or el.Flag == "" then error("[Eazy UI] Flag must be a non-empty string", 2) end
        if el.Flag == "_meta" then error("[Eazy UI] Flag _meta is reserved", 2) end
        if self._elementFlags[el.Flag] then error("[Eazy UI] Duplicate Flag: " .. el.Flag, 2) end
        self._elementFlags[el.Flag] = el
        table.insert(self.Elements, el)
        if self._hasLoadedConfig and self.ConfigData[el.Id] then
            local wasApplying = self._applying
            self._applying = true
            EZ_ApplyElementData(el, self.ConfigData[el.Id])
            self._applying = wasApplying
        end
    end

    local function EZ_ApplyConfigData(data, isAutoLoad)
        if type(data) ~= "table" then return false end
        EZ_UpgradeMinimizeKey(data)
        local ignored = 0
        if not isAutoLoad then
            for key in pairs(data) do
                if key ~= "_meta" and not EZ_Window._elementFlags[key] then ignored = ignored + 1 end
            end
        end
        if type(data._meta) == "table" then
            local meta = data._meta
            if type(meta.theme) == "string" then EZ_ApplyThemeAndRepaint(meta.theme) end
            if meta.accentMode == "theme" then
                local theme = EZ_Themes[EZ_CurrentThemeName] or EZ_Themes.Default
                EZ_SetAccentColor(theme.Accent, true)
            elseif type(meta.accent) == "table" then
                local r, g, b = tonumber(meta.accent[1]), tonumber(meta.accent[2]), tonumber(meta.accent[3])
                if r and g and b and r == r and g == g and b == b then
                    local legacyDefault = meta.accentMode == nil and type(meta.theme) == "string" and EZ_CurrentThemeName == "Default" and (
                        (r == 255 and g == 139 and b == 64) or
                        (r == 247 and g == 147 and b == 82) or
                        (r == 235 and g == 235 and b == 237)
                    )
                    if legacyDefault then
                        local key, index = "legacyAccent", 1
                        while meta[key] ~= nil do
                            index = index + 1
                            key = "legacyAccent" .. tostring(index)
                        end
                        meta[key] = EZ_Copy(meta.accent)
                    else
                        local color = Color3.fromRGB(math.clamp(r, 0, 255), math.clamp(g, 0, 255), math.clamp(b, 0, 255))
                        local theme = EZ_Themes[EZ_CurrentThemeName]
                        local useThemeAccent = meta.accentMode == nil and type(meta.theme) == "string" and theme and EZ_ColorsEqual(color, theme.Accent)
                        EZ_SetAccentColor(color, useThemeAccent)
                    end
                end
            end
            if type(meta.language) == "string" then EZ:SetLanguage(meta.language) end
            if type(meta.transparency) == "number" then EZ_Window:SetTransparency(meta.transparency) end
            if type(meta.autoSave) == "boolean" then EZ_Window.AutoSave = meta.autoSave end
            if type(meta.uiScale) == "number" then EZ_Window:SetScale(meta.uiScale) end
            if type(meta.reducedMotion) == "boolean" then EZ_Window:SetReducedMotion(meta.reducedMotion) end
            if type(meta.searchScope) == "string" and EZ_Window.SetSearchScope then EZ_Window:SetSearchScope(meta.searchScope, true) end
            if meta.minimizeMode == "fade" or meta.minimizeMode == "shrink" then EZ_Window:SetMinimizeMode(meta.minimizeMode) end
            if type(meta.windowSize) == "table" and EZ_Window.Frame then
                local usable = EZ_ViewportUsable()
                local scale = EZ_Window.Frame:GetAttribute("EZ_Scale") or 1
                local margin = EZ_AutoViewportScale(usable) < 1 and EZ_ViewportMargin(usable, EZ_Window.Frame) or 8
                local maxW, maxH = math.max(1, (usable.X - margin) / scale), math.max(1, (usable.Y - margin) / scale)
                local autoScale = EZ_Window._layoutAutoScale or 1
                local widthFactor = meta.windowSizeVersion ~= 2 and autoScale < 1 and 0.95 or 1
                local savedW, savedH = tonumber(meta.windowSize[1]) or 660, tonumber(meta.windowSize[2]) or 470
                if savedW ~= savedW or math.abs(savedW) == math.huge then savedW = 660 end
                if savedH ~= savedH or math.abs(savedH) == math.huge then savedH = 470 end
                local minW, minH = EZ_ResponsiveMinimum(EZ_MIN_SIZE.X, maxW), EZ_ResponsiveMinimum(EZ_MIN_SIZE.Y, maxH)
                local wantedW = math.max(minW, math.min(32768, savedW * widthFactor / autoScale))
                local wantedH = math.max(minH, math.min(32768, savedH / autoScale))
                local w, h = math.min(wantedW, maxW), math.min(wantedH, maxH)
                EZ_Window.Frame:SetAttribute("EZ_UserResized", true)
                EZ_Window.Frame:SetAttribute("EZ_DesiredWidth", wantedW)
                EZ_Window.Frame:SetAttribute("EZ_DesiredHeight", wantedH)
                if EZ_Window._applyWindowSize then
                    EZ_Window._applyWindowSize(w, h)
                else
                    EZ_Window.Frame.Size = UDim2.fromOffset(w, h)
                end
            end
        end
        if EZ_Window._themeDropdown then EZ_Window._themeDropdown:Set(EZ_CurrentThemeName, true) end
        if EZ_Window._autoSaveToggle then EZ_Window._autoSaveToggle:Set(EZ_Window.AutoSave, true) end
        if EZ_Window._transparencySlider then EZ_Window._transparencySlider:Set(EZ_GlobalTransparency * 100, true) end
        if EZ_Window._minimizeModeDropdown then EZ_Window._minimizeModeDropdown:Set(EZ_Window.MinimizeMode == "shrink" and "Shrink" or "Fade", true) end
        if type(data._minimize_key) == "table" and type(data._minimize_key.value) == "string" then
            local key = Enum.KeyCode[data._minimize_key.value]
            if key then EZ_MinKey = key; EZ_MinMods = type(data._minimize_key.mods) == "string" and data._minimize_key.mods or "" end
        end
        for _, el in ipairs(EZ_Window.Elements) do
            if data[el.Id] then EZ_ApplyElementData(el, data[el.Id]) end
        end
        if ignored > 0 and not isAutoLoad then
            task.defer(function()
                if not EZ_Destroyed then EZ:Notify({ Title = "Config", _ContentKey = "ConfigUnregistered", _ContentArgs = { ignored }, Style = "Warning", Duration = 3 }) end
            end)
        end
        return true
    end

    local function EZ_BuildWindow()
        local frame = Instance.new("CanvasGroup")
        frame.Name = "Window"
        frame.Size = UDim2.fromOffset(EZ_Size.X.Offset * 0.96, EZ_Size.Y.Offset * 0.96)
        frame.AnchorPoint = Vector2.new(0.5, 0.5)
        frame.Position = UDim2.new(0.5, 0, 0.5, 0)
        frame.BackgroundColor3 = EZ_Theme.Background
        frame.BorderSizePixel = 0
        frame.ClipsDescendants = true
        frame.GroupTransparency = 0
        frame:SetAttribute("EZ_ViewportPadding", math.max(0, tonumber(options.ViewportPadding) or 0))
        frame:SetAttribute("EZ_UserScale", EZ_Window.UIScale)
        frame:SetAttribute("EZ_FadeFactor", 1)
        frame.Parent = EZ_Gui
        local canvasManager = EZ_Canvas.CreateManager(frame, EZ_Window)
        if EZ_PreviousCount > 0 then
            local offset = math.min(EZ_PreviousCount, 5) * 24
            frame.Position = UDim2.new(0.5, offset, 0.5, offset)
            frame:SetAttribute("EZ_Moved", true)
        end
        frame.BackgroundTransparency = 1
        EZ_AddStroke(frame, EZ_Theme.BorderHover, 1.2, frame, function() return EZ_Theme.BorderHover end)
        EZ_AddRadius(frame, "Window")
        EZ_Paint(function() frame.BackgroundColor3 = EZ_Theme.Background end)

        local titleSurface = Instance.new("Frame")
        titleSurface.Name = "EZ_TitleSurface"
        titleSurface.Size = UDim2.new(1, 0, 0, EZ_TITLEBAR_HEIGHT)
        titleSurface.BorderSizePixel = 0
        titleSurface.Parent = frame
        local titleGradient = Instance.new("UIGradient")
        titleGradient.Name = "EZ_TitleSurfaceGradient"
        titleGradient.Rotation = 0
        titleGradient.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(238, 241, 248))
        titleGradient.Parent = titleSurface
        local topHighlight = Instance.new("Frame")
        topHighlight.Name = "EZ_TopHighlight"
        topHighlight.Position = UDim2.fromOffset(18, 0)
        topHighlight.Size = UDim2.new(1, -36, 0, 1)
        topHighlight.BackgroundColor3 = EZ_Theme.Text
        topHighlight.BackgroundTransparency = 0.88
        topHighlight.BorderSizePixel = 0
        topHighlight.Active = false
        topHighlight.Parent = titleSurface
        local contentSurface = Instance.new("Frame")
        contentSurface.Name = "EZ_ContentSurface"
        contentSurface.Position = UDim2.fromOffset(0, EZ_TITLEBAR_HEIGHT)
        contentSurface.Size = UDim2.new(1, 0, 1, -EZ_TITLEBAR_HEIGHT)
        contentSurface.BorderSizePixel = 0
        contentSurface.Parent = frame
        local windowGradient = Instance.new("UIGradient")
        windowGradient.Name = "EZ_WindowGlassGradient"
        windowGradient.Rotation = 90
        windowGradient.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(224, 228, 238))
        windowGradient.Parent = contentSurface
        local function paintWindowGlass()
            local transparency = math.clamp(EZ_GlobalTransparency * EZ_TransparencyStrength, 0, 0.9)
            titleSurface.BackgroundColor3 = EZ_Theme.Background:Lerp(EZ_Theme.Card, 0.52)
            contentSurface.BackgroundColor3 = EZ_Theme.Background:Lerp(EZ_Theme.Text, 0.02)
            titleSurface.BackgroundTransparency = transparency
            contentSurface.BackgroundTransparency = transparency
            topHighlight.BackgroundColor3 = EZ_Theme.Text
            topHighlight.BackgroundTransparency = math.clamp(0.88 + EZ_GlobalTransparency * 0.1, 0, 1)
            if frame:GetAttribute("EZ_ShrinkBusy") then frame.BackgroundTransparency = transparency end
        end
        paintWindowGlass()
        EZ_Paint(paintWindowGlass, frame)

        local EZ_BaseSize = Vector2.new(EZ_Size.X.Offset > 0 and EZ_Size.X.Offset or 760, EZ_Size.Y.Offset > 0 and EZ_Size.Y.Offset or 500)
        local windowInteraction = {}
        local updateResponsiveLayout
        local fab
        local clampQueued = false
        local function onViewportChanged()
            if not frame.Parent then return end
            if windowInteraction.cancel then windowInteraction.cancel() end
            local usable = EZ_ViewportUsable()
            local autoScale = EZ_AutoViewportScale(usable)
            EZ_Window._layoutAutoScale = autoScale
            if EZ_Window.Minimized and EZ_Window.MinimizeMode == "shrink" and EZ_Window._resizeShrinkForViewport then
                local scale = EZ_Window.UIScale * autoScale
                frame:SetAttribute("EZ_Scale", scale)
                local scaler = frame:FindFirstChild("EZ_WindowScale")
                if scaler then scaler.Scale = scale end
                EZ_Window._resizeShrinkForViewport()
            else
                if not EZ_Window.Minimized and EZ_Window._finishShrink then EZ_Window._finishShrink() end
                EZ_ApplyResponsiveScale(frame, EZ_BaseSize)
            end
            EZ_Notify.UpdatePosition()
            local previous = EZ_Window._compact
            EZ_Window._mobile = EZ_MobileViewport(usable)
            local scale = tonumber(frame:GetAttribute("EZ_Scale")) or EZ_Window.UIScale
            EZ_Window._compact = usable.X / scale < 700 or frame.Size.X.Offset < 560
            if updateResponsiveLayout then
                if previous ~= nil and not previous and EZ_Window._compact and EZ_Window._sidebarOpen and EZ_Window.SetSidebarCollapsed then
                    EZ_Window:SetSidebarCollapsed(true, true)
                end
                updateResponsiveLayout()
            end
            if EZ_DropdownCurrent and EZ_DropdownCurrent.windowFrame == frame then EZ_CloseDropdown() end
            local clampWindow = frame:GetAttribute("EZ_Moved") or (EZ_Window.Minimized and EZ_Window.MinimizeMode == "shrink")
            if (clampWindow or fab) and not clampQueued then
                clampQueued = true
                task.defer(function()
                    clampQueued = false
                    if frame.Parent and (frame:GetAttribute("EZ_Moved") or (EZ_Window.Minimized and EZ_Window.MinimizeMode == "shrink")) then EZ_ClampToViewport(frame) end
                    if fab and fab.Parent then EZ_ClampToViewport(fab) end
                end)
            end
        end
        local viewportQueued = false
        local function queueViewportChanged()
            if viewportQueued then return end
            viewportQueued = true
            task.defer(function()
                if not viewportQueued then return end
                viewportQueued = false
                onViewportChanged()
            end)
        end
        function EZ_Window:SetScale(value)
            if EZ_Destroyed then return false, "Window was destroyed" end
            local scale = tonumber(value)
            if not scale or scale ~= scale then return false, "Expected a number" end
            self.UIScale = math.clamp(scale, 0.8, 1.2)
            frame:SetAttribute("EZ_UserScale", self.UIScale)
            if self._cancelScaleTween then self._cancelScaleTween() end
            viewportQueued = false
            onViewportChanged()
            if self._scaleSlider then self._scaleSlider:Set(self.UIScale * 100, true) end
            return true
        end

        function EZ_Window:GetScale() return self.UIScale end

        EZ_Window._responsiveItems = {}
        onViewportChanged()
        local cameraConnection
        local function bindCamera()
            if cameraConnection then
                if cameraConnection.Connected then cameraConnection:Disconnect() end
                EZ_ScaleConns[cameraConnection] = nil
                cameraConnection = nil
            end
            pcall(function()
                cameraConnection = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(queueViewportChanged)
                EZ_ScaleConns[cameraConnection] = true
            end)
        end
        bindCamera()
        pcall(function()
            local conn = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() bindCamera(); queueViewportChanged() end)
            EZ_ScaleConns[conn] = true
        end)
        pcall(function()
            local conn = EZ_Gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(queueViewportChanged)
            EZ_ScaleConns[conn] = true
        end)
        pcall(function()
            local conn = EZ_Gui:GetPropertyChangedSignal("AbsolutePosition"):Connect(queueViewportChanged)
            EZ_ScaleConns[conn] = true
        end)
        frame.GroupTransparency = 1
        EZ_Animate(frame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { GroupTransparency = 0 }):Play()

        local titlebar = Instance.new("Frame")
        titlebar.Size = UDim2.new(1, 0, 0, EZ_TITLEBAR_HEIGHT)
        titlebar.BackgroundTransparency = 1
        titlebar.BorderSizePixel = 0
        titlebar.Parent = frame

        local tline = Instance.new("Frame")
        tline.Name = "EZ_TitleDivider"
        tline.Size = UDim2.new(1, 0, 0, 1)
        tline.Position = UDim2.new(0, 0, 1, -1)
        tline.BackgroundColor3 = EZ_Theme.Border
        tline.BorderSizePixel = 0
        tline.Parent = titlebar
        EZ_RegTrans(tline, 1)
        EZ_Paint(function() tline.BackgroundColor3 = EZ_Theme.Border end)

        local titleBadge = Instance.new("Frame")
        titleBadge.Name = "EZ_TitleBadge"
        titleBadge.Position = UDim2.fromOffset(14, math.floor((EZ_TITLEBAR_HEIGHT - 30) / 2))
        titleBadge.Size = UDim2.fromOffset(30, 30)
        titleBadge.BackgroundColor3 = EZ_Theme.CardHover
        titleBadge.BorderSizePixel = 0
        titleBadge.Active = false
        titleBadge.Parent = titlebar
        EZ_AddRadius(titleBadge, 8)
        EZ_AddStroke(titleBadge, EZ_Theme.Border)
        EZ_RegTrans(titleBadge, 0.35)
        local titleLogo = EZ_CreateLogo(titleBadge, 16, function() return EZ_Theme.Accent end)
        titleLogo.AnchorPoint = Vector2.new(0.5, 0.5)
        titleLogo.Position = UDim2.fromScale(0.5, 0.5)
        EZ_Paint(function() titleBadge.BackgroundColor3 = EZ_Theme.CardHover end, titleBadge)

        local tholder = Instance.new("Frame")
        tholder.BackgroundTransparency = 1
        tholder.ClipsDescendants = true
        tholder.Position = UDim2.fromOffset(54, 0)
        tholder.Size = UDim2.new(0.4, -54, 1, 0)
        tholder.Parent = titlebar

        local tlabel = Instance.new("TextLabel")
        tlabel.BackgroundTransparency = 1
        tlabel.Position = UDim2.fromOffset(0, 7)
        tlabel.Size = UDim2.new(1, 0, 0, 20)
        tlabel.Text = EZ_TranslateText(EZ_Name)
        tlabel.Font = EZ_Brand.Font
        tlabel.TextSize = 15
        tlabel.TextColor3 = EZ_Theme.Text
        tlabel.TextXAlignment = Enum.TextXAlignment.Left
        tlabel.TextTruncate = Enum.TextTruncate.AtEnd
        tlabel.Parent = tholder
        EZ_BindText(tlabel, "Text", EZ_Name, frame)
        EZ_Paint(function() tlabel.TextColor3 = EZ_Theme.Text end, tlabel)

        local slabel = Instance.new("TextLabel")
        slabel.Name = "EZ_TitleSubtitle"
        slabel.Position = UDim2.fromOffset(54, 29)
        slabel.Size = UDim2.new(0.4, -54, 0, 15)
        slabel.BackgroundTransparency = 1
        slabel.Text = EZ_TranslateText(EZ_SubTitle)
        slabel.Font = EZ_Brand.FontBody
        slabel.TextSize = 11
        slabel.TextColor3 = EZ_Theme.TextDim
        slabel.TextXAlignment = Enum.TextXAlignment.Left
        slabel.TextTruncate = Enum.TextTruncate.AtEnd
        slabel.Parent = titlebar
        EZ_BindText(slabel, "Text", EZ_SubTitle, frame)
        EZ_Paint(function() slabel.TextColor3 = EZ_Theme.TextDim end, slabel)

        local titleVersion = Instance.new("TextLabel")
        titleVersion.Name = "EZ_TitleVersion"
        titleVersion.Position = UDim2.new(1, -148, 0.5, -11)
        titleVersion.Size = UDim2.fromOffset(58, 22)
        titleVersion.BackgroundColor3 = EZ_Theme.CardHover
        titleVersion.BackgroundTransparency = 0.25
        titleVersion.BorderSizePixel = 0
        titleVersion.Text = "v" .. EZ.Version
        titleVersion.Font = EZ_Brand.FontMono
        titleVersion.TextSize = 10
        titleVersion.TextColor3 = EZ_Theme.TextDim
        titleVersion.Parent = titlebar
        EZ_AddRadius(titleVersion, 99)
        EZ_AddStroke(titleVersion, EZ_Theme.Border)
        EZ_Paint(function()
            titleVersion.BackgroundColor3 = EZ_Theme.CardHover
            titleVersion.TextColor3 = EZ_Theme.TextDim
        end, titleVersion)
        local mobileTabTitle = Instance.new("TextLabel")
        mobileTabTitle.Name = "EZ_CompactTabTitle"
        mobileTabTitle.BackgroundTransparency = 1
        mobileTabTitle.Text = ""
        mobileTabTitle.Font = EZ_Brand.Font
        mobileTabTitle.TextSize = 15
        mobileTabTitle.TextColor3 = EZ_Theme.Text
        mobileTabTitle.TextXAlignment = Enum.TextXAlignment.Left
        mobileTabTitle.TextTruncate = Enum.TextTruncate.AtEnd
        mobileTabTitle.Active = false
        mobileTabTitle.Visible = false
        mobileTabTitle.Parent = titlebar

        local mobileTitleDivider = Instance.new("Frame")
        mobileTitleDivider.Name = "EZ_CompactTitleDivider"
        mobileTitleDivider.Size = UDim2.fromOffset(1, 20)
        mobileTitleDivider.BackgroundColor3 = EZ_Theme.Border
        mobileTitleDivider.BorderSizePixel = 0
        mobileTitleDivider.Active = false
        mobileTitleDivider.Visible = false
        mobileTitleDivider.Parent = titlebar
        EZ_RegTrans(mobileTitleDivider, 1)
        EZ_Paint(function()
            mobileTabTitle.TextColor3 = EZ_Theme.Text
            mobileTitleDivider.BackgroundColor3 = EZ_Theme.Border
        end, titlebar)

        local function updateTitleVersion()
            local width = math.max(1, frame.Size.X.Offset)
            local shrinking = EZ_Window.Minimized and EZ_Window.MinimizeMode == "shrink"
            local controlsWidth = searchEnabled and 94 or 50
            local showVersion = width >= 420 and not shrinking
            local showBadge = width >= 220
            local left = showBadge and 54 or 16
            local right = math.max(left, width - controlsWidth - (showVersion and 70 or 0))
            local available = math.max(0, right - left)
            local showSubtitle = width >= 220 and EZ_TranslateText(EZ_SubTitle) ~= "" and not shrinking
            titleBadge.Visible = showBadge
            tholder.Position = UDim2.fromOffset(left, 0)
            tholder.Size = UDim2.fromOffset(available, EZ_TITLEBAR_HEIGHT)
            tlabel.Position = UDim2.fromOffset(0, showSubtitle and 7 or 0)
            tlabel.Size = showSubtitle and UDim2.new(1, 0, 0, 20) or UDim2.fromScale(1, 1)
            slabel.Position = UDim2.fromOffset(left, 29)
            slabel.Size = UDim2.fromOffset(available, 15)
            slabel.Visible = showSubtitle
            titleVersion.AnchorPoint = Vector2.new(1, 0.5)
            titleVersion.Position = UDim2.new(1, -(controlsWidth + 10), 0.5, 0)
            titleVersion.Size = UDim2.fromOffset(58, 22)
            titleVersion.TextXAlignment = Enum.TextXAlignment.Center
            titleVersion.Visible = showVersion
            mobileTitleDivider.Visible = false
            mobileTabTitle.Visible = false
        end
        EZ_BindLocaleRefresh(slabel, updateTitleVersion)
        updateTitleVersion()

        local minbtn = Instance.new("TextButton")
        minbtn.Size = UDim2.fromOffset(30, 30)
        minbtn.Position = UDim2.new(1, -40, 0.5, -15)
        minbtn.BackgroundColor3 = EZ_Theme.CardHover
        minbtn.BackgroundTransparency = 0.55
        minbtn.Text = ""
        minbtn.AutoButtonColor = false
        minbtn.Parent = titlebar
        EZ_AddRadius(minbtn, 8)
        EZ_AddStroke(minbtn, EZ_Theme.Border)
        local minicon = EZ_CreateIcon(minbtn, "minus", 16)
        minicon.Name = "EZ_MinimizeIcon"
        minicon.AnchorPoint = Vector2.new(0.5, 0.5)
        minicon.Position = UDim2.fromScale(0.5, 0.5)
        minicon.ImageColor3 = EZ_Theme.TextDim
        minicon.Active = false
        local minHovered, minIconTween = false, nil
        EZ_Paint(function()
            if minIconTween then pcall(function() minIconTween:Cancel() end); minIconTween = nil end
            minbtn.BackgroundColor3 = EZ_Theme.CardHover
            minbtn.BackgroundTransparency = minHovered and 0 or 0.55
            minicon.ImageColor3 = minHovered and EZ_Theme.Text or EZ_Theme.TextDim
        end, minbtn)

        local function EZ_DockMuted()
            return EZ_Theme.TextDim:Lerp(EZ_Theme.Text, math.clamp(0.36 + EZ_GlobalTransparency * 0.28, 0, 1))
        end
        local function EZ_DockActiveColor()
            return EZ_Theme.CardHover:Lerp(EZ_Theme.Accent, 0.12)
        end
        local function EZ_DockActiveTransparency()
            return math.clamp(0.20 + EZ_GlobalTransparency * 0.35, 0, 0.9)
        end
        local sidebar = Instance.new("Frame")
        sidebar.Name = "EZ_Dock"
        sidebar.AnchorPoint = Vector2.new(0.5, 1)
        sidebar.Position = UDim2.fromScale(0.5, 1)
        sidebar.Size = UDim2.fromOffset(560, 76)
        sidebar.BackgroundTransparency = 1
        sidebar.BorderSizePixel = 0
        sidebar.ClipsDescendants = false
        sidebar.ZIndex = 20
        sidebar.Parent = frame

        local glass = Instance.new("Frame")
        glass.Name = "EZ_DockGlass"
        glass.Size = UDim2.fromScale(1, 1)
        glass.BackgroundColor3 = EZ_Theme.Card
        glass.BorderSizePixel = 0
        glass.ZIndex = 20
        glass.Parent = sidebar
        local paintGlass
        do
            EZ_AddRadius(glass, 14)
            local glassGradient = Instance.new("UIGradient")
            glassGradient.Name = "EZ_DockGlassGradient"
            glassGradient.Rotation = 90
            glassGradient.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(224, 228, 238))
            glassGradient.Parent = glass
            local glassStroke = Instance.new("UIStroke")
            glassStroke.Thickness = 1
            glassStroke.Parent = glass
            paintGlass = function()
                glass.BackgroundColor3 = EZ_Theme.Card:Lerp(EZ_Theme.Background, 0.16)
                glass.BackgroundTransparency = math.clamp(0.12 + EZ_GlobalTransparency * 0.36, 0, 0.9)
                glassStroke.Color = EZ_Theme.BorderHover
                glassStroke.Transparency = math.clamp(0.55 + EZ_GlobalTransparency * 0.25, 0, 1)
            end
        end
        paintGlass()
        EZ_Paint(paintGlass, glass)

        local tabsContainer = Instance.new("ScrollingFrame")
        tabsContainer.Name = "EZ_DockTabs"
        tabsContainer.ScrollBarThickness = 0
        tabsContainer.CanvasSize = UDim2.fromOffset(0, 0)
        tabsContainer.AutomaticCanvasSize = Enum.AutomaticSize.None
        tabsContainer.ScrollingDirection = Enum.ScrollingDirection.X
        tabsContainer.BorderSizePixel = 0
        tabsContainer.BackgroundTransparency = 1
        tabsContainer.ClipsDescendants = true
        tabsContainer.Active = true
        tabsContainer.ZIndex = 22
        tabsContainer.Parent = sidebar

        local slay = Instance.new("UIListLayout")
        slay.FillDirection = Enum.FillDirection.Horizontal
        slay.VerticalAlignment = Enum.VerticalAlignment.Center
        slay.HorizontalAlignment = Enum.HorizontalAlignment.Left
        slay.Padding = UDim.new(0, 4)
        slay.SortOrder = Enum.SortOrder.LayoutOrder
        slay.Parent = tabsContainer

        local function dockButton(name, text)
            local button = Instance.new("TextButton")
            button.Name = name
            button.BackgroundColor3 = EZ_Theme.CardHover
            button.BackgroundTransparency = 1
            button.BorderSizePixel = 0
            button.Text = text
            button.Font = EZ_Brand.FontMedium
            button.TextSize = 20
            button.TextColor3 = EZ_DockMuted()
            button.AutoButtonColor = false
            button.ZIndex = 23
            button.Parent = sidebar
            EZ_AddRadius(button, 12)
            return button
        end
        local dockLeft = dockButton("EZ_DockLeft", "‹")
        local dockRight = dockButton("EZ_DockRight", "›")
        local dockMore = dockButton("EZ_DockMore", "•••")
        dockMore.TextSize = 15
        EZ_Paint(function()
            for _, button in ipairs({ dockLeft, dockRight, dockMore }) do
                button.BackgroundColor3 = EZ_Theme.CardHover
                button.TextColor3 = EZ_DockMuted()
            end
        end, sidebar)
        for _, button in ipairs({ dockLeft, dockRight, dockMore }) do
            button.MouseEnter:Connect(function()
                EZ_Animate(button, EZ_Ease.Fast, { BackgroundTransparency = 0.55, TextColor3 = EZ_Theme.Text }):Play()
            end)
            button.MouseLeave:Connect(function()
                EZ_Animate(button, EZ_Ease.Fast, { BackgroundTransparency = 1, TextColor3 = EZ_DockMuted() }):Play()
            end)
        end

        local userCard = Instance.new("Frame")
        userCard.Name = "EZ_UserCard"
        userCard.AnchorPoint = Vector2.new(0, 1)
        userCard.Position = UDim2.new(0, 8, 1, -8)
        userCard.Size = UDim2.new(1, -16, 0, 52)
        userCard.BackgroundTransparency = 1
        userCard.BorderSizePixel = 0
        userCard.ClipsDescendants = true
        userCard.Parent = sidebar
        userCard.Visible = false
        local userAvatar = Instance.new("Frame")
        userAvatar.Name = "EZ_UserAvatar"
        userAvatar.Size = UDim2.fromOffset(34, 34)
        userAvatar.Position = UDim2.new(0, 9, 0.5, -17)
        userAvatar.BackgroundColor3 = EZ_Theme.CardHover
        userAvatar.BorderSizePixel = 0
        userAvatar.ClipsDescendants = true
        userAvatar.Parent = userCard
        EZ_AddRadius(userAvatar, 17)
        EZ_RegTrans(userAvatar)

        local userInitial = Instance.new("TextLabel")
        userInitial.Name = "EZ_UserInitial"
        userInitial.Size = UDim2.fromScale(1, 1)
        userInitial.BackgroundTransparency = 1
        userInitial.Text = "?"
        userInitial.Font = EZ_Brand.Font
        userInitial.TextSize = 14
        userInitial.TextColor3 = EZ_Theme.Text
        userInitial.Parent = userAvatar

        local userImage = Instance.new("ImageLabel")
        userImage.Name = "EZ_UserImage"
        userImage.Size = UDim2.fromScale(1, 1)
        userImage.BackgroundTransparency = 1
        userImage.Image = ""
        userImage.ScaleType = Enum.ScaleType.Crop
        userImage.Parent = userAvatar
        EZ_AddRadius(userImage, 17)
        local function syncUserImage()
            userInitial.Visible = userImage.Image == "" or not userImage.IsLoaded
        end
        userImage:GetPropertyChangedSignal("IsLoaded"):Connect(syncUserImage)

        local displayName = Instance.new("TextLabel")
        displayName.Name = "EZ_UserDisplayName"
        displayName.Position = UDim2.new(0, 52, 0, 9)
        displayName.Size = UDim2.new(1, -60, 0, 17)
        displayName.BackgroundTransparency = 1
        displayName.Text = "Player"
        displayName.Font = EZ_Brand.FontMedium
        displayName.TextSize = 14
        displayName.TextColor3 = EZ_Theme.Text
        displayName.TextXAlignment = Enum.TextXAlignment.Left
        displayName.TextTruncate = Enum.TextTruncate.AtEnd
        displayName.Parent = userCard

        local userName = Instance.new("TextLabel")
        userName.Name = "EZ_UserName"
        userName.Position = UDim2.new(0, 52, 0, 27)
        userName.Size = UDim2.new(1, -60, 0, 14)
        userName.BackgroundTransparency = 1
        userName.Text = ""
        userName.Font = EZ_Brand.FontBody
        userName.TextSize = 12
        userName.TextColor3 = EZ_Theme.TextDim
        userName.TextXAlignment = Enum.TextXAlignment.Left
        userName.TextTruncate = Enum.TextTruncate.AtEnd
        userName.Parent = userCard

        local playerService
        pcall(function() playerService = game:GetService("Players") end)
        local function updateUser()
            local player
            pcall(function() player = playerService and playerService.LocalPlayer end)
            local name, shown, id = "", "Player", nil
            if player then
                pcall(function() name = tostring(player.Name or "") end)
                pcall(function() shown = tostring(player.DisplayName or player.Name or "Player") end)
                pcall(function() id = tonumber(player.UserId) end)
            end
            if shown == "" then shown = name ~= "" and name or "Player" end
            displayName.Text = shown
            userName.Text = name ~= "" and ("@" .. name) or ""
            userName.Visible = EZ_Window._sidebarOpen == true and name ~= ""
            local ok, initial = pcall(function() return utf8.char(utf8.codepoint(shown, 1)) end)
            userInitial.Text = ok and initial or "?"
            userImage.Image = id and id > 0 and ("rbxthumb://type=AvatarHeadShot&id=" .. tostring(math.floor(id)) .. "&w=150&h=150") or ""
            syncUserImage()
        end
        updateUser()
        pcall(function()
            if playerService then EZ_Connect(userCard, playerService:GetPropertyChangedSignal("LocalPlayer"), updateUser) end
        end)
        EZ_Paint(function()
            userAvatar.BackgroundColor3 = EZ_Theme.CardHover
            userInitial.TextColor3 = EZ_Theme.Text
            displayName.TextColor3 = EZ_Theme.Text
            userName.TextColor3 = EZ_Theme.TextDim
        end, userCard)
        EZ_Window.UserCard = userCard

        local content = Instance.new("Frame")
        content.Name = "EZ_Content"
        content.Position = UDim2.fromOffset(0, EZ_TITLEBAR_HEIGHT)
        content.Size = UDim2.new(1, 0, 1, -(EZ_TITLEBAR_HEIGHT + 80))
        content.BackgroundTransparency = 1
        content.ClipsDescendants = true
        content.Parent = frame

        local sidebarBackdrop = Instance.new("TextButton")
        sidebarBackdrop.Name = "EZ_DockBackdrop"
        sidebarBackdrop.BackgroundColor3 = Color3.new(0, 0, 0)
        sidebarBackdrop.BackgroundTransparency = 0.5
        sidebarBackdrop.BorderSizePixel = 0
        sidebarBackdrop.Text = ""
        sidebarBackdrop.AutoButtonColor = false
        sidebarBackdrop.Active = true
        sidebarBackdrop.ZIndex = 10
        sidebarBackdrop.Visible = false
        sidebarBackdrop.Parent = frame
        sidebarBackdrop.Activated:Connect(function()
            if EZ_Window.SetSidebarCollapsed then EZ_Window:SetSidebarCollapsed(true, true) end
        end)

        local dockPanel = Instance.new("Frame")
        dockPanel.Name = "EZ_DockPanel"
        dockPanel.AnchorPoint = Vector2.new(0.5, 1)
        dockPanel.Position = UDim2.new(0.5, 0, 1, -84)
        dockPanel.Size = UDim2.fromOffset(380, 280)
        dockPanel.BackgroundColor3 = EZ_Theme.Card:Lerp(EZ_Theme.Background, 0.16)
        dockPanel.BorderSizePixel = 0
        dockPanel.ClipsDescendants = true
        dockPanel.Visible = false
        dockPanel.ZIndex = 15
        dockPanel.Parent = frame
        EZ_AddRadius(dockPanel, 16)
        EZ_AddStroke(dockPanel, EZ_Theme.BorderHover, 1, dockPanel, function() return EZ_Theme.BorderHover end)
        EZ_RegTrans(dockPanel, 0.35)

        local dockPanelTitle = Instance.new("TextLabel")
        dockPanelTitle.Name = "EZ_DockPanelTitle"
        dockPanelTitle.Position = UDim2.fromOffset(16, 8)
        dockPanelTitle.Size = UDim2.new(1, -64, 0, 32)
        dockPanelTitle.BackgroundTransparency = 1
        dockPanelTitle.Text = EZ_Locale.AllTabs
        dockPanelTitle.Font = EZ_Brand.FontMedium
        dockPanelTitle.TextSize = 14
        dockPanelTitle.TextXAlignment = Enum.TextXAlignment.Left
        dockPanelTitle.TextColor3 = EZ_Theme.Text
        dockPanelTitle.ZIndex = 16
        dockPanelTitle.Parent = dockPanel

        local dockClose = Instance.new("TextButton")
        dockClose.Name = "EZ_DockClose"
        dockClose.AnchorPoint = Vector2.new(1, 0)
        dockClose.Position = UDim2.new(1, -5, 0, 2)
        dockClose.Size = UDim2.fromOffset(40, 40)
        dockClose.BackgroundTransparency = 1
        dockClose.Text = "×"
        dockClose.Font = EZ_Brand.FontBody
        dockClose.TextSize = 21
        dockClose.TextColor3 = EZ_Theme.TextDim
        dockClose.AutoButtonColor = false
        dockClose.ZIndex = 16
        dockClose.Parent = dockPanel
        dockClose.Activated:Connect(function()
            if EZ_Window.SetSidebarCollapsed then EZ_Window:SetSidebarCollapsed(true, true) end
        end)

        local dockSearchSurface = Instance.new("Frame")
        dockSearchSurface.Name = "EZ_DockSearchSurface"
        dockSearchSurface.Position = UDim2.fromOffset(12, 44)
        dockSearchSurface.Size = UDim2.new(1, -24, 0, 36)
        dockSearchSurface.BackgroundColor3 = EZ_Theme.CardHover
        dockSearchSurface.BorderSizePixel = 0
        dockSearchSurface.ZIndex = 16
        dockSearchSurface.Parent = dockPanel
        EZ_AddRadius(dockSearchSurface, 8)
        EZ_RegTrans(dockSearchSurface, 0.3)
        local dockSearch = Instance.new("TextBox")
        dockSearch.Name = "EZ_DockSearch"
        dockSearch.Position = UDim2.fromOffset(12, 0)
        dockSearch.Size = UDim2.new(1, -24, 1, 0)
        dockSearch.BackgroundTransparency = 1
        dockSearch.Text = ""
        dockSearch.PlaceholderText = EZ_Locale.SearchTabs
        dockSearch.ClearTextOnFocus = false
        dockSearch.Font = EZ_Brand.FontBody
        dockSearch.TextSize = 13
        dockSearch.TextXAlignment = Enum.TextXAlignment.Left
        dockSearch.TextColor3 = EZ_Theme.Text
        dockSearch.PlaceholderColor3 = EZ_Theme.TextDim
        dockSearch.ZIndex = 17
        dockSearch.Parent = dockSearchSurface

        local dockList = Instance.new("ScrollingFrame")
        dockList.Name = "EZ_DockList"
        dockList.Position = UDim2.fromOffset(8, 86)
        dockList.Size = UDim2.new(1, -16, 1, -94)
        dockList.BackgroundTransparency = 1
        dockList.BorderSizePixel = 0
        dockList.ScrollBarThickness = 3
        dockList.ScrollBarImageColor3 = EZ_Theme.BorderHover
        dockList.CanvasSize = UDim2.fromOffset(0, 0)
        dockList.AutomaticCanvasSize = Enum.AutomaticSize.None
        dockList.ScrollingDirection = Enum.ScrollingDirection.Y
        dockList.ClipsDescendants = true
        dockList.Visible = false
        dockList.ZIndex = 16
        dockList.Parent = dockPanel
        local dockListLayout = Instance.new("UIListLayout")
        dockListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        dockListLayout.Padding = UDim.new(0, 4)
        dockListLayout.Parent = dockList
        local dockListPadding = Instance.new("UIPadding")
        dockListPadding.PaddingTop = UDim.new(0, 2)
        dockListPadding.PaddingBottom = UDim.new(0, 2)
        dockListPadding.PaddingLeft = UDim.new(0, 2)
        dockListPadding.PaddingRight = UDim.new(0, 5)
        dockListPadding.Parent = dockList
        canvasManager:Register(dockList, dockListLayout, dockListPadding)

        local dockEmpty = Instance.new("TextLabel")
        dockEmpty.Name = "EZ_DockEmpty"
        dockEmpty.Position = UDim2.fromOffset(12, 86)
        dockEmpty.Size = UDim2.new(1, -24, 1, -94)
        dockEmpty.BackgroundTransparency = 1
        dockEmpty.Text = EZ_Locale.NoTabs
        dockEmpty.Font = EZ_Brand.FontBody
        dockEmpty.TextSize = 13
        dockEmpty.TextColor3 = EZ_Theme.TextDim
        dockEmpty.TextWrapped = true
        dockEmpty.Visible = false
        dockEmpty.ZIndex = 17
        dockEmpty.Parent = dockPanel
        EZ_Paint(function()
            dockPanel.BackgroundColor3 = EZ_Theme.Card
            dockPanelTitle.TextColor3 = EZ_Theme.Text
            dockClose.TextColor3 = EZ_Theme.TextDim
            dockSearchSurface.BackgroundColor3 = EZ_Theme.CardHover
            dockSearch.TextColor3 = EZ_Theme.Text
            dockSearch.PlaceholderColor3 = EZ_Theme.TextDim
            dockList.ScrollBarImageColor3 = EZ_Theme.BorderHover
            dockEmpty.TextColor3 = EZ_Theme.TextDim
        end, dockPanel)

        local function EZ_ContentSidebarWidth() return 0 end

        local registry = {}
        local activeData = nil
        local function cancelDockAnimations(data)
            if not data or not data.DockTweens then return end
            for _, tween in pairs(data.DockTweens) do pcall(function() tween:Cancel() end) end
            table.clear(data.DockTweens)
        end
        local function animateDock(data, key, target, info, properties)
            data.DockTweens = data.DockTweens or {}
            local previous = data.DockTweens[key]
            if previous then pcall(function() previous:Cancel() end) end
            local tween = EZ_Animate(target, info, properties)
            data.DockTweens[key] = tween
            tween.Completed:Connect(function()
                if data.DockTweens and data.DockTweens[key] == tween then data.DockTweens[key] = nil end
            end)
            tween:Play()
        end
        local dockItemIdleTransparency = 0.62
        local dockItemHoverTransparency = 0.34
        local dockItemIdleStrokeTransparency = 0.74
        local dockItemHoverStrokeTransparency = 0.42
        local dockItemActiveStrokeTransparency = 0.46
        local function updatePanelButtonAppearance(data, animated)
            local button = data and data.PanelButton
            if not button or not button.Parent then return end
            local active = data.Active == true
            local hovering = data.PanelButtonHovering == true and not active
            local backgroundColor = active and EZ_DockActiveColor() or EZ_Theme.CardHover
            local backgroundTransparency = active and EZ_DockActiveTransparency()
                or (hovering and dockItemHoverTransparency or dockItemIdleTransparency)
            local textColor = (active or hovering) and EZ_Theme.Text or EZ_DockMuted()
            if animated then
                animateDock(data, "panelButton", button, EZ_Ease.Fast, {
                    BackgroundColor3 = backgroundColor,
                    BackgroundTransparency = backgroundTransparency,
                    TextColor3 = textColor,
                })
            else
                button.BackgroundColor3 = backgroundColor
                button.BackgroundTransparency = backgroundTransparency
                button.TextColor3 = textColor
            end
            local stroke = data.PanelButtonStroke
            if stroke and stroke.Parent then
                local strokeColor = (active or hovering) and EZ_Theme.BorderHover or EZ_Theme.Border
                local strokeTransparency = active and dockItemActiveStrokeTransparency
                    or (hovering and dockItemHoverStrokeTransparency or dockItemIdleStrokeTransparency)
                if animated then
                    animateDock(data, "panelStroke", stroke, EZ_Ease.Fast, {
                        Color = strokeColor,
                        Transparency = strokeTransparency,
                    })
                else
                    stroke.Color = strokeColor
                    stroke.Transparency = strokeTransparency
                end
            end
        end
        local function updateDockListFilter()
            local query = EZ_SearchText(dockSearch.Text):gsub("^%s+", ""):gsub("%s+$", "")
            local count = 0
            for _, data in ipairs(registry) do
                local matches = query == "" or (data.DockSearchText or ""):find(query, 1, true) ~= nil
                if data.PanelButton and data.PanelButton.Parent then
                    if data.PanelButton.Visible ~= matches then data.PanelButton.Visible = matches end
                    if matches then count = count + 1 end
                end
            end
            dockEmpty.Visible = EZ_Window._sidebarOpen == true and count == 0
        end
        dockSearch:GetPropertyChangedSignal("Text"):Connect(function()
            dockList.CanvasPosition = Vector2.new(0, 0)
            updateDockListFilter()
        end)
        EZ_BindLocaleRefresh(dockPanel, function()
            dockPanelTitle.Text = EZ_Locale.AllTabs
            dockSearch.PlaceholderText = EZ_Locale.SearchTabs
            dockEmpty.Text = EZ_Locale.NoTabs
            updateDockListFilter()
        end)
        local function registerResponsive(data, update)
            table.insert(EZ_Window._responsiveItems, update)
            table.insert(data.ResponsiveItems, update)
        end
        function EZ_Window:_refreshTabTransparency()
            paintWindowGlass()
            paintGlass()
            for _, button in ipairs({ dockLeft, dockRight, dockMore }) do
                button.TextColor3 = EZ_DockMuted()
            end
            for _, data in ipairs(registry) do
                cancelDockAnimations(data)
                if data.Button.Parent then
                    data.Button.BackgroundColor3 = data.Active and EZ_DockActiveColor() or EZ_Theme.CardHover
                    data.Button.BackgroundTransparency = data.Active and EZ_DockActiveTransparency() or 1
                    data.Label.TextColor3 = data.Active and EZ_Theme.Text or EZ_DockMuted()
                    data.IconInitial.TextColor3 = data.Active and EZ_Theme.Accent or EZ_DockMuted()
                    if data.Icon and data.Icon.Parent then data.Icon.ImageColor3 = data.Active and EZ_Theme.Accent or EZ_DockMuted() end
                    if data.ActiveIndicator then
                        data.ActiveIndicator.BackgroundColor3 = EZ_Theme.Accent
                        data.ActiveIndicator.Visible = data.Active == true
                    end
                end
                updatePanelButtonAppearance(data, false)
            end
        end
        local searchHeight = 0
        local searchBox, searchEmpty, searchScopeButton, globalResults, pageHeading, compactSearchToggle
        local updateSearchLayout, updateSearchControls, selectTab
        local mobileSearchHeader, compactSearchOpen = false, false
        local searchValue = ""
        local searchGlobal = searchEnabled and (options.SearchScope == "global" or options.SearchScope == "all") or false
        local searchScrollPositions = {}
        local globalGroupPool, globalResultPool = {}, {}
        local refreshQueued, updatingSearchBox = false, false

        local function syncSectionVisibility(data)
            for _, group in ipairs(data.SearchSections) do
                local slot = group.header.Parent
                if slot and slot.Name == "EZ_SectionBlock" and slot.Visible ~= group.header.Visible then
                    slot.Visible = group.header.Visible
                end
            end
            for _, group in ipairs(data.SectionRows) do
                local anyVisible = false
                for _, slot in ipairs(group.slots) do
                    if slot.Parent and slot.Visible then anyVisible = true; break end
                end
                if group.container.Parent and group.container.Visible ~= anyVisible then group.container.Visible = anyVisible end
            end
            for _, update in ipairs(data.ResponsiveItems) do update(EZ_Window._compact, EZ_Window._twoColumns) end
        end

        local function restoreSearch(data)
            if not data or not data.Searching then return end
            for _, item in ipairs(data.SearchItems) do
                if item.row.Parent and item.row.Visible ~= item.originalVisible then item.row.Visible = item.originalVisible end
                item.originalVisible = nil
            end
            for _, group in ipairs(data.SearchSections) do
                if group.header.Parent and group.header.Visible ~= group.originalHeader then group.header.Visible = group.originalHeader end
                if group.body and group.body.Parent and group.body.Visible ~= group.originalBody then group.body.Visible = group.originalBody end
                local rotation = group.originalBody and 0 or -90
                if group.chevron and group.chevron.Parent and group.chevron.Rotation ~= rotation then group.chevron.Rotation = rotation end
                group.originalHeader, group.originalBody, group.searchOverride = nil, nil, nil
            end
            data.Searching = false
            syncSectionVisibility(data)
        end

        local function filterSearch(data, query)
            if not data then return 0 end
            if query == "" then restoreSearch(data); return 0 end
            if not data.Searching then
                data.Searching = true
                for _, item in ipairs(data.SearchItems) do item.originalVisible = item.row.Visible end
                for _, group in ipairs(data.SearchSections) do
                    group.originalHeader = group.header.Visible
                    group.originalBody = group.body and group.body.Visible or false
                    group.searchOverride = nil
                end
            end
            for _, group in ipairs(data.SearchSections) do
                group.match = (group.header:GetAttribute("EZ_SearchFolded") or ""):find(query, 1, true) ~= nil
                group.matches = 0
            end
            local count = 0
            for _, item in ipairs(data.SearchItems) do
                local row, group = item.row, item.section
                local inSection = not group or group.originalHeader
                local match = row.Parent and item.originalVisible and inSection and not row:GetAttribute("EZ_SearchSkip") and
                    ((group and group.match) or (row:GetAttribute("EZ_SearchFolded") or ""):find(query, 1, true) ~= nil)
                local visible = match and true or false
                if row.Visible ~= visible then row.Visible = visible end
                if match then
                    count = count + 1
                    if group then group.matches = group.matches + 1 end
                end
            end
            for _, group in ipairs(data.SearchSections) do
                local visible = group.originalHeader and (group.match or group.matches > 0)
                local headerVisible = visible and true or false
                if group.header.Visible ~= headerVisible then group.header.Visible = headerVisible end
                local bodyVisible = visible and (group.searchOverride == nil or group.searchOverride)
                local showBody = bodyVisible and true or false
                if group.body and group.body.Parent and group.body.Visible ~= showBody then group.body.Visible = showBody end
                local rotation = bodyVisible and 0 or -90
                if group.chevron and group.chevron.Parent and group.chevron.Rotation ~= rotation then group.chevron.Rotation = rotation end
                if visible and group.match and group.matches == 0 then count = count + 1 end
            end
            syncSectionVisibility(data)
            return count
        end

        local function hideUnusedGlobalResults(usedGroups, usedResults)
            for i = usedGroups + 1, #globalGroupPool do
                if globalGroupPool[i].Visible then globalGroupPool[i].Visible = false end
            end
            for i = usedResults + 1, #globalResultPool do
                local entry = globalResultPool[i]
                if entry.button.Visible then entry.button.Visible = false end
                entry.data, entry.row, entry.section = nil, nil, nil
            end
        end
        local function clearGlobalResults()
            hideUnusedGlobalResults(0, 0)
        end

        local function updateScopeText()
            local oldScope = searchScopeButton and searchScopeButton.Text
            local oldHint = searchBox and searchBox.PlaceholderText
            if searchScopeButton then
                searchScopeButton.Text = searchGlobal and EZ_Locale.SearchScopeAll or EZ_Locale.SearchScopeTab
                searchScopeButton.TextColor3 = searchGlobal and EZ_Theme.Accent or EZ_Theme.TextDim
            end
            if searchBox then searchBox.PlaceholderText = searchGlobal and EZ_Locale.SearchAll or EZ_Locale.SearchTab end
            if updateSearchLayout and searchBox and searchBox.Parent and
               (oldScope ~= searchScopeButton.Text or oldHint ~= searchBox.PlaceholderText) then
                updateSearchLayout(EZ_Window._compact)
            end
        end

        local function renderGlobalResults(query)
            if not globalResults then return 0 end
            local total, order, groupCount = 0, 0, 0
            local function resultTitle(row)
                local title = row:GetAttribute("EZ_SearchTitle") or ""
                if title:match("%S") then return title end
                local description = row:GetAttribute("EZ_SearchDescription") or ""
                local summary = description:gsub("%s+", " "):gsub("^%s+", ""):gsub("%s+$", "")
                return summary
            end
            local function addGroup(title)
                order = order + 1
                groupCount = groupCount + 1
                local label = globalGroupPool[groupCount]
                if not label then
                    label = Instance.new("TextLabel")
                    label.Name = "EZ_GlobalGroup"
                    label:SetAttribute("EZ_GlobalEntry", true)
                    label.Size = UDim2.new(1, 0, 0, 29)
                    label.BackgroundTransparency = 1
                    label.Font = EZ_Brand.FontMedium
                    label.TextSize = 12
                    label.TextXAlignment = Enum.TextXAlignment.Left
                    label.TextTruncate = Enum.TextTruncate.AtEnd
                    label.Parent = globalResults
                    globalGroupPool[groupCount] = label
                end
                if label.LayoutOrder ~= order then label.LayoutOrder = order end
                if label.Text ~= title then label.Text = title end
                if label.TextColor3 ~= EZ_Theme.TextDim then label.TextColor3 = EZ_Theme.TextDim end
                if not label.Visible then label.Visible = true end
            end
            local function addResult(data, row, section)
                local title = resultTitle(row)
                if title == "" then return end
                total = total + 1
                order = order + 1
                local entry = globalResultPool[total]
                if not entry then
                    local button = Instance.new("TextButton")
                    button.Name = "EZ_GlobalResult"
                    button:SetAttribute("EZ_GlobalEntry", true)
                    button.BorderSizePixel = 0
                    button.Font = EZ_Brand.FontBody
                    button.TextSize = EZ_Visual.ControlText
                    button.TextXAlignment = Enum.TextXAlignment.Left
                    button.TextTruncate = Enum.TextTruncate.AtEnd
                    button.AutoButtonColor = false
                    button.Parent = globalResults
                    EZ_AddRadius(button, 6)
                    local pad = Instance.new("UIPadding")
                    pad.PaddingLeft = UDim.new(0, 10)
                    pad.PaddingRight = UDim.new(0, 10)
                    pad.Parent = button
                    entry = { button = button }
                    globalResultPool[total] = entry
                    button.MouseEnter:Connect(function() button.BackgroundTransparency = 0.5 end)
                    button.MouseLeave:Connect(function() button.BackgroundTransparency = 1 end)
                    button.Activated:Connect(function()
                        local target, targetRow, targetSection = entry.data, entry.row, entry.section
                        if EZ_Destroyed or not target or not targetRow or not target.Page.Parent or not targetRow.Parent then return end
                        searchValue = ""
                        if mobileSearchHeader and compactSearchOpen then
                            compactSearchOpen = false
                            if searchBox and UserInputService:GetFocusedTextBox() == searchBox then searchBox:ReleaseFocus() end
                        end
                        if searchBox then searchBox.Text = "" end
                        if mobileSearchHeader and updateSearchLayout then updateSearchLayout(EZ_Window._compact) end
                        if updateSearchControls then updateSearchControls() end
                        if selectTab then selectTab(target) end
                        if targetSection and targetSection.setCollapsed then targetSection.setCollapsed(false) end
                        task.delay(0.05, function()
                            if EZ_Destroyed or activeData ~= target or searchValue ~= "" or not targetRow.Parent or not target.Page.Parent then return end
                            local scale = EZ_Canvas.FrameVisualScale(frame)
                            local delta = (targetRow.AbsolutePosition.Y - target.Page.AbsolutePosition.Y) / scale
                            local maxY = math.max(0, target.Page.CanvasSize.Y.Offset - target.Page.AbsoluteSize.Y / scale)
                            local currentY = target.Page.CanvasPosition and target.Page.CanvasPosition.Y or 0
                            canvasManager:Forget(target.Page)
                            target.Page.CanvasPosition = Vector2.new(0, math.clamp(currentY + delta - EZ_HeaderGap, 0, maxY))
                        end)
                    end)
                end
                entry.data, entry.row, entry.section = data, row, section
                local button = entry.button
                if button.LayoutOrder ~= order then button.LayoutOrder = order end
                local size, height = button.Size, UserInputService.TouchEnabled and 44 or 36
                if size.X.Scale ~= 1 or size.X.Offset ~= 0 or size.Y.Scale ~= 0 or size.Y.Offset ~= height then
                    button.Size = UDim2.new(1, 0, 0, height)
                end
                if button.BackgroundColor3 ~= EZ_Theme.CardHover then button.BackgroundColor3 = EZ_Theme.CardHover end
                if button.BackgroundTransparency ~= 1 then button.BackgroundTransparency = 1 end
                if button.TextColor3 ~= EZ_Theme.Text then button.TextColor3 = EZ_Theme.Text end
                if button.Text ~= title then button.Text = title end
                if not button.Visible then button.Visible = true end
            end
            for _, data in ipairs(registry) do
                local found = {}
                local sectionsWithItems, sectionMatches = {}, {}
                for _, item in ipairs(data.SearchItems) do
                    local row, section = item.row, item.section
                    local sectionVisible = not section or (section.header and section.header.Parent and section.header.Visible)
                    if row.Parent and row.Visible and sectionVisible and not row:GetAttribute("EZ_SearchSkip") then
                        local sectionMatch = false
                        if section then
                            sectionMatch = sectionMatches[section]
                            if sectionMatch == nil then
                                sectionMatch = (section.header:GetAttribute("EZ_SearchFolded") or ""):find(query, 1, true) ~= nil
                                sectionMatches[section] = sectionMatch
                            end
                        end
                        if (sectionMatch or (row:GetAttribute("EZ_SearchFolded") or ""):find(query, 1, true) ~= nil) and resultTitle(row) ~= "" then
                            found[#found + 1] = row
                            found[#found + 1] = section or false
                            if section then sectionsWithItems[section] = true end
                        end
                    end
                end
                for _, section in ipairs(data.SearchSections) do
                    local header = section.header
                    if header and header.Parent and header.Visible and not sectionsWithItems[section] and
                       (header:GetAttribute("EZ_SearchFolded") or ""):find(query, 1, true) then
                        found[#found + 1] = header
                        found[#found + 1] = section
                    end
                end
                if #found > 0 then
                    addGroup(data.Title)
                    for i = 1, #found, 2 do addResult(data, found[i], found[i + 1] or nil) end
                end
            end
            hideUnusedGlobalResults(groupCount, total)
            return total
        end

        local function applySearch(resetScroll)
            if EZ_Destroyed or not frame.Parent then return end
            if resetScroll then table.clear(searchScrollPositions) end
            local query = EZ_SearchText(searchValue):gsub("^%s+", ""):gsub("%s+$", "")
            local useGlobal = searchGlobal and query ~= "" and globalResults ~= nil
            local count
            if useGlobal then
                restoreSearch(activeData)
                count = renderGlobalResults(query)
                if activeData and activeData.Page and activeData.Page.Visible then activeData.Page.Visible = false end
                local showResults = count > 0
                if globalResults.Visible ~= showResults then globalResults.Visible = showResults end
                if resetScroll then
                    canvasManager:Forget(globalResults)
                    globalResults.CanvasPosition = Vector2.new(0, 0)
                end
            else
                if globalResults then
                    if globalResults.Visible then globalResults.Visible = false end
                    clearGlobalResults()
                end
                if activeData and activeData.Page and not activeData.Page.Visible then activeData.Page.Visible = true end
                count = filterSearch(activeData, query)
                if resetScroll and activeData and activeData.Page then
                    canvasManager:Forget(activeData.Page)
                    activeData.Page.CanvasPosition = Vector2.new(0, 0)
                end
            end
            if searchEmpty then
                local showEmpty = activeData ~= nil and query ~= "" and count == 0
                if searchEmpty.Visible ~= showEmpty then searchEmpty.Visible = showEmpty end
            end
        end

        local function queueSearch()
            if refreshQueued or not activeData or searchValue == "" then return end
            refreshQueued = true
            task.defer(function()
                refreshQueued = false
                if not EZ_Destroyed then applySearch(false) end
            end)
        end

        do
            pageHeading = Instance.new("TextLabel")
            pageHeading.Name = "EZ_ActiveTabTitle"
            pageHeading.Position = UDim2.fromOffset(EZ_PagePadding, 20)
            pageHeading.Size = UDim2.new(0.58, -(EZ_PagePadding * 1.5 + 8), 0, 26)
            pageHeading.BackgroundTransparency = 1
            pageHeading.Text = ""
            pageHeading.Font = EZ_Brand.Font
            pageHeading.TextSize = 20
            pageHeading.TextColor3 = EZ_Theme.Text
            pageHeading.TextXAlignment = Enum.TextXAlignment.Left
            pageHeading.TextTruncate = Enum.TextTruncate.AtEnd
            pageHeading.Parent = content
            EZ_Paint(function() pageHeading.TextColor3 = EZ_Theme.Text end, content)

            local compactSearchRing, compactSearchHandle
            if searchEnabled then
                compactSearchToggle = Instance.new("TextButton")
                compactSearchToggle.Name = "EZ_CompactSearchToggle"
                compactSearchToggle.AnchorPoint = Vector2.new(1, 0.5)
                compactSearchToggle.Position = UDim2.new(1, -84, 0.5, 0)
                compactSearchToggle.Size = UDim2.fromOffset(44, 44)
                compactSearchToggle.BackgroundColor3 = EZ_Theme.CardHover
                compactSearchToggle.BackgroundTransparency = 0.55
                compactSearchToggle.Text = ""
                compactSearchToggle.Font = EZ_Brand.FontBody
                compactSearchToggle.TextSize = 20
                compactSearchToggle.TextColor3 = EZ_Theme.TextDim
                compactSearchToggle.AutoButtonColor = false
                compactSearchToggle.Active = true
                compactSearchToggle.Visible = false
                compactSearchToggle.Parent = titlebar
                EZ_AddRadius(compactSearchToggle, 8)
                EZ_AddStroke(compactSearchToggle, EZ_Theme.Border)

                compactSearchRing = Instance.new("Frame")
                compactSearchRing.Name = "EZ_SearchToggleRing"
                compactSearchRing.AnchorPoint = Vector2.new(0.5, 0.5)
                compactSearchRing.Position = UDim2.new(0.5, -2, 0.5, -2)
                compactSearchRing.Size = UDim2.fromOffset(13, 13)
                compactSearchRing.BackgroundTransparency = 1
                compactSearchRing.Active = false
                compactSearchRing.BorderSizePixel = 0
                compactSearchRing.Parent = compactSearchToggle
                EZ_AddRadius(compactSearchRing, 7)
                local compactSearchStroke = Instance.new("UIStroke")
                compactSearchStroke.Thickness = 1.5
                compactSearchStroke.Color = EZ_Theme.TextDim
                compactSearchStroke.Parent = compactSearchRing

                compactSearchHandle = Instance.new("Frame")
                compactSearchHandle.Name = "EZ_SearchToggleHandle"
                compactSearchHandle.Position = UDim2.new(0.5, 2, 0.5, 4)
                compactSearchHandle.Size = UDim2.fromOffset(7, 2)
                compactSearchHandle.Rotation = 45
                compactSearchHandle.BackgroundColor3 = EZ_Theme.TextDim
                compactSearchHandle.Active = false
                compactSearchHandle.BorderSizePixel = 0
                compactSearchHandle.Parent = compactSearchToggle
                EZ_Paint(function()
                    compactSearchToggle.BackgroundColor3 = EZ_Theme.CardHover
                    compactSearchToggle.TextColor3 = EZ_Theme.TextDim
                    compactSearchStroke.Color = EZ_Theme.TextDim
                    compactSearchHandle.BackgroundColor3 = EZ_Theme.TextDim
                end, compactSearchToggle)
            end

            local searchBar
            local searchBarWidth, scopeButtonWidth = 0, 42
            local stackedSearchControls, showSearchIcon = false, true
            local appliedSearchControls
            local cachedHint, cachedHintFont, cachedHintSize, cachedHintWidth
            local cachedScope, cachedScopeFont, cachedScopeSize, cachedScopeWidth
            local function measureSearchText(text, size, font)
                text = tostring(text or "")
                local ok, bounds = pcall(function()
                    return TextService:GetTextSize(text, size, font, Vector2.new(100000, 1000))
                end)
                if ok and bounds and type(bounds.X) == "number" and (bounds.X > 0 or text == "") then return math.ceil(bounds.X) end
                return math.ceil(#text * size * 0.6)
            end
            if searchEnabled then
                searchBar = Instance.new("Frame")
                searchBar.Name = "EZ_SearchBar"
                searchBar.Position = UDim2.fromOffset(EZ_PagePadding, 34)
                searchBar.Size = UDim2.new(1, -2 * EZ_PagePadding, 0, 36)
                searchBar.BackgroundColor3 = EZ_Theme.Background
                searchBar.BorderSizePixel = 0
                searchBar.Parent = content
                EZ_AddRadius(searchBar, 10)
                local searchFocused, searchStroke = false, nil
                EZ_Paint(function()
                    if searchStroke then searchStroke.Color = searchFocused and EZ_Theme.Accent or EZ_Theme.BorderHover end
                end, searchBar)
                searchStroke = EZ_AddStroke(searchBar, EZ_Theme.BorderHover, 1, searchBar, function()
                    return searchFocused and EZ_Theme.Accent or EZ_Theme.BorderHover
                end)
                EZ_RegTrans(searchBar)
                local searchIcon = EZ_CreateIcon(searchBar, "search", 14)
                searchIcon.Name = "EZ_SearchIcon"
                searchIcon.Position = UDim2.fromOffset(10, 11)
                searchIcon.ImageColor3 = EZ_Theme.TextDim
                searchBox = Instance.new("TextBox")
                searchBox.Name = "EZ_SearchInput"
                searchBox.Position = UDim2.fromOffset(30, 0)
                searchBox.Size = UDim2.new(1, -76, 1, 0)
                searchBox.BackgroundTransparency = 1
                searchBox.ClipsDescendants = true
                searchBox.Text = ""
                searchBox.PlaceholderText = EZ_Locale.SearchTab
                searchBox.ClearTextOnFocus = false
                searchBox.Font = EZ_Brand.FontBody
                searchBox.TextSize = 12
                searchBox.TextColor3 = EZ_Theme.Text
                searchBox.PlaceholderColor3 = EZ_Theme.TextDim
                searchBox.TextXAlignment = Enum.TextXAlignment.Left
                searchBox.Parent = searchBar
                searchBox.Focused:Connect(function()
                    searchFocused = true
                    EZ_Animate(searchStroke, EZ_Ease.Fast, { Color = EZ_Theme.Accent }):Play()
                    EZ_Animate(searchIcon, EZ_Ease.Fast, { ImageColor3 = EZ_Theme.Accent }):Play()
                end)
                searchBox.FocusLost:Connect(function()
                    searchFocused = false
                    EZ_Animate(searchStroke, EZ_Ease.Fast, { Color = EZ_Theme.BorderHover }):Play()
                    EZ_Animate(searchIcon, EZ_Ease.Fast, { ImageColor3 = EZ_Theme.TextDim }):Play()
                end)
                local clear = Instance.new("TextButton")
                clear.Name = "EZ_SearchClear"
                clear.AnchorPoint = Vector2.new(1, 0)
                clear.Position = UDim2.new(1, 0, 0, 0)
                clear.Size = UDim2.fromOffset(34, 36)
                clear.BackgroundTransparency = 1
                clear.Text = "×"
                clear.TextSize = 18
                clear.TextColor3 = EZ_Theme.TextDim
                clear.Font = EZ_Brand.FontBody
                clear.AutoButtonColor = false
                clear.Visible = false
                clear.Parent = searchBar
                searchScopeButton = Instance.new("TextButton")
                searchScopeButton.Name = "EZ_SearchScope"
                searchScopeButton.AnchorPoint = Vector2.new(1, 0.5)
                searchScopeButton.Position = UDim2.new(1, -4, 0.5, 0)
                searchScopeButton.Size = UDim2.fromOffset(42, 26)
                searchScopeButton.BackgroundColor3 = EZ_Theme.CardHover
                searchScopeButton.BackgroundTransparency = 0.25
                searchScopeButton.Text = ""
                searchScopeButton.Font = EZ_Brand.FontMedium
                searchScopeButton.TextSize = 11
                searchScopeButton.TextColor3 = EZ_Theme.TextDim
                searchScopeButton.TextTruncate = Enum.TextTruncate.AtEnd
                searchScopeButton.AutoButtonColor = false
                searchScopeButton.Parent = searchBar
                EZ_AddRadius(searchScopeButton, 6)
                EZ_AddStroke(searchScopeButton, EZ_Theme.Border)
                updateSearchControls = function()
                    local hasText = searchValue ~= ""
                    local mobile = EZ_Window._mobile == true
                    local rowWidth = stackedSearchControls and searchBarWidth or nil
                    if appliedSearchControls and appliedSearchControls.hasText == hasText and appliedSearchControls.mobile == mobile and
                       appliedSearchControls.stacked == stackedSearchControls and appliedSearchControls.showIcon == showSearchIcon and
                       appliedSearchControls.scopeWidth == scopeButtonWidth and appliedSearchControls.rowWidth == rowWidth then return end
                    appliedSearchControls = { hasText = hasText, mobile = mobile, stacked = stackedSearchControls, showIcon = showSearchIcon,
                        scopeWidth = scopeButtonWidth, rowWidth = rowWidth }
                    clear.Visible = hasText
                    if stackedSearchControls then
                        local inputLeft = showSearchIcon and 30 or 6
                        local inputHeight = mobile and 36 or 30
                        local buttonTop = mobile and 36 or 32
                        local buttonHeight = mobile and 36 or 28
                        searchIcon.Visible = showSearchIcon
                        searchIcon.Position = UDim2.fromOffset(10, math.floor((inputHeight - 14) / 2))
                        searchBox.Position = UDim2.fromOffset(inputLeft, 0)
                        searchBox.Size = UDim2.new(1, -(inputLeft + 6), 0, inputHeight)
                        local buttonLimit = math.max(1, (searchBarWidth - 12) / (hasText and 2 or 1))
                        searchScopeButton.AnchorPoint = Vector2.new(0, 0)
                        searchScopeButton.Position = UDim2.fromOffset(4, buttonTop)
                        searchScopeButton.Size = UDim2.fromOffset(math.min(scopeButtonWidth, buttonLimit), buttonHeight)
                        clear.AnchorPoint = Vector2.new(1, 0)
                        clear.Position = UDim2.new(1, -4, 0, buttonTop)
                        clear.Size = UDim2.fromOffset(math.min(mobile and 40 or 34, buttonLimit), buttonHeight)
                    else
                        local barHeight = mobile and 40 or 34
                        searchIcon.Visible = true
                        searchIcon.Position = UDim2.fromOffset(10, math.floor((barHeight - 14) / 2))
                        searchBox.Position = UDim2.fromOffset(30, 0)
                        local clearWidth = hasText and (mobile and 40 or 34) or 0
                        searchBox.Size = UDim2.new(1, -(30 + scopeButtonWidth + 4 + clearWidth), 1, 0)
                        searchScopeButton.AnchorPoint = Vector2.new(1, 0.5)
                        searchScopeButton.Position = UDim2.new(1, -clearWidth, 0.5, 0)
                        searchScopeButton.Size = UDim2.fromOffset(scopeButtonWidth, mobile and 40 or 28)
                        clear.AnchorPoint = Vector2.new(1, 0)
                        clear.Position = UDim2.new(1, 0, 0, 0)
                        clear.Size = UDim2.fromOffset(mobile and 40 or 34, barHeight)
                    end
                end
                updateScopeText()
                searchEmpty = Instance.new("TextLabel")
                searchEmpty.Name = "EZ_SearchEmpty"
                searchEmpty.Position = UDim2.fromOffset(12, searchHeight)
                searchEmpty.Size = UDim2.new(1, -24, 1, -searchHeight)
                searchEmpty.BackgroundTransparency = 1
                searchEmpty.Text = EZ_Locale.SearchEmpty
                searchEmpty.Font = EZ_Brand.FontBody
                searchEmpty.TextSize = 13
                searchEmpty.TextColor3 = EZ_Theme.TextDim
                searchEmpty.TextWrapped = true
                searchEmpty.Visible = false
                searchEmpty.Parent = content
                globalResults = Instance.new("ScrollingFrame")
                globalResults.Name = "EZ_GlobalSearchResults"
                globalResults.Position = UDim2.fromOffset(0, searchHeight)
                globalResults.Size = UDim2.new(1, 0, 1, -searchHeight)
                globalResults.BackgroundTransparency = 1
                globalResults.BorderSizePixel = 0
                globalResults.ScrollBarThickness = 3
                globalResults.ScrollBarImageColor3 = EZ_Theme.BorderHover
                globalResults.AutomaticCanvasSize = Enum.AutomaticSize.None
                globalResults.CanvasSize = UDim2.fromOffset(0, 0)
                globalResults.ScrollingDirection = Enum.ScrollingDirection.Y
                globalResults.Visible = false
                globalResults.Parent = content
                local resultsLayout = Instance.new("UIListLayout")
                resultsLayout.SortOrder = Enum.SortOrder.LayoutOrder
                resultsLayout.Padding = UDim.new(0, 2)
                resultsLayout.Parent = globalResults
                local resultsPadding = Instance.new("UIPadding")
                resultsPadding.PaddingTop = UDim.new(0, EZ_HeaderGap)
                resultsPadding.PaddingBottom = UDim.new(0, 16)
                resultsPadding.PaddingLeft = UDim.new(0, EZ_PagePadding)
                resultsPadding.PaddingRight = UDim.new(0, EZ_PagePadding)
                resultsPadding.Parent = globalResults
                canvasManager:Register(globalResults, resultsLayout, resultsPadding)
                EZ_Paint(function()
                    globalResults.ScrollBarImageColor3 = EZ_Theme.BorderHover
                    for _, child in ipairs(globalResults:GetChildren()) do
                        if child:GetAttribute("EZ_GlobalEntry") then
                            if child:IsA("TextButton") then
                                child.BackgroundColor3 = EZ_Theme.CardHover
                                child.TextColor3 = EZ_Theme.Text
                            elseif child:IsA("TextLabel") then
                                child.TextColor3 = EZ_Theme.TextDim
                            end
                        end
                    end
                end, globalResults)
                EZ_Paint(function()
                    searchBar.BackgroundColor3 = EZ_Theme.Background
                    searchScopeButton.BackgroundColor3 = EZ_Theme.CardHover
                    searchIcon.ImageColor3 = searchFocused and EZ_Theme.Accent or EZ_Theme.TextDim
                    searchBox.TextColor3 = EZ_Theme.Text
                    searchBox.PlaceholderColor3 = EZ_Theme.TextDim
                    clear.TextColor3 = EZ_Theme.TextDim
                    updateScopeText()
                    searchEmpty.TextColor3 = EZ_Theme.TextDim
                end, searchBar)
                EZ_OnLocaleChange(function()
                    if searchBox.Parent then updateScopeText() end
                    if searchEmpty.Parent then searchEmpty.Text = EZ_Locale.SearchEmpty end
                    queueSearch()
                end)
                searchBox:GetPropertyChangedSignal("Text"):Connect(function()
                    if updatingSearchBox then return end
                    searchValue = searchBox.Text
                    if mobileSearchHeader and searchValue ~= "" and not compactSearchOpen then
                        compactSearchOpen = true
                        if updateSearchLayout then updateSearchLayout(EZ_Window._compact) end
                    end
                    updateSearchControls()
                    EZ_CloseDropdown()
                    applySearch(true)
                end)
                clear.Activated:Connect(function() searchBox.Text = "" end)
                searchScopeButton.Activated:Connect(function()
                    EZ_Window:SetSearchScope(searchGlobal and "tab" or "global")
                end)
                EZ_Window.SearchBox = searchBox
                EZ_Window.SearchScopeButton = searchScopeButton
                EZ_Window.GlobalSearchResults = globalResults
            end
            updateSearchLayout = function(compact)
                local sidebarWidth = EZ_ContentSidebarWidth()
                local contentWidth = math.max(0, frame.Size.X.Offset - sidebarWidth)
                local availableWidth = math.max(0, contentWidth - EZ_PagePadding * 2)
                mobileSearchHeader = true
                pageHeading.Visible = activeData ~= nil
                if mobileSearchHeader and searchValue ~= "" then compactSearchOpen = true end
                local stacked = (compact and (EZ_Window._layoutAutoScale or 1) >= 1) or contentWidth < EZ_PagePadding * 2 + EZ_MinColumnWidth * 1.5
                local hintWidth, neededSearchWidth = 0, 0
                if searchBar then
                    local hint, hintFont, hintSize = searchBox.PlaceholderText, searchBox.Font, searchBox.TextSize
                    if hint ~= cachedHint or hintFont ~= cachedHintFont or hintSize ~= cachedHintSize then
                        cachedHint, cachedHintFont, cachedHintSize = hint, hintFont, hintSize
                        cachedHintWidth = measureSearchText(hint, hintSize, hintFont)
                    end
                    local scope, scopeFont, scopeSize = searchScopeButton.Text, searchScopeButton.Font, searchScopeButton.TextSize
                    if scope ~= cachedScope or scopeFont ~= cachedScopeFont or scopeSize ~= cachedScopeSize then
                        cachedScope, cachedScopeFont, cachedScopeSize = scope, scopeFont, scopeSize
                        cachedScopeWidth = measureSearchText(scope, scopeSize, scopeFont)
                    end
                    hintWidth = cachedHintWidth or 0
                    scopeButtonWidth = math.clamp((cachedScopeWidth or 0) + 14, 42, 84)
                    neededSearchWidth = 30 + hintWidth + 8 + scopeButtonWidth
                    if availableWidth < neededSearchWidth + 120 + 8 then stacked = true end
                end
                if compactSearchToggle then
                    compactSearchToggle.Visible = mobileSearchHeader and not (EZ_Window.Minimized and EZ_Window.MinimizeMode == "shrink")
                    compactSearchToggle.Text = compactSearchOpen and "×" or ""
                    compactSearchRing.Visible = not compactSearchOpen
                    compactSearchHandle.Visible = not compactSearchOpen
                end
                if mobileSearchHeader then
                    stacked = true
                    pageHeading.Position = UDim2.fromOffset(EZ_PagePadding, 8)
                    pageHeading.Size = UDim2.new(1, -(2 * EZ_PagePadding), 0, 24)
                    pageHeading.TextSize = compact and 16 or 17
                else
                    pageHeading.Position = UDim2.fromOffset(EZ_PagePadding, stacked and 6 or (searchEnabled and 21 or 16))
                    pageHeading.TextSize = stacked and 16 or 18
                end
                if searchBar then
                    searchBar.Visible = not mobileSearchHeader or compactSearchOpen
                    searchBar.AnchorPoint = stacked and Vector2.new(0, 0) or Vector2.new(1, 0)
                    searchBar.Position = stacked and UDim2.fromOffset(EZ_PagePadding, mobileSearchHeader and 38 or 34) or UDim2.new(1, -EZ_PagePadding, 0, 18)
                    local widthOffset
                    if stacked then
                        searchBarWidth = availableWidth
                        if not mobileSearchHeader then pageHeading.Size = UDim2.new(1, -2 * EZ_PagePadding, 0, 24) end
                    else
                        local preferred = contentWidth * 0.48 - EZ_PagePadding / 2
                        searchBarWidth = math.min(math.max(preferred, neededSearchWidth), availableWidth - 128)
                        widthOffset = searchBarWidth - contentWidth * 0.48
                        pageHeading.Size = UDim2.new(0.52, -(2 * EZ_PagePadding + 8 + widthOffset), 0, 24)
                    end
                    stackedSearchControls = searchBarWidth < math.max(145, neededSearchWidth)
                    showSearchIcon = searchBarWidth >= 100 and (not stackedSearchControls or hintWidth <= searchBarWidth - 36)
                    local barHeight = stackedSearchControls and (EZ_Window._mobile and 72 or 62) or (EZ_Window._mobile and 40 or 34)
                    searchBar.Size = stacked and UDim2.new(1, -2 * EZ_PagePadding, 0, barHeight) or UDim2.new(0.48, widthOffset, 0, barHeight)
                    updateSearchControls()
                elseif not mobileSearchHeader then
                    pageHeading.Size = UDim2.new(1, -2 * EZ_PagePadding, 0, 24)
                end
                local bottom = pageHeading.Position.Y.Offset + pageHeading.Size.Y.Offset
                if searchBar and searchBar.Visible then bottom = math.max(bottom, searchBar.Position.Y.Offset + searchBar.Size.Y.Offset) end
                local nextHeight = bottom > 0 and bottom + EZ_HeaderGap or 0
                if searchHeight ~= nextHeight then
                    searchHeight = nextHeight
                    if searchEmpty then
                        searchEmpty.Position = UDim2.fromOffset(12, searchHeight)
                        searchEmpty.Size = UDim2.new(1, -24, 1, -searchHeight)
                    end
                    if globalResults then
                        globalResults.Position = UDim2.fromOffset(0, searchHeight)
                        globalResults.Size = UDim2.new(1, 0, 1, -searchHeight)
                    end
                    for _, data in ipairs(registry) do
                        if data.Page and data.Page.Parent then
                            if data.PageTween then pcall(function() data.PageTween:Cancel() end); data.PageTween = nil end
                            data.Page.Position = UDim2.fromOffset(0, searchHeight)
                            data.Page.Size = UDim2.new(1, 0, 1, -searchHeight)
                        end
                    end
                end
            end
            if compactSearchToggle then
                compactSearchToggle.Activated:Connect(function()
                    if not mobileSearchHeader then return end
                    if EZ_Window._sidebarOpen and EZ_Window.SetSidebarCollapsed then EZ_Window:SetSidebarCollapsed(true, true) end
                    compactSearchOpen = not compactSearchOpen
                    if not compactSearchOpen then
                        if UserInputService:GetFocusedTextBox() == searchBox then searchBox:ReleaseFocus() end
                        if searchValue ~= "" then EZ_Window:SetSearch("") end
                    end
                    updateSearchLayout(EZ_Window._compact)
                    if compactSearchOpen and searchBox and searchBox.Parent then searchBox:CaptureFocus() end
                end)
            end
            updateSearchLayout(EZ_Window._compact)
        end
        local function updatePageHeading(data)
            if not pageHeading or not data then return end
            pageHeading.Text = data.Title
            pageHeading.Visible = true
            mobileTabTitle.Text = data.Title
        end
        function EZ_Window:SetSearch(value)
            if EZ_Destroyed then return false, "Window was destroyed" end
            searchValue = tostring(value or "")
            if searchBox then
                local wasUpdating = updatingSearchBox
                updatingSearchBox = true
                searchBox.Text = searchValue
                updatingSearchBox = wasUpdating
                searchValue = searchBox.Text
            end
            if mobileSearchHeader and searchValue ~= "" and not compactSearchOpen then
                compactSearchOpen = true
                if updateSearchLayout then updateSearchLayout(self._compact) end
            end
            if updateSearchControls then updateSearchControls() end
            EZ_CloseDropdown()
            applySearch(true)
        end
        function EZ_Window:GetSearch() return searchValue end
        function EZ_Window:SetSearchScope(scope, silent)
            if EZ_Destroyed then return false, "Window was destroyed" end
            if scope == "all" then scope = "global" end
            if scope ~= "tab" and scope ~= "global" then return false, "Expected tab or global" end
            if scope == "global" and not searchEnabled then return false, "Search UI is disabled" end
            if searchGlobal == (scope == "global") then return true end
            local filtered = searchValue:match("%S") ~= nil
            local page = activeData and activeData.Page
            local source = filtered and (searchGlobal and globalResults or page)
            local position = source and canvasManager:GetPosition(source)
            if source then
                if position then searchScrollPositions[source] = position end
                canvasManager:Forget(source)
            end
            restoreSearch(activeData)
            searchGlobal = scope == "global"
            updateScopeText()
            applySearch(false)
            local target = filtered and (searchGlobal and globalResults or page)
            local targetPosition = target and (searchScrollPositions[target] or position)
            if target and target ~= source and targetPosition then canvasManager:RestorePosition(target, targetPosition) end
            if not silent and self.AutoSave and self._ScheduleSave then self:_ScheduleSave(self.CurrentConfig) end
            return true
        end
        function EZ_Window:GetSearchScope() return searchGlobal and "global" or "tab" end
        EZ_Window._sidebarOpen = false
        local dockViewWidth, dockContentWidth = 1, 0
        local dockHeight = 76
        local ensureQueued, ensureTarget, ensureVersion = false, nil, 0
        local dockSettleDelay, dockMaxAttempts = 0.05, 12
        local dockLastMovement = -math.huge
        local updateDockLayout, queueDockLayout

        local function dockScrollBound()
            local maximum = math.max(0, dockContentWidth - dockViewWidth)
            local visualScale = tabsContainer.AbsoluteWindowSize.X / math.max(1, dockViewWidth)
            local frameScale = tonumber(frame:GetAttribute("EZ_Scale")) or 1
            return maximum * math.max(1, visualScale, frameScale)
        end
        local function updateDockArrows()
            local position = tabsContainer.CanvasPosition.X
            local canLeft = position > 0.5
            local canRight = position < dockScrollBound() - 0.5
            local first, last = registry[1], registry[#registry]
            local view = tabsContainer.AbsoluteWindowSize.X
            if first and last and view > 0 and first.Button.AbsoluteSize.X > 0 and last.Button.AbsoluteSize.X > 0 then
                local origin = tabsContainer.AbsolutePosition.X
                local firstLeft = first.Button.AbsolutePosition.X - origin
                local lastRight = last.Button.AbsolutePosition.X - origin + last.Button.AbsoluteSize.X
                local expectedSpan = dockContentWidth * view / math.max(1, dockViewWidth)
                if math.abs((lastRight - firstLeft) - expectedSpan) <= math.max(2, expectedSpan * 0.02) then
                    canLeft = firstLeft < -0.5
                    canRight = lastRight > view + 0.5
                end
            end
            if dockLeft.Active ~= canLeft then dockLeft.Active = canLeft end
            if dockRight.Active ~= canRight then dockRight.Active = canRight end
            local leftTransparency, rightTransparency = canLeft and 0 or 0.6, canRight and 0 or 0.6
            if dockLeft.TextTransparency ~= leftTransparency then dockLeft.TextTransparency = leftTransparency end
            if dockRight.TextTransparency ~= rightTransparency then dockRight.TextTransparency = rightTransparency end
        end
        local arrowsQueued = false
        local function queueDockArrows()
            if arrowsQueued then return end
            arrowsQueued = true
            task.delay(0.05, function()
                arrowsQueued = false
                if frame.Parent and not EZ_Destroyed then updateDockArrows() end
            end)
        end
        local function scrollDockTo(position)
            local nextPosition = math.clamp(position, 0, dockScrollBound())
            if math.abs(tabsContainer.CanvasPosition.X - nextPosition) > 0.0001 or tabsContainer.CanvasPosition.Y ~= 0 then
                dockLastMovement = tick()
                tabsContainer.CanvasPosition = Vector2.new(nextPosition, 0)
            end
            queueDockArrows()
        end
        local function dockSnapshot(data)
            if not data or not data.DockX or not data.DockWidth or not data.Button.Parent then return nil end
            local view, width = tabsContainer.AbsoluteWindowSize.X, data.Button.AbsoluteSize.X
            if view <= 0 or width <= 0 then return nil end
            local scale = view / math.max(1, dockViewWidth)
            if math.abs(width - data.DockWidth * scale) > math.max(2, width * 0.03) then return nil end
            local first, last = registry[1], registry[#registry]
            if not first or not last or first.Button.AbsoluteSize.X <= 0 or last.Button.AbsoluteSize.X <= 0 then return nil end
            local firstLeft = first.Button.AbsolutePosition.X - tabsContainer.AbsolutePosition.X
            local span = last.Button.AbsolutePosition.X + last.Button.AbsoluteSize.X - first.Button.AbsolutePosition.X
            local expectedSpan = dockContentWidth * scale
            if math.abs(span - expectedSpan) > math.max(2, expectedSpan * 0.02) then return nil end
            local position = tabsContainer.CanvasPosition.X
            if dockContentWidth > dockViewWidth then
                local visualOffset = -firstLeft
                local mismatch = math.min(math.abs(visualOffset - position), math.abs(visualOffset - position * scale))
                if mismatch > 2 then return nil end
            end
            return {
                left = data.Button.AbsolutePosition.X - tabsContainer.AbsolutePosition.X,
                width = width, view = view, scale = scale, position = position,
                dockX = data.DockX, dockWidth = data.DockWidth, dockView = dockViewWidth,
            }
        end
        local function dockCorrection(snapshot)
            if snapshot.width > snapshot.view + 0.5 then return snapshot.left end
            if snapshot.left < -0.25 then return snapshot.left end
            local right = snapshot.left + snapshot.width
            if right > snapshot.view + 0.25 then return right - snapshot.view end
            return 0
        end
        local function cancelEnsureDock()
            ensureVersion = ensureVersion + 1
            ensureTarget = nil
        end
        local function ensureDockVisible(data, version)
            if not data or not data.DockX or not data.DockWidth then return end
            local previous = dockSnapshot(data)
            if not previous or dockCorrection(previous) ~= 0 then
                local position = tabsContainer.CanvasPosition.X
                if data.DockX < position then
                    position = data.DockX
                elseif data.DockX + data.DockWidth > position + dockViewWidth then
                    position = data.DockX + data.DockWidth - dockViewWidth
                end
                scrollDockTo(position)
            end
            local function verify(attempt, before, visibleOnce)
                if version ~= ensureVersion or EZ_Destroyed or not frame.Parent or EZ_Window.Minimized
                    or not frame.Visible or not sidebar.Visible or activeData ~= data then return end
                local current = dockSnapshot(data)
                if not current then
                    if attempt < dockMaxAttempts then task.delay(dockSettleDelay, function() verify(attempt + 1, before, false) end) end
                    return
                end
                local difference = dockCorrection(current)
                if difference == 0 then
                    updateDockArrows()
                    if attempt < dockMaxAttempts and (not visibleOnce or tick() - dockLastMovement < dockSettleDelay * 4) then
                        task.delay(dockSettleDelay, function() verify(attempt + 1, current, true) end)
                    end
                    return
                end
                local rate = current.scale
                if before and before.dockX == current.dockX and before.dockWidth == current.dockWidth
                    and before.dockView == current.dockView and math.abs(before.view - current.view) < 1 then
                    local movedCanvas = current.position - before.position
                    local movedPixels = before.left - current.left
                    if math.abs(movedCanvas) > 0.25 then
                        if math.abs(movedPixels) < 0.1 then
                            if attempt < dockMaxAttempts then task.delay(dockSettleDelay, function() verify(attempt + 1, before, false) end) end
                            return
                        end
                        local measured = movedPixels / movedCanvas
                        if measured > math.min(1, current.scale) * 0.5 and measured < math.max(1, current.scale) * 2 then
                            rate = measured
                        end
                    end
                end
                if rate <= 0 then return end
                scrollDockTo(current.position + difference / rate)
                if attempt < dockMaxAttempts then task.delay(dockSettleDelay, function() verify(attempt + 1, current, false) end) end
            end
            task.delay(dockSettleDelay, function() verify(1, previous, false) end)
        end
        local function queueEnsureDock(data)
            ensureVersion = ensureVersion + 1
            ensureTarget = data
            if ensureQueued then return end
            ensureQueued = true
            task.defer(function()
                ensureQueued = false
                local target, version = ensureTarget, ensureVersion
                ensureTarget = nil
                if frame.Parent and not EZ_Destroyed and not EZ_Window.Minimized then ensureDockVisible(target, version) end
            end)
        end
        tabsContainer:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
            dockLastMovement = tick()
            queueDockArrows()
        end)
        tabsContainer.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.MouseButton2 then cancelEnsureDock() end
        end)
        tabsContainer.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseWheel then cancelEnsureDock() end
        end)
        dockLeft.Activated:Connect(function()
            cancelEnsureDock()
            scrollDockTo(tabsContainer.CanvasPosition.X - math.max(80, dockViewWidth * 0.8))
        end)
        dockRight.Activated:Connect(function()
            cancelEnsureDock()
            scrollDockTo(tabsContainer.CanvasPosition.X + math.max(80, dockViewWidth * 0.8))
        end)

        local function updateSidebarTab(data)
            local hasIcon = data.Icon and data.Icon.Image ~= ""
            local buttonWidth = data.DockWidth or data.Button.Size.X.Offset
            local showIcon = hasIcon and buttonWidth >= 40 + sidebarTextSize
            data.IconInitial.Visible = false
            if data.Icon then
                data.Icon.Visible = showIcon
                data.Icon.AnchorPoint = Vector2.new(0, 0.5)
                data.Icon.Position = UDim2.new(0, 10, 0.5, 0)
                data.Icon.Size = UDim2.fromOffset(16, 16)
            end
            local textLeft = showIcon and 31 or math.min(7, math.floor(buttonWidth / 4))
            local textRight = showIcon and 9 or textLeft
            data.Label.Visible = true
            data.Label.Text = data.Title
            data.Label.Position = UDim2.fromOffset(textLeft, 0)
            data.Label.Size = UDim2.new(1, -(textLeft + textRight), 1, 0)
            data.Label.TextXAlignment = Enum.TextXAlignment.Center
        end
        local function measureDockTab(data, touchTarget)
            local hasIcon = data.Icon and data.Icon.Image ~= ""
            local mobile = EZ_Window._mobile == true
            local minimum = mobile and touchTarget or 78
            local padding = mobile and (hasIcon and 40 or 16) or (hasIcon and 44 or 28)
            local cache = data.DockMeasure
            if cache and cache.title == data.Title and cache.icon == hasIcon and cache.minimum == minimum and cache.padding == padding then return cache.width end
            local ok, bounds = pcall(function()
                return TextService:GetTextSize(data.Title, sidebarTextSize, sidebarFont, Vector2.new(10000, 1000))
            end)
            local textWidth = ok and bounds and tonumber(bounds.X) or nil
            if not textWidth or textWidth ~= textWidth or textWidth < 0 then textWidth = #data.Title * sidebarTextSize * 0.6 end
            local width = math.clamp(math.ceil(textWidth) + padding, minimum, 190)
            data.DockMeasure = { title = data.Title, icon = hasIcon, minimum = minimum, padding = padding, width = width }
            return width
        end
        local lastResponsiveCompact, lastResponsiveMobile, lastResponsiveScale, lastTwoColumns
        local function EZ_CanUseTwoColumns(sidebarWidth)
            if not EZ_AllowTwoColumns then return false end
            local width = frame.Size.X.Offset - sidebarWidth
            if (EZ_Window._layoutAutoScale or 1) < 1 then
                local minimum = EZ_PagePadding * 2 + EZ_ColumnGap + math.max(EZ_MinColumnWidth, 300) * 2
                return width >= minimum
            end
            if EZ_Window._compact then return false end
            return width >= EZ_ColumnThreshold
        end
        updateDockLayout = function()
            local width = math.max(1, frame.Size.X.Offset)
            local height = math.max(1, frame.Size.Y.Offset)
            local margin = (EZ_Window._compact or EZ_Window._mobile) and 8 or 12
            local bottomInset = (EZ_Window._compact or EZ_Window._mobile) and 8 or 10
            local actualWidth = math.max(1, width - margin * 2)
            local visualScale = math.max(0.1, tonumber(frame:GetAttribute("EZ_Scale")) or 1)
            local touchTarget = math.clamp(math.ceil(44 / visualScale), 44, 70)
            local tabHeight = EZ_Window._mobile and touchTarget or 40
            dockHeight = tabHeight + 12
            sidebar.Size = UDim2.fromOffset(actualWidth, dockHeight)
            sidebar.Position = UDim2.new(0.5, 0, 1, -bottomInset)
            local top = math.floor((dockHeight - tabHeight) / 2)
            local padding = EZ_Window._mobile and 8 or 7
            padding = math.min(padding, math.floor(actualWidth / 8))
            local moreGap, gap = 8, EZ_Window._mobile and 2 or 4
            local moreWidth = math.min(EZ_Window._mobile and touchTarget or 40, math.max(1, actualWidth - padding * 2 - moreGap - 1))
            slay.Padding = UDim.new(0, gap)
            local baseView = math.max(1, actualWidth - padding * 2 - moreWidth - moreGap)
            local widths = {}
            local fittedIntrinsic = math.max(0, #registry - 1) * gap
            for index, data in ipairs(registry) do
                local tabWidth = measureDockTab(data, touchTarget)
                widths[index] = tabWidth
                fittedIntrinsic = fittedIntrinsic + math.min(tabWidth, baseView)
            end
            local overflow = fittedIntrinsic > baseView
            local arrowWidth = overflow and (EZ_Window._mobile and touchTarget or 30) or 0
            local minimumView = EZ_Window._mobile and touchTarget or 64
            local showArrows = overflow and baseView - arrowWidth * 2 >= minimumView
            if not showArrows then arrowWidth = 0 end
            dockViewWidth = math.max(1, baseView - arrowWidth * 2)
            local extra = not overflow and #registry > 0 and math.floor(math.max(0, dockViewWidth - fittedIntrinsic) / #registry) or 0
            dockContentWidth = math.max(0, #registry - 1) * gap
            for index, data in ipairs(registry) do
                local buttonWidth = math.min(190, dockViewWidth, widths[index] + extra)
                data.DockWidth = buttonWidth
                local buttonSize = UDim2.fromOffset(buttonWidth, tabHeight)
                if data.Button.Size ~= buttonSize then data.Button.Size = buttonSize end
                if data.PanelButton then
                    local itemSize = UDim2.new(1, 0, 0, EZ_Window._mobile and touchTarget or 42)
                    if data.PanelButton.Size ~= itemSize then data.PanelButton.Size = itemSize end
                end
                updateSidebarTab(data)
                dockContentWidth = dockContentWidth + buttonWidth
            end
            local canvasWidth = math.max(dockViewWidth, dockContentWidth)
            local start = not overflow and math.max(0, (dockViewWidth - dockContentWidth) / 2) or 0
            local x = start
            for _, data in ipairs(registry) do
                data.DockX = x
                x = x + data.DockWidth + gap
            end
            slay.HorizontalAlignment = overflow and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Center
            tabsContainer.Position = UDim2.fromOffset(padding + arrowWidth, top)
            tabsContainer.Size = UDim2.fromOffset(dockViewWidth, tabHeight)
            tabsContainer.CanvasSize = UDim2.fromOffset(canvasWidth, tabHeight)
            dockLeft.Visible, dockRight.Visible = showArrows, showArrows
            dockLeft.Position = UDim2.fromOffset(padding, top)
            dockLeft.Size = UDim2.fromOffset(arrowWidth, tabHeight)
            dockRight.Position = UDim2.fromOffset(padding + arrowWidth + dockViewWidth, top)
            dockRight.Size = UDim2.fromOffset(arrowWidth, tabHeight)
            dockMore.Position = UDim2.fromOffset(actualWidth - padding - moreWidth, top)
            dockMore.Size = UDim2.fromOffset(moreWidth, tabHeight)
            scrollDockTo(tabsContainer.CanvasPosition.X)
            if activeData then queueEnsureDock(activeData) end

            content.Position = UDim2.fromOffset(0, EZ_TITLEBAR_HEIGHT)
            content.Size = UDim2.new(1, 0, 1, -(EZ_TITLEBAR_HEIGHT + dockHeight + bottomInset + 8))
            sidebarBackdrop.Position = content.Position
            sidebarBackdrop.Size = content.Size
            sidebarBackdrop.Visible = EZ_Window._sidebarOpen == true
            dockPanel.Visible = EZ_Window._sidebarOpen == true
            local panelWidth = math.max(1, math.min(420, width - 24))
            local panelHeight = math.max(96, math.min(300, height - EZ_TITLEBAR_HEIGHT - dockHeight - bottomInset - 16))
            dockPanel.Size = UDim2.fromOffset(panelWidth, panelHeight)
            dockPanel.Position = UDim2.new(0.5, 0, 1, -(dockHeight + bottomInset + 8))
            local panelHeader = EZ_Window._mobile and touchTarget or 40
            local searchBoxHeight = EZ_Window._mobile and touchTarget or 36
            local searchTop = panelHeader + 4
            local listTop = searchTop + searchBoxHeight + 6
            dockPanelTitle.Position = UDim2.fromOffset(16, 0)
            dockPanelTitle.Size = UDim2.new(1, -(panelHeader + 28), 0, panelHeader)
            dockClose.Position = UDim2.new(1, -4, 0, 0)
            dockClose.Size = UDim2.fromOffset(panelHeader, panelHeader)
            dockSearchSurface.Position = UDim2.fromOffset(12, searchTop)
            dockSearchSurface.Size = UDim2.new(1, -24, 0, searchBoxHeight)
            dockList.Position = UDim2.fromOffset(8, listTop)
            dockList.Size = UDim2.new(1, -16, 1, -(listTop + 8))
            dockEmpty.Position = UDim2.fromOffset(12, listTop)
            dockEmpty.Size = UDim2.new(1, -24, 1, -(listTop + 8))
            updateDockArrows()
        end
        local dockLayoutQueued = false
        queueDockLayout = function()
            if dockLayoutQueued then return end
            dockLayoutQueued = true
            task.defer(function()
                dockLayoutQueued = false
                if frame.Parent and not EZ_Destroyed then updateDockLayout() end
            end)
        end
        updateResponsiveLayout = function()
            updateTitleVersion()
            minbtn.Size = UDim2.fromOffset(EZ_Window._mobile and 40 or 30, EZ_Window._mobile and 40 or 30)
            minbtn.Position = EZ_Window._mobile and UDim2.new(1, -44, 0.5, -20) or UDim2.new(1, -40, 0.5, -15)
            if compactSearchToggle then
                compactSearchToggle.Position = UDim2.new(1, -44, 0.5, 0)
                compactSearchToggle.Size = UDim2.fromOffset(EZ_Window._mobile and 44 or 38, EZ_Window._mobile and 44 or 38)
            end
            updateDockLayout()
            if updateSearchLayout then updateSearchLayout(EZ_Window._compact) end
            local twoColumns = EZ_CanUseTwoColumns(0)
            EZ_Window._twoColumns = twoColumns
            local autoScale = EZ_Window._layoutAutoScale or 1
            if lastResponsiveCompact ~= EZ_Window._compact or lastResponsiveMobile ~= EZ_Window._mobile or lastResponsiveScale ~= autoScale or lastTwoColumns ~= twoColumns then
                lastResponsiveCompact, lastResponsiveMobile, lastResponsiveScale, lastTwoColumns = EZ_Window._compact, EZ_Window._mobile, autoScale, twoColumns
                for _, update in ipairs(EZ_Window._responsiveItems) do update(EZ_Window._compact, twoColumns) end
            end
        end
        function EZ_Window:SetSidebarCollapsed(collapsed, silent)
            if EZ_Destroyed or not frame.Parent then return false, "Window was destroyed" end
            local open = not (collapsed == true)
            if open and self.Minimized then return false, "Window is minimized" end
            if self._sidebarOpen == open then return true end
            self._sidebarOpen = open
            EZ_CloseDropdown()
            if not open and UserInputService:GetFocusedTextBox() == dockSearch then dockSearch:ReleaseFocus() end
            if not open and dockSearch.Text ~= "" then dockSearch.Text = "" end
            dockPanel.Visible = open
            dockList.Visible = open
            sidebarBackdrop.Visible = open
            updateDockListFilter()
            return true
        end
        dockMore.Activated:Connect(function() EZ_Window:SetSidebarCollapsed(EZ_Window._sidebarOpen, true) end)
        EZ_ConnectGlobal(UserInputService.InputBegan, function(input)
            if input.KeyCode == Enum.KeyCode.Escape and EZ_Window._sidebarOpen then EZ_Window:SetSidebarCollapsed(true, true) end
        end)
        updateResponsiveLayout()
        if options.SidebarCollapsed == false then EZ_Window:SetSidebarCollapsed(false, true) end
        local lastFrameSize = frame.Size
        frame:GetPropertyChangedSignal("Size"):Connect(function()
            if not frame.Parent then return end
            if EZ_DropdownCurrent and EZ_DropdownCurrent.windowFrame == frame then EZ_CloseDropdown() end
            local current = frame.Size
            if current == lastFrameSize then return end
            lastFrameSize = current
            if frame:GetAttribute("EZ_ShrinkBusy") then return end
            local usable = EZ_ViewportUsable()
            local mobile = EZ_MobileViewport(usable)
            local scale = tonumber(frame:GetAttribute("EZ_Scale")) or EZ_Window.UIScale
            local compact = usable.X / scale < 700 or frame.Size.X.Offset < 560
            if compact and not EZ_Window._compact and EZ_Window._sidebarOpen then EZ_Window:SetSidebarCollapsed(true, true) end
            EZ_Window._compact, EZ_Window._mobile = compact, mobile
            updateResponsiveLayout()
        end)

        local function animateSelection(data, active)
            if not data then return end
            data.Active = active
            animateDock(data, "button", data.Button, EZ_Ease.Med, {
                BackgroundColor3 = active and EZ_DockActiveColor() or EZ_Theme.CardHover,
                BackgroundTransparency = active and EZ_DockActiveTransparency() or 1,
            })
            animateDock(data, "label", data.Label, EZ_Ease.Fast, {
                TextColor3 = active and EZ_Theme.Text or EZ_DockMuted(),
            })
            data.IconInitial.TextColor3 = active and EZ_Theme.Accent or EZ_DockMuted()
            if data.ActiveIndicator then
                data.ActiveIndicator.BackgroundColor3 = EZ_Theme.Accent
                data.ActiveIndicator.Visible = active == true
            end
            if data.Icon then
                animateDock(data, "icon", data.Icon, EZ_Ease.Fast, {
                    ImageColor3 = active and EZ_Theme.Accent or EZ_DockMuted(),
                })
            end
            updatePanelButtonAppearance(data, true)
        end
        selectTab = function(target)
            if not target then return end
            EZ_CloseDropdown()
            local previous = activeData
            if previous ~= target then restoreSearch(previous) end
            activeData = target
            updatePageHeading(target)
            if EZ_Window._sidebarOpen then EZ_Window:SetSidebarCollapsed(true, true) end
            queueEnsureDock(target)
            if previous ~= target then
                if previous then
                    if previous.PageTween then pcall(function() previous.PageTween:Cancel() end); previous.PageTween = nil end
                    previous.Page.Visible = false
                    animateSelection(previous, false)
                end
                target.Page.Visible = true
                if target.PageTween then pcall(function() target.PageTween:Cancel() end) end
                local offset = EZ_ReducedMotion and 0 or 6
                target.Page.Position = UDim2.fromOffset(0, searchHeight + offset)
                local tween = EZ_Animate(target.Page, EZ_Ease.Med, {
                    Position = UDim2.fromOffset(0, searchHeight),
                })
                target.PageTween = tween
                tween.Completed:Connect(function()
                    if target.PageTween == tween then target.PageTween = nil end
                end)
                tween:Play()
                animateSelection(target, true)
            end
            applySearch(searchValue:match("%S") ~= nil)
        end

        local isMobile = UserInputService.TouchEnabled
        local setMinimized
        if isMobile then
            fab = Instance.new("Frame")
            fab.Name = "EZ_MobileFab"
            fab.Size = UDim2.fromOffset(60, 60)
            local usable = EZ_ViewportUsable()
            local columns = math.max(1, math.floor(math.max(1, usable.X - 20) / 70))
            local index = EZ_PreviousCount
            fab.Position = UDim2.new(0, 20 + (index % columns) * 70, 0.5, -30 + math.floor(index / columns) * 70)
            fab.BackgroundColor3 = EZ_Theme.Accent
            fab.BorderSizePixel = 0
            fab.Active = true
            fab.Visible = false
            fab.ZIndex = 200
            fab.Parent = EZ_Gui
            if EZ_PreviousCount > 0 then task.defer(function() if fab.Parent then EZ_ClampToViewport(fab) end end) end
            EZ_AddStroke(fab, EZ_Theme.Border)
            EZ_AddRadius(fab, 30)
            EZ_Paint(function() fab.BackgroundColor3 = EZ_Theme.Accent end)

            local fabBtn = Instance.new("TextButton")
            fabBtn.Size = UDim2.new(1, 0, 1, 0)
            fabBtn.BackgroundTransparency = 1
            fabBtn.Text = ""
            fabBtn.Font = EZ_Brand.Font
            fabBtn.TextSize = 28
            fabBtn.TextColor3 = EZ_Theme.Background
            fabBtn.AutoButtonColor = false
            fabBtn.Active = true
            fabBtn.Parent = fab
            EZ_Paint(function() fabBtn.TextColor3 = EZ_Theme.Background end)
            local fabLogo = EZ_CreateLogo(fabBtn, 36, function() return EZ_Theme.Background end)
            fabLogo.AnchorPoint = Vector2.new(0.5, 0.5)
            fabLogo.Position = UDim2.fromScale(0.5, 0.5)

            local fabDidDrag = false
            fabBtn.Activated:Connect(function()
                if EZ_Window.Minimized and not fabDidDrag then setMinimized(false) end
            end)

            local fabDragging = false
            local fabStartPos = nil
            local fabStartInput = nil
            local fabPointer = nil

            fabBtn.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    fabDidDrag = false
                    fabDragging = true
                    fabPointer = input
                    fabStartInput = input.Position
                    fabStartPos = fab.Position
                end
            end)

            EZ_ConnectGlobal(UserInputService.InputChanged, function(input)
                if fabDragging and fabStartInput and fabPointer and ((fabPointer.UserInputType == Enum.UserInputType.Touch and input == fabPointer) or (fabPointer.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement)) then
                    local delta = input.Position - fabStartInput
                    if math.abs(delta.X) + math.abs(delta.Y) > 6 then fabDidDrag = true end
                    fab.Position = UDim2.new(fabStartPos.X.Scale, fabStartPos.X.Offset + delta.X, fabStartPos.Y.Scale, fabStartPos.Y.Offset + delta.Y)
                end
            end)

            local function stopFabDrag(input)
                if fabDragging and (input == fabPointer or (fabPointer.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1)) then
                    fabDragging, fabStartInput, fabPointer = false, nil, nil
                    if fab.Parent then EZ_ClampToViewport(fab) end
                end
            end
            fabBtn.InputEnded:Connect(stopFabDrag)
            EZ_ConnectGlobal(UserInputService.InputEnded, stopFabDrag)
        end

        local minimizeVersion = 0
        local function recoverCanvases(version)
            canvasManager:Resume(function()
                return version == minimizeVersion and frame.Parent and not EZ_Window.Minimized
            end)
            if activeData then queueEnsureDock(activeData) end
        end
        local fadeTween, fadeScaleTween, shrinkTween
        local expandedSize, savedVisibility, originalAnchor, shrinkPhase
        local windowScale = frame:FindFirstChild("EZ_WindowScale")

        local function cancelTween(tween)
            if tween then pcall(function() tween:Cancel() end) end
        end

        EZ_Window._cancelScaleTween = function()
            cancelTween(fadeScaleTween)
            fadeScaleTween = nil
            frame:SetAttribute("EZ_ScaleTweening", false)
        end

        local function cancelFade()
            cancelTween(fadeTween)
            EZ_Window._cancelScaleTween()
            fadeTween = nil
        end

        local function setAnchorPreservingTop(anchor)
            local oldAnchor, size, position = frame.AnchorPoint, frame.Size, frame.Position
            local dx, dy = anchor.X - oldAnchor.X, anchor.Y - oldAnchor.Y
            local scale = frame:GetAttribute("EZ_Scale") or 1
            frame.Position = UDim2.new(
                position.X.Scale + size.X.Scale * dx * scale, position.X.Offset + size.X.Offset * dx * scale,
                position.Y.Scale + size.Y.Scale * dy * scale, position.Y.Offset + size.Y.Offset * dy * scale
            )
            frame.AnchorPoint = anchor
        end

        local function restoreShrinkContents()
            if not savedVisibility then return end
            for child, visible in pairs(savedVisibility) do
                if child == frame then
                    frame.BackgroundTransparency = visible
                elseif child == tline and child.Parent == titlebar then
                    child.Visible = visible
                elseif child.Parent == frame then
                    if child:IsA("UIStroke") then child.Enabled = visible else child.Visible = visible end
                end
            end
        end

        local function hideShrinkChild(child)
            if not savedVisibility or child == titlebar then return end
            if child:IsA("UIStroke") then
                if savedVisibility[child] == nil then savedVisibility[child] = child.Enabled end
                child.Enabled = false
            elseif child:IsA("GuiObject") then
                if savedVisibility[child] == nil then savedVisibility[child] = child.Visible end
                child.Visible = false
            end
        end
        local function hideShrinkContents()
            if savedVisibility[frame] == nil then savedVisibility[frame] = frame.BackgroundTransparency end
            frame.BackgroundTransparency = contentSurface.BackgroundTransparency
            for _, child in ipairs(frame:GetChildren()) do hideShrinkChild(child) end
            if savedVisibility[tline] == nil then savedVisibility[tline] = tline.Visible end
            tline.Visible = false
        end
        frame.ChildAdded:Connect(function(child)
            if shrinkPhase then hideShrinkChild(child) end
        end)

        EZ_Window._finishShrink = function()
            if not shrinkPhase then return end
            if windowInteraction.cancel then windowInteraction.cancel() end
            minimizeVersion = minimizeVersion + 1
            cancelTween(shrinkTween)
            shrinkTween = nil
            frame.Size = expandedSize or UDim2.fromOffset(EZ_BaseSize.X, EZ_BaseSize.Y)
            restoreShrinkContents()
            if originalAnchor then setAnchorPreservingTop(originalAnchor) end
            frame:SetAttribute("EZ_ShrinkBusy", false)
            shrinkPhase, savedVisibility, originalAnchor = nil, nil, nil
            updateResponsiveLayout()
            if not EZ_Window.Minimized then recoverCanvases(minimizeVersion) end
        end

        EZ_Window._applyWindowSize = function(width, height)
            if windowInteraction.cancel then windowInteraction.cancel() end
            local target = UDim2.fromOffset(width, height)
            if not shrinkPhase then
                frame.Size = target
                return
            end
            expandedSize = target
            if EZ_Window.Minimized and EZ_Window.MinimizeMode == "shrink" then
                cancelTween(shrinkTween)
                shrinkTween = nil
                local usable = EZ_ViewportUsable()
                local scale = frame:GetAttribute("EZ_Scale") or 1
                frame.Size = UDim2.fromOffset(width, math.min(EZ_TITLEBAR_HEIGHT, math.max(1, (usable.Y - EZ_ViewportMargin(usable, frame)) / scale)))
                hideShrinkContents()
                shrinkPhase = "collapsed"
            else
                EZ_Window._finishShrink()
            end
        end

        EZ_Window._resizeShrinkForViewport = function()
            if not shrinkPhase then return end
            cancelTween(shrinkTween)
            shrinkTween = nil
            local usable = EZ_ViewportUsable()
            local scale = frame:GetAttribute("EZ_Scale") or 1
            local margin = EZ_ViewportMargin(usable, frame)
            local maxW, maxH = math.max(1, (usable.X - margin) / scale), math.max(1, (usable.Y - margin) / scale)
            local previous = expandedSize or frame.Size
            local autoScale = EZ_AutoViewportScale(usable)
            EZ_RebaseDesiredSize(frame, autoScale, previous)
            local base = EZ_BaseLogicalSize(EZ_BaseSize, autoScale)
            local wantedW = frame:GetAttribute("EZ_UserResized") and (frame:GetAttribute("EZ_DesiredWidth") or previous.X.Offset) or base.X
            local wantedH = frame:GetAttribute("EZ_UserResized") and (frame:GetAttribute("EZ_DesiredHeight") or previous.Y.Offset) or base.Y
            expandedSize = UDim2.fromOffset(math.min(math.max(1, wantedW), maxW), math.min(math.max(1, wantedH), maxH))
            local current, position, anchor = frame.Size, frame.Position, frame.AnchorPoint
            local target = UDim2.fromOffset(expandedSize.X.Offset, math.min(EZ_TITLEBAR_HEIGHT, maxH))
            frame.Position = UDim2.new(
                position.X.Scale + (target.X.Scale - current.X.Scale) * anchor.X * scale,
                position.X.Offset + (target.X.Offset - current.X.Offset) * anchor.X * scale,
                position.Y.Scale + (target.Y.Scale - current.Y.Scale) * anchor.Y * scale,
                position.Y.Offset + (target.Y.Offset - current.Y.Offset) * anchor.Y * scale
            )
            frame.Size = target
            hideShrinkContents()
            shrinkPhase = "collapsed"
        end

        local function applyMinimizeFade(state, version)
            cancelFade()
            local fadeDuration = EZ_ReducedMotion and 0.05 or 0.3
            local fadeInfo = TweenInfo.new(fadeDuration, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut)
            local function fullScale() return tonumber(frame:GetAttribute("EZ_Scale")) or EZ_Window.UIScale end

            local function finishFade(exiting)
                task.delay(fadeDuration + 0.02, function()
                    if version ~= minimizeVersion or not frame.Parent then return end
                    fadeTween, fadeScaleTween = nil, nil
                    frame:SetAttribute("EZ_ScaleTweening", false)
                    if EZ_Window.MinimizeMode ~= "fade" then return end
                    if exiting and EZ_Window.Minimized then
                        frame.Visible = false
                    elseif not exiting and not EZ_Window.Minimized and frame:GetAttribute("EZ_Moved") then
                        EZ_ClampToViewport(frame)
                    end
                end)
            end

            if state then

                frame.Visible = true
                frame:SetAttribute("EZ_FadeFactor", 0.92)
                frame:SetAttribute("EZ_ScaleTweening", true)
                fadeTween = EZ_Animate(frame, fadeInfo, { GroupTransparency = 1 })
                fadeScaleTween = EZ_Animate(windowScale, fadeInfo, { Scale = fullScale() * 0.92 })
                fadeTween:Play()
                fadeScaleTween:Play()
                finishFade(true)
                return
            end

            local function restoreAtFullScale(normalize)
                if version ~= minimizeVersion or not frame.Parent or EZ_Window.Minimized then return end
                if normalize then

                    frame.Visible = false
                    frame.GroupTransparency = 1
                    windowScale.Scale = fullScale()
                end
                frame:SetAttribute("EZ_FadeFactor", 1)
                frame:SetAttribute("EZ_ScaleTweening", false)
                frame.Visible = true
                recoverCanvases(version)
                fadeTween = EZ_Animate(frame, fadeInfo, { GroupTransparency = 0 })
                fadeTween:Play()
                finishFade(false)
            end

            local scaleDiff = math.abs(windowScale.Scale - fullScale())
            if frame.Visible and frame.GroupTransparency < 0.9999 and scaleDiff > 0.000001 then


                local prepareDuration = EZ_ReducedMotion and 0.02 or 0.06
                frame:SetAttribute("EZ_FadeFactor", windowScale.Scale / fullScale())
                frame:SetAttribute("EZ_ScaleTweening", true)
                fadeTween = EZ_Animate(frame, TweenInfo.new(prepareDuration, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut), { GroupTransparency = 1 })
                fadeTween:Play()
                task.delay(prepareDuration, function() restoreAtFullScale(true) end)
            elseif frame.Visible and scaleDiff <= 0.000001 then

                restoreAtFullScale(false)
            else
                restoreAtFullScale(true)
            end
        end

        local function applyMinimizeShrink(state, version)
            cancelTween(shrinkTween)
            shrinkTween = nil
            if state then
                if not shrinkPhase then
                    expandedSize = frame.Size
                    originalAnchor = frame.AnchorPoint
                    savedVisibility = {}
                    frame:SetAttribute("EZ_ShrinkBusy", true)
                    setAnchorPreservingTop(Vector2.new(originalAnchor.X, 0))
                end
                shrinkPhase = "shrinking"
                hideShrinkContents()
                local current = frame.Size
                local target = UDim2.new(current.X.Scale, current.X.Offset, 0, EZ_TITLEBAR_HEIGHT)
                shrinkTween = EZ_Animate(frame, EZ_Ease.Slow, { Size = target })
                shrinkTween:Play()
                task.delay(EZ_ReducedMotion and 0.07 or 0.34, function()
                    if version == minimizeVersion and frame.Parent and EZ_Window.Minimized and EZ_Window.MinimizeMode == "shrink" then
                        shrinkTween = nil
                        shrinkPhase = "collapsed"
                    end
                end)
            else
                hideShrinkContents()
                shrinkPhase = "restoring"
                shrinkTween = EZ_Animate(frame, EZ_Ease.Slow, { Size = expandedSize or UDim2.fromOffset(EZ_BaseSize.X, EZ_BaseSize.Y) })
                shrinkTween:Play()
                task.delay(EZ_ReducedMotion and 0.07 or 0.34, function()
                    if version ~= minimizeVersion or not frame.Parent or EZ_Window.Minimized or EZ_Window.MinimizeMode ~= "shrink" then return end
                    shrinkTween = nil
                    restoreShrinkContents()
                    if windowInteraction.cancel then windowInteraction.cancel() end
                    if originalAnchor then setAnchorPreservingTop(originalAnchor) end
                    frame:SetAttribute("EZ_ShrinkBusy", false)
                    shrinkPhase, savedVisibility, originalAnchor = nil, nil, nil
                    updateResponsiveLayout()
                    recoverCanvases(version)
                    if frame:GetAttribute("EZ_Moved") then
                        task.defer(function() if frame.Parent and not EZ_Window.Minimized then EZ_ClampToViewport(frame) end end)
                    end
                end)
            end
        end

        setMinimized = function(state)
            if not frame.Parent or EZ_Window.Minimized == state then return end
            if windowInteraction.cancel then windowInteraction.cancel() end
            minimizeVersion = minimizeVersion + 1
            local version = minimizeVersion
            EZ_CloseDropdown(true)
            if state and EZ_Window._sidebarOpen then EZ_Window:SetSidebarCollapsed(true, true) end
            if state then
                cancelEnsureDock()
                canvasManager:Suspend()
                local focused = UserInputService:GetFocusedTextBox()
                if focused then focused:ReleaseFocus() end
            end
            EZ_Window.Minimized = state
            if not state then canvasManager:WatchRestoration() end
            if isMobile and fab then fab.Visible = state end
            if EZ_Window.MinimizeMode == "shrink" then
                updateTitleVersion()
                if updateSearchLayout then updateSearchLayout(EZ_Window._compact) end
                cancelFade()
                frame.Visible = true
                frame.GroupTransparency = 0
                frame:SetAttribute("EZ_FadeFactor", 1)
                windowScale.Scale = tonumber(frame:GetAttribute("EZ_Scale")) or EZ_Window.UIScale
                applyMinimizeShrink(state, version)
            else
                applyMinimizeFade(state, version)
            end
        end

        local function setMinHovered(hovered)
            minHovered = hovered
            EZ_Animate(minbtn, EZ_Ease.Fast, { BackgroundTransparency = hovered and 0 or 0.55 }):Play()
            cancelTween(minIconTween)
            minIconTween = EZ_Animate(minicon, EZ_Ease.Fast, { ImageColor3 = hovered and EZ_Theme.Text or EZ_Theme.TextDim })
            minIconTween:Play()
        end
        minbtn.MouseEnter:Connect(function() setMinHovered(true) end)
        minbtn.MouseLeave:Connect(function() setMinHovered(false) end)
        minbtn.Activated:Connect(function() setMinimized(not EZ_Window.Minimized) end)

        EZ_ConnectGlobal(UserInputService.InputBegan, function(input, processed)
            if processed or EZ_CapturingKeybind or EZ_LastCaptureInput == input or UserInputService:GetFocusedTextBox() then return end
            if input.KeyCode == EZ_MinKey and EZ_CurrentModifiers(input.KeyCode) == EZ_MinMods then setMinimized(not EZ_Window.Minimized) end
        end)

        local titleControls = { minbtn }
        if compactSearchToggle then table.insert(titleControls, compactSearchToggle) end
        EZ_MakeDraggable(frame, titlebar, windowInteraction, titleControls)
        EZ_MakeResizable(frame, titlebar, windowInteraction, titleControls, EZ_BaseSize)
        pcall(function()
            EZ_ConnectGlobal(UserInputService.WindowFocusReleased, function()
                if windowInteraction.cancel then windowInteraction.cancel() end
                if EZ_CapturingKeybind and EZ_CapturingKeybind._cancelCapture then EZ_CapturingKeybind._cancelCapture() end
            end)
        end)

        local EZ_InlineTextWidths = setmetatable({}, { __mode = "k" })
        local function EZ_MeasureInlineText(text, size, font)
            text = tostring(text or "")
            local ok, bounds = pcall(function()
                return TextService:GetTextSize(text, size, font, Vector2.new(100000, 1000))
            end)
            local measured = ok and bounds and tonumber(bounds.X)
            return measured and (measured > 0 or text == "") and measured or #text * size * 0.6
        end
        local function EZ_InlineLabelWidth(label)
            if not label then return 0 end
            local text = tostring(label.Text or "")
            local cached = EZ_InlineTextWidths[label]
            if not cached or cached.text ~= text or cached.size ~= label.TextSize or cached.font ~= label.Font then
                cached = { text = text, size = label.TextSize, font = label.Font,
                    width = EZ_MeasureInlineText(text, label.TextSize, label.Font) }
                EZ_InlineTextWidths[label] = cached
            end
            return cached.width
        end
        local function EZ_InlineRowFits(row, title, description, titleShare)
            local width = row.AbsoluteSize.X / EZ_Canvas.FrameVisualScale(frame)
            if width < 400 then return false end
            local available = width * (titleShare or 0.6) - 22
            return EZ_InlineLabelWidth(title) <= available and EZ_InlineLabelWidth(description) <= available
        end

        local function EZ_ResponsiveSlider(data, row, title, value, track, cap, editButton, samples, getEditor)
            local reservedValueWidth = 0
            for _, text in ipairs(samples) do
                reservedValueWidth = math.max(reservedValueWidth, EZ_MeasureInlineText(text, value.TextSize, value.Font))
            end
            local updating = false
            local lastWidth, lastMobile, lastValueWidth, lastTitleWidth
            local function update()
                if updating or canvasManager.suspended or not row.Parent then return end
                updating = true
                local width = row.AbsoluteSize.X / EZ_Canvas.FrameVisualScale(frame)
                local mobile = EZ_Window._mobile == true
                local valueWidth = math.max(44, math.ceil(math.max(reservedValueWidth, EZ_InlineLabelWidth(value))) + 2)
                local measuredTitle = EZ_InlineLabelWidth(title)
                if width == lastWidth and mobile == lastMobile and valueWidth == lastValueWidth and measuredTitle == lastTitleWidth then
                    updating = false
                    return
                end
                lastWidth, lastMobile, lastValueWidth, lastTitleWidth = width, mobile, valueWidth, measuredTitle
                local trackWidth = math.min(180, math.max(mobile and 112 or 96, math.floor(math.max(0, width - 28) * 0.34)))
                local trackX = width - EZ_Visual.RowInset - valueWidth - 12 - trackWidth
                local titleWidth = trackX - EZ_Visual.RowInset - 12
                local inline = width >= 320 and titleWidth >= math.max(64, measuredTitle)
                local height = inline and (mobile and 52 or EZ_Visual.RowHeight) or (mobile and 72 or 64)
                if row.Size.Y.Offset ~= height then row.Size = UDim2.new(1, 0, 0, height) end
                if inline then
                    title.Position = UDim2.fromOffset(EZ_Visual.RowInset, 0)
                    title.Size = UDim2.new(0, titleWidth, 1, 0)
                    value.AnchorPoint = Vector2.new(1, 0.5)
                    value.Position = UDim2.new(1, -EZ_Visual.RowInset, 0.5, 0)
                    value.Size = UDim2.fromOffset(valueWidth, 22)
                    track.Position = UDim2.new(0, trackX, 0.5, -4)
                    track.Size = UDim2.fromOffset(trackWidth, 8)
                    cap.AnchorPoint = Vector2.new(0, 0.5)
                    cap.Position = UDim2.new(0, trackX, 0.5, 0)
                    cap.Size = UDim2.fromOffset(trackWidth, mobile and 44 or 34)
                    if editButton then
                        editButton.AnchorPoint = Vector2.new(1, 0.5)
                        editButton.Position = UDim2.new(1, -EZ_Visual.RowInset, 0.5, 0)
                        editButton.Size = UDim2.fromOffset(valueWidth, mobile and 44 or 36)
                    end
                else
                    local titleShare = editButton and 0.6 or 0.55
                    title.Position = UDim2.fromOffset(EZ_Visual.RowInset, 11)
                    title.Size = UDim2.new(titleShare, -22, 0, 16)
                    value.AnchorPoint = Vector2.new(1, 0)
                    value.Position = UDim2.new(1, -EZ_Visual.RowInset, 0, 9)
                    value.Size = UDim2.new(1 - titleShare, -14, 0, 22)
                    track.Position = UDim2.fromOffset(EZ_Visual.RowInset, mobile and 42 or 40)
                    track.Size = UDim2.new(1, -2 * EZ_Visual.RowInset, 0, 8)
                    cap.AnchorPoint = Vector2.new(0, 0)
                    cap.Position = UDim2.fromOffset(EZ_Visual.RowInset, mobile and 24 or 27)
                    cap.Size = UDim2.new(1, -2 * EZ_Visual.RowInset, 0, mobile and 44 or 34)
                    if editButton then
                        editButton.AnchorPoint = Vector2.new(1, 0)
                        editButton.Position = UDim2.new(1, -EZ_Visual.RowInset, 0, 0)
                        editButton.Size = UDim2.new(1 - titleShare, -14, 0, 36)
                    end
                end
                local editor = getEditor and getEditor()
                if editor and editor.Parent then
                    editor.AnchorPoint, editor.Position, editor.Size = value.AnchorPoint, value.Position, value.Size
                end
                updating = false
            end
            registerResponsive(data, update)
            row:GetPropertyChangedSignal("AbsoluteSize"):Connect(update)
            title:GetPropertyChangedSignal("Text"):Connect(update)
            value:GetPropertyChangedSignal("Text"):Connect(update)
            update()
        end

        local function EZ_ResponsiveRow(data, row, title, description, control)
            local lastMode, lastMobile
            local function update(compact)
                if canvasManager.suspended or not row.Parent then return end
                local hasDescription = description ~= nil
                local mobile = EZ_Window._mobile
                local width = row.AbsoluteSize.X / EZ_Canvas.FrameVisualScale(frame)
                local narrow = width > 0 and width < 320
                local inline = (compact or mobile) and (EZ_Window._layoutAutoScale or 1) < 1 and EZ_InlineRowFits(row, title, description)
                local mode = inline and 1 or ((compact or mobile or narrow) and 2 or 3)
                if mode == lastMode and mobile == lastMobile then return end
                lastMode, lastMobile = mode, mobile
                if inline then
                    row.Size = UDim2.new(1, 0, 0, mobile and 52 or EZ_Visual.RowHeight)
                    title.Position = UDim2.fromOffset(14, hasDescription and 9 or 0)
                    title.Size = UDim2.new(0.6, -22, hasDescription and 0 or 1, hasDescription and 16 or 0)
                    if description then description.Size = UDim2.new(0.6, -22, 0, 14) end
                    control.AnchorPoint = Vector2.new(1, 0.5)
                    control.Position = UDim2.new(1, -14, 0.5, 0)
                    control.Size = UDim2.new(0.4, -14, 0, mobile and 44 or 28)
                elseif compact or mobile or narrow then
                    row.Size = UDim2.new(1, 0, 0, (hasDescription and 92 or 76) + (mobile and 8 or 0))
                    title.Position = UDim2.fromOffset(14, hasDescription and 9 or 5)
                    title.Size = UDim2.new(1, -28, 0, hasDescription and 16 or 22)
                    if description then description.Size = UDim2.new(1, -28, 0, 14) end
                    control.AnchorPoint = Vector2.new(0, 0)
                    control.Position = UDim2.fromOffset(14, hasDescription and 50 or 34)
                    control.Size = UDim2.new(1, -28, 0, mobile and 44 or 36)
                else
                    row.Size = UDim2.new(1, 0, 0, mobile and 52 or EZ_Visual.RowHeight)
                    title.Position = UDim2.fromOffset(14, hasDescription and 9 or 0)
                    title.Size = UDim2.new(0.6, -22, hasDescription and 0 or 1, hasDescription and 16 or 0)
                    if description then description.Size = UDim2.new(0.6, -22, 0, 14) end
                    control.AnchorPoint = Vector2.new(1, 0.5)
                    control.Position = UDim2.new(1, -14, 0.5, 0)
                    control.Size = UDim2.new(0.4, -14, 0, 28)
                end
            end
            registerResponsive(data, update)
            row:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
                update(EZ_Window._compact)
            end)
            title:GetPropertyChangedSignal("Text"):Connect(function()
                if EZ_Window._mobile or EZ_Window._compact then update(EZ_Window._compact) end
            end)
            if description then description:GetPropertyChangedSignal("Text"):Connect(function()
                if EZ_Window._mobile or EZ_Window._compact then update(EZ_Window._compact) end
            end) end
            update(EZ_Window._compact)
        end

        local function EZ_ValidateFlag(flag)
            if flag == nil or flag == false then return end
            if type(flag) ~= "string" or flag == "" then error("[Eazy UI] Flag must be a non-empty string", 3) end
            if flag == "_meta" then error("[Eazy UI] Flag _meta is reserved for configuration metadata", 3) end
            if EZ_Window._elementFlags[flag] then error("[Eazy UI] Duplicate Flag: " .. flag, 3) end
        end

        function EZ_Window:AddTab(opt)
            opt = opt or {}
            local tabTitle = opt.Title or "Tab"
            local tabIcon = opt.Icon
            local data = { SearchItems = {}, SearchSections = {}, SectionRows = {}, ResponsiveItems = {} }
            local tab = {}

            local btn = Instance.new("TextButton")
            btn.Name = "EZ_DockTab"
            btn.Size = UDim2.fromOffset(78, 40)
            btn.ZIndex = 23
            btn.BackgroundColor3 = EZ_Theme.CardHover
            btn.BackgroundTransparency = 1
            btn.ClipsDescendants = true
            btn.Text = ""
            btn.AutoButtonColor = false
            btn.Parent = tabsContainer
            EZ_AddRadius(btn, 8)

            local iconInitial = Instance.new("TextLabel")
            iconInitial.Name = "EZ_TabIconInitial"
            iconInitial.ZIndex = 24
            iconInitial.Size = UDim2.fromOffset(28, 28)
            iconInitial.BackgroundTransparency = 1
            iconInitial.Font = sidebarFont
            iconInitial.TextSize = math.max(12, sidebarTextSize - 1)
            iconInitial.TextXAlignment = Enum.TextXAlignment.Center
            iconInitial.TextYAlignment = Enum.TextYAlignment.Center
            iconInitial.TextColor3 = EZ_DockMuted()
            iconInitial.Text = ""
            iconInitial.Visible = false
            iconInitial.Parent = btn

            local iconLbl = nil
            local iconOffset = 18
            if tabIcon then
                iconLbl = EZ_CreateIcon(btn, tabIcon, 18)
                if iconLbl then
                    iconLbl.Position = UDim2.new(0, 20, 0.5, -9)
                    iconLbl.ZIndex = 24
                    iconLbl.ImageColor3 = EZ_DockMuted()
                    iconOffset = 44
                end
            end

            local lbl = Instance.new("TextLabel")
            lbl.ZIndex = 24
            lbl.Position = UDim2.fromOffset(iconOffset, 0)
            lbl.Size = UDim2.new(1, -(iconOffset + 6), 1, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = EZ_TranslateText(tabTitle)
            lbl.Font = sidebarFont
            lbl.TextSize = sidebarTextSize
            lbl.TextColor3 = EZ_DockMuted()
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.TextTruncate = Enum.TextTruncate.AtEnd
            lbl.Parent = btn

            local activeIndicator = Instance.new("Frame")
            activeIndicator.Name = "EZ_TabActiveIndicator"
            activeIndicator.AnchorPoint = Vector2.new(0.5, 1)
            activeIndicator.Position = UDim2.new(0.5, 0, 1, -3)
            activeIndicator.Size = UDim2.fromOffset(18, 3)
            activeIndicator.BackgroundColor3 = EZ_Theme.Accent
            activeIndicator.BorderSizePixel = 0
            activeIndicator.ZIndex = 24
            activeIndicator.Visible = false
            activeIndicator.Parent = btn
            EZ_AddRadius(activeIndicator, 2)

            data.Button = btn; data.Label = lbl; data.Page = nil; data.Icon = iconLbl
            data.IconInitial = iconInitial; data.ActiveIndicator = activeIndicator; data.Active = false; data.Title = EZ_TranslateText(tabTitle)
            data.DockSearchText = EZ_SearchText(data.Title .. " " .. EZ_SearchOriginal(tabTitle))
            local panelButton = Instance.new("TextButton")
            panelButton.Name = "EZ_DockItem"
            panelButton.Size = UDim2.new(1, 0, 0, 42)
            panelButton.BackgroundColor3 = EZ_Theme.CardHover
            panelButton.BackgroundTransparency = dockItemIdleTransparency
            panelButton.BorderSizePixel = 0
            panelButton.Text = data.Title
            panelButton.Font = sidebarFont
            panelButton.TextSize = sidebarTextSize
            panelButton.TextColor3 = EZ_DockMuted()
            panelButton.TextXAlignment = Enum.TextXAlignment.Left
            panelButton.TextTruncate = Enum.TextTruncate.AtEnd
            panelButton.AutoButtonColor = false
            panelButton.ZIndex = 17
            panelButton.Parent = dockList
            local panelButtonPadding = Instance.new("UIPadding")
            panelButtonPadding.PaddingLeft = UDim.new(0, 12)
            panelButtonPadding.PaddingRight = UDim.new(0, 12)
            panelButtonPadding.Parent = panelButton
            EZ_AddRadius(panelButton, 8)
            local panelButtonStroke = Instance.new("UIStroke")
            panelButtonStroke.Name = "EZ_DockItemStroke"
            panelButtonStroke.Color = EZ_Theme.Border
            panelButtonStroke.Thickness = 1
            panelButtonStroke.Transparency = dockItemIdleStrokeTransparency
            panelButtonStroke.Parent = panelButton
            data.PanelButton = panelButton
            data.PanelButtonStroke = panelButtonStroke
            data.PanelButtonHovering = false
            updatePanelButtonAppearance(data, false)
            panelButton.Activated:Connect(function() selectTab(data) end)
            panelButton.MouseEnter:Connect(function()
                data.PanelButtonHovering = true
                updatePanelButtonAppearance(data, true)
            end)
            panelButton.MouseLeave:Connect(function()
                data.PanelButtonHovering = false
                updatePanelButtonAppearance(data, true)
            end)

            EZ_Paint(function()
                cancelDockAnimations(data)
                btn.BackgroundColor3 = data.Active and EZ_DockActiveColor() or EZ_Theme.CardHover
                btn.BackgroundTransparency = data.Active and EZ_DockActiveTransparency() or 1
                iconInitial.TextColor3 = data.Active and EZ_Theme.Accent or EZ_DockMuted()
                lbl.TextColor3 = data.Active and EZ_Theme.Text or EZ_DockMuted()
                if iconLbl and iconLbl:IsA("ImageLabel") then
                    iconLbl.ImageColor3 = data.Active and EZ_Theme.Accent or EZ_DockMuted()
                end
                updatePanelButtonAppearance(data, false)
            end, btn)

            local page = Instance.new("ScrollingFrame")
            page.Position = UDim2.fromOffset(0, searchHeight)
            page.Size = UDim2.new(1, 0, 1, -searchHeight)
            page.BackgroundTransparency = 1
            page.BorderSizePixel = 0
            page.ScrollBarThickness = 3
            page.ScrollBarImageColor3 = EZ_Theme.BorderHover
            EZ_Paint(function() page.ScrollBarImageColor3 = EZ_Theme.BorderHover end)
            page.CanvasSize = UDim2.new(0, 0, 0, 0)
            page.AutomaticCanvasSize = Enum.AutomaticSize.None
            page.ScrollingDirection = Enum.ScrollingDirection.Y
            page.Visible = false
            page.Parent = content
            data.Page = page
            local elementParent = page
            local play = Instance.new("UIListLayout")
            play.Padding = UDim.new(0, 8); play.SortOrder = Enum.SortOrder.LayoutOrder; play.Parent = page
            local ppad = Instance.new("UIPadding")
            ppad.PaddingTop = UDim.new(0, EZ_HeaderGap); ppad.PaddingBottom = UDim.new(0, 16)
            ppad.PaddingLeft = UDim.new(0, EZ_PagePadding); ppad.PaddingRight = UDim.new(0, EZ_PagePadding); ppad.Parent = page
            canvasManager:Register(page, play, ppad)
            page:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
                if EZ_DropdownCurrent and EZ_DropdownCurrent.trigger and EZ_DropdownCurrent.trigger:IsDescendantOf(page) then EZ_CloseDropdown() end
            end)
            local function addSearchItem(row, section)
                local item = { row = row, section = section }
                if data.Searching then item.originalVisible = row.Visible end
                table.insert(data.SearchItems, item)
                EZ_SearchRefresh[row] = queueSearch
                queueSearch()
                return item
            end
            EZ_SearchParents[page] = function(child)
                if child:GetAttribute("EZ_Section") then
                    local group = { header = child }
                    if data.Searching then group.originalHeader = child.Visible end
                    data._lastSearchSection = group
                    table.insert(data.SearchSections, group)
                    EZ_SearchRefresh[child] = queueSearch
                    queueSearch()
                elseif child.Name == "EZ_SectionBody" and data._lastSearchSection then
                    local group = data._lastSearchSection
                    group.body = child
                    if data.Searching then group.originalBody = child.Visible end
                    EZ_SearchParents[child] = function(row) addSearchItem(row, group) end
                    queueSearch()
                else
                    addSearchItem(child, nil)
                end
            end

            table.insert(registry, data)
            btn.LayoutOrder = #registry
            panelButton.LayoutOrder = #registry
            updateSidebarTab(data)
            queueDockLayout()
            updateDockListFilter()
            if iconLbl then
                iconLbl:GetPropertyChangedSignal("Image"):Connect(function()
                    if not EZ_Destroyed and iconLbl.Parent then updateSidebarTab(data); queueDockLayout() end
                end)
            end
            EZ_BindLocaleRefresh(btn, function()
                data.Title = EZ_TranslateText(tabTitle)
                data.DockSearchText = EZ_SearchText(data.Title .. " " .. EZ_SearchOriginal(tabTitle))
                panelButton.Text = data.Title
                updateSidebarTab(data)
                queueDockLayout()
                updateDockListFilter()
                if data.Active then updatePageHeading(data) end
                queueSearch()
            end)

            btn.MouseEnter:Connect(function()
                if not data.Active then
                    animateDock(data, "button", btn, EZ_Ease.Fast, { BackgroundColor3 = EZ_Theme.CardHover, BackgroundTransparency = 0.7 + EZ_GlobalTransparency * 0.15 })
                    animateDock(data, "label", lbl, EZ_Ease.Fast, { TextColor3 = EZ_Theme.Text })
                    iconInitial.TextColor3 = EZ_Theme.Text
                    if iconLbl and iconLbl:IsA("ImageLabel") then
                        animateDock(data, "icon", iconLbl, EZ_Ease.Fast, { ImageColor3 = EZ_Theme.Text })
                    end
                end
            end)
            btn.MouseLeave:Connect(function()
                if not data.Active then
                    animateDock(data, "button", btn, EZ_Ease.Fast, { BackgroundTransparency = 1 })
                    animateDock(data, "label", lbl, EZ_Ease.Fast, { TextColor3 = EZ_DockMuted() })
                    iconInitial.TextColor3 = EZ_DockMuted()
                    if iconLbl and iconLbl:IsA("ImageLabel") then
                        animateDock(data, "icon", iconLbl, EZ_Ease.Fast, { ImageColor3 = EZ_DockMuted() })
                    end
                end
            end)
            btn.Activated:Connect(function() selectTab(data) end)
            if #registry == 1 then selectTab(data) end

            local sectionRow
            local function addSectionBlock()
                if not sectionRow then
                    local container = Instance.new("Frame")
                    container.Name = "EZ_SectionGrid"
                    container.Size = UDim2.new(1, 0, 0, 0)
                    container.AutomaticSize = Enum.AutomaticSize.Y
                    container.BackgroundTransparency = 1
                    EZ_LayoutChild(page, container, true)
                    local layout = Instance.new("UIListLayout")
                    layout.FillDirection = Enum.FillDirection.Horizontal
                    layout.Padding = UDim.new(0, EZ_ColumnGap)
                    layout.SortOrder = Enum.SortOrder.LayoutOrder
                    layout.Parent = container
                    local function makeColumn(name, order)
                        local column = Instance.new("Frame")
                        column.Name = name
                        column.LayoutOrder = order
                        column.Size = UDim2.new(1, 0, 0, 0)
                        column.AutomaticSize = Enum.AutomaticSize.Y
                        column.BackgroundTransparency = 1
                        column.Parent = container
                        local stack = Instance.new("UIListLayout")
                        stack.FillDirection = Enum.FillDirection.Vertical
                        stack.Padding = UDim.new(0, EZ_ColumnGap)
                        stack.SortOrder = Enum.SortOrder.LayoutOrder
                        stack.Parent = column
                        return column
                    end
                    local left = makeColumn("EZ_SectionColumnLeft", 1)
                    local right = makeColumn("EZ_SectionColumnRight", 2)
                    right.Visible = false
                    local group = { container = container, layout = layout, left = left, right = right, slots = {}, split = false, visibleCount = 0 }
                    table.insert(data.SectionRows, group)
                    local function updateColumns(compact, twoColumns)
                        local visibleCount = 0
                        for _, slot in ipairs(group.slots) do
                            if slot.Visible then visibleCount = visibleCount + 1 end
                        end
                        local split = twoColumns and visibleCount > 1
                        group.visibleCount = visibleCount
                        group.split = split
                        local leftSize = split and UDim2.new(0.5, -EZ_ColumnGap / 2, 0, 0) or UDim2.new(1, 0, 0, 0)
                        local rightSize = UDim2.new(0.5, -EZ_ColumnGap / 2, 0, 0)
                        if left.Size ~= leftSize then left.Size = leftSize end
                        if right.Size ~= rightSize then right.Size = rightSize end
                        if right.Visible ~= split then right.Visible = split end
                        local visibleIndex = 0
                        for index, slot in ipairs(group.slots) do
                            if slot.Visible then visibleIndex = visibleIndex + 1 end
                            local target = split and slot.Visible and visibleIndex % 2 == 0 and right or left
                            if slot.Parent ~= target then slot.Parent = target end
                            if slot.LayoutOrder ~= index then slot.LayoutOrder = index end
                            local narrow = split and slot.Visible
                            if slot:GetAttribute("EZ_ColumnNarrow") ~= narrow then slot:SetAttribute("EZ_ColumnNarrow", narrow) end
                        end
                    end
                    group.firstResponsive = #data.ResponsiveItems + 1
                    group.update = updateColumns
                    registerResponsive(data, updateColumns)
                    sectionRow = group
                end
                local slot = Instance.new("Frame")
                slot.Name = "EZ_SectionBlock"
                slot.Size = UDim2.new(1, 0, 0, 0)
                slot.AutomaticSize = Enum.AutomaticSize.Y
                slot.BackgroundColor3 = EZ_Theme.Card
                slot.BorderSizePixel = 0
                EZ_LayoutChild(sectionRow.left, slot, true)
                EZ_AddRadius(slot, 12)
                EZ_AddStroke(slot, EZ_Theme.Border)
                EZ_RegTrans(slot, EZ_TransparencyStrength)
                local slotSheen = Instance.new("UIGradient")
                slotSheen.Name = "EZ_SectionSheen"
                slotSheen.Rotation = 90
                slotSheen.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(238, 241, 247))
                slotSheen.Parent = slot
                EZ_Paint(function() slot.BackgroundColor3 = EZ_Theme.Card end, slot)
                local layout = Instance.new("UIListLayout")
                layout.Padding = UDim.new(0, 0)
                layout.SortOrder = Enum.SortOrder.LayoutOrder
                layout.Parent = slot
                EZ_SearchParents[slot] = EZ_SearchParents[page]
                table.insert(sectionRow.slots, slot)
                if not data.Searching and #sectionRow.slots > 2 and sectionRow.visibleCount == #sectionRow.slots - 1 then
                    local index = #sectionRow.slots
                    local target = sectionRow.split and index % 2 == 0 and sectionRow.right or sectionRow.left
                    if slot.Parent ~= target then slot.Parent = target end
                    slot.LayoutOrder = index
                    slot:SetAttribute("EZ_ColumnNarrow", sectionRow.split)
                    sectionRow.visibleCount = index
                else
                    local wasSplit = sectionRow.split
                    sectionRow.update(EZ_Window._compact, EZ_Window._twoColumns)
                    if wasSplit ~= sectionRow.split then
                        for i = sectionRow.firstResponsive + 1, #data.ResponsiveItems do
                            data.ResponsiveItems[i](EZ_Window._compact, EZ_Window._twoColumns)
                        end
                    end
                end
                return slot
            end

            function tab:AddSection(o)
                o = o or {}
                local caseStyle = type(o.TextCase) == "string" and o.TextCase:lower() or sectionTextCase
                local caseTransform = (caseStyle == "upper" or caseStyle == "uppercase") and EZ_Upper or nil
                local sectionBlock = addSectionBlock()
                local headerHovering = false
                local holder = Instance.new("Frame")
                holder:SetAttribute("EZ_Section", true)
                holder.Size = UDim2.new(1, 0, 0, EZ_Visual.SectionHeight)
                holder.BackgroundColor3 = EZ_Theme.CardHover
                holder.BackgroundTransparency = 1
                holder.BorderSizePixel = 0
                EZ_AddRadius(holder, "Theme")
                local function updateSectionLayout(compact)
                    local height = compact and (EZ_Window._layoutAutoScale or 1) >= 1 and 40 or EZ_Visual.SectionHeight
                    if holder.Size.Y.Offset ~= height then holder.Size = UDim2.new(1, 0, 0, height) end
                end
                registerResponsive(data, updateSectionLayout)
                updateSectionLayout(EZ_Window._compact)
                EZ_LayoutChild(sectionBlock, holder)

                local t = Instance.new("TextLabel")
                t.Size = UDim2.new(1, -52, 1, 0)
                t.Position = UDim2.new(0, EZ_Visual.RowInset, 0, 0)
                t.BackgroundTransparency = 1
                t.Text = EZ_TranslateText(o.Title)
                t.Font = EZ_Brand.FontMedium
                t.TextSize = EZ_Visual.SectionTitleText
                t.TextColor3 = EZ_Theme.TextDim:Lerp(EZ_Theme.Text, 0.55)
                t.TextXAlignment = Enum.TextXAlignment.Left
                t.TextTruncate = Enum.TextTruncate.AtEnd
                t.Parent = holder

                local chev = EZ_CreateIcon(holder, "chevron-down", 13)
                if chev then
                    chev.AnchorPoint = Vector2.new(1, 0.5)
                    chev.Position = UDim2.new(1, -14, 0.5, 0)
                    chev.ImageColor3 = EZ_Theme.TextDim
                end
                EZ_Paint(function()
                    holder.BackgroundColor3 = EZ_Theme.CardHover
                    holder.BackgroundTransparency = headerHovering and (0.86 + EZ_GlobalTransparency * 0.12) or 1
                    t.TextColor3 = headerHovering and EZ_Theme.Text or EZ_Theme.TextDim:Lerp(EZ_Theme.Text, 0.55)
                    if chev then chev.ImageColor3 = headerHovering and EZ_Theme.Text or EZ_Theme.TextDim end
                end, holder)
                local body = Instance.new("Frame")
                body.Name = "EZ_SectionBody"
                body.Size = UDim2.new(1, 0, 0, 0)
                body.AutomaticSize = Enum.AutomaticSize.Y
                body.BackgroundTransparency = 1
                body.BorderSizePixel = 0
                EZ_LayoutChild(sectionBlock, body)
                local bodyLayout = Instance.new("UIListLayout")
                bodyLayout.Padding = UDim.new(0, 0)
                bodyLayout.SortOrder = Enum.SortOrder.LayoutOrder
                bodyLayout.Parent = body
                local bodyPadding = Instance.new("UIPadding")
                bodyPadding.PaddingTop = UDim.new(0, 2)
                bodyPadding.PaddingBottom = UDim.new(0, EZ_Visual.SectionPadding)
                bodyPadding.Parent = body
                elementParent = body
                local searchSection = data._lastSearchSection
                if searchSection then searchSection.chevron = chev end
                local collapsed = false
                local click = Instance.new("TextButton")
                click.Size = UDim2.new(1, 0, 1, 0)
                click.BackgroundTransparency = 1
                click.Text = ""
                click.AutoButtonColor = false
                click.Parent = holder
                click.MouseEnter:Connect(function()
                    headerHovering = true
                    EZ_Animate(holder, EZ_Ease.Fast, { BackgroundTransparency = 0.86 + EZ_GlobalTransparency * 0.12 }):Play()
                    EZ_Animate(t, EZ_Ease.Fast, { TextColor3 = EZ_Theme.Text }):Play()
                    if chev then EZ_Animate(chev, EZ_Ease.Fast, { ImageColor3 = EZ_Theme.Text }):Play() end
                end)
                click.MouseLeave:Connect(function()
                    headerHovering = false
                    EZ_Animate(holder, EZ_Ease.Fast, { BackgroundTransparency = 1 }):Play()
                    EZ_Animate(t, EZ_Ease.Fast, { TextColor3 = EZ_Theme.TextDim:Lerp(EZ_Theme.Text, 0.55) }):Play()
                    if chev then EZ_Animate(chev, EZ_Ease.Fast, { ImageColor3 = EZ_Theme.TextDim }):Play() end
                end)
                local function setCollapsed(value)
                    if EZ_DropdownCurrent and EZ_DropdownCurrent.trigger and EZ_DropdownCurrent.trigger:IsDescendantOf(body) then EZ_CloseDropdown() end
                    collapsed = value == true
                    if data.Searching and searchSection then
                        searchSection.searchOverride = not collapsed
                        searchSection.originalBody = not collapsed
                    end
                    if chev then EZ_Animate(chev, EZ_Ease.Med, { Rotation = collapsed and -90 or 0 }):Play() end
                    body.Visible = not collapsed
                end
                if searchSection then searchSection.setCollapsed = setCollapsed end
                click.Activated:Connect(function()
                    if data.Searching and searchSection then setCollapsed(body.Visible) else setCollapsed(not collapsed) end
                end)
                local titleSource = o.Title or ""
                local titleBinding = EZ_BindText(t, "Text", titleSource, holder, function(translated)
                    EZ_SetSearchText(holder, translated, "", titleSource, "")
                end, caseTransform)
                local obj = { _titleLabel = t, _row = holder, _isSection = true }
                function obj:Set(x)
                    titleSource = x or ""
                    EZ_SetTextSource(titleBinding, titleSource)
                end
                return obj
            end

            function tab:AddDivider()
                local page = elementParent
                local div = Instance.new("Frame")
                div:SetAttribute("EZ_SearchSkip", true)
                div.Size = UDim2.new(1, 0, 0, 1)
                div.BackgroundColor3 = EZ_Theme.Border
                div.BorderSizePixel = 0
                EZ_LayoutChild(page, div)
                EZ_RegTrans(div, 1)
                EZ_Paint(function() div.BackgroundColor3 = EZ_Theme.Border end)
                local obj = { _row = div }
                function obj:Set(v)
                    if data.Searching then
                        for _, item in ipairs(data.SearchItems) do if item.row == div then item.originalVisible = v and true or false; break end end
                        div.Visible = false
                    else
                        div.Visible = v
                    end
                end
                return obj
            end

            function tab:AddParagraph(a, b)
                local page = elementParent
                local o = type(a) == "string" and type(b) == "string" and { Title = a, Content = b } or EZ_Normalize(a, b)
                local row = Instance.new("Frame")
                row.Size = UDim2.new(1, 0, 0, 0)
                row.AutomaticSize = Enum.AutomaticSize.Y
                row.BackgroundTransparency = 1
                row.BorderSizePixel = 0
                EZ_LayoutChild(page, row)
                local lay = Instance.new("UIListLayout")
                lay.Padding = UDim.new(0, 4); lay.SortOrder = Enum.SortOrder.LayoutOrder; lay.Parent = row
                local pad = Instance.new("UIPadding")
                pad.PaddingLeft = UDim.new(0, 14); pad.PaddingRight = UDim.new(0, 14)
                pad.PaddingTop = UDim.new(0, 12); pad.PaddingBottom = UDim.new(0, 12); pad.Parent = row
                local pt, cl
                if o.Title and o.Title ~= "" then
                    pt = Instance.new("TextLabel")
                    pt.Size = UDim2.new(1, 0, 0, 0); pt.AutomaticSize = Enum.AutomaticSize.Y
                    pt.BackgroundTransparency = 1; pt.Text = EZ_TranslateText(o.Title); pt.LayoutOrder = 1
                    pt.Font = EZ_Brand.FontMedium; pt.TextSize = EZ_Visual.ControlText; pt.TextColor3 = EZ_Theme.Text
                    pt.TextXAlignment = Enum.TextXAlignment.Left; pt.TextYAlignment = Enum.TextYAlignment.Top
                    pt.TextWrapped = true; pt.Parent = row
                    EZ_Paint(function() pt.TextColor3 = EZ_Theme.Text end)
                end
                local titleSource, contentSource = o.Title or "", o.Content or ""
                local contentBinding
                local function updateSearch()
                    EZ_SetSearchText(row, pt and pt.Text or "", cl and cl.Text or "", titleSource, contentSource)
                end
                local function createContentLabel()
                    cl = Instance.new("TextLabel")
                    cl.Size = UDim2.new(1, 0, 0, 0); cl.AutomaticSize = Enum.AutomaticSize.Y
                    cl.BackgroundTransparency = 1; cl.Text = EZ_TranslateText(contentSource); cl.LayoutOrder = 2
                    cl.Font = EZ_Brand.FontBody; cl.TextSize = 12; cl.TextColor3 = EZ_Theme.TextDim
                    cl.TextXAlignment = Enum.TextXAlignment.Left; cl.TextYAlignment = Enum.TextYAlignment.Top
                    cl.TextWrapped = true; cl.Parent = row
                    EZ_Paint(function() cl.TextColor3 = EZ_Theme.TextDim end)
                    contentBinding = EZ_BindText(cl, "Text", contentSource, row, updateSearch)
                end
                if pt then EZ_BindText(pt, "Text", titleSource, row, updateSearch) end
                if contentSource ~= "" then createContentLabel() elseif not pt then updateSearch() end
                local obj = {}
                function obj:Set(x)
                    if EZ_Destroyed or not row.Parent then return end
                    contentSource = x or ""
                    if contentBinding then
                        EZ_SetTextSource(contentBinding, contentSource)
                    elseif contentSource ~= "" then
                        createContentLabel()
                    else
                        updateSearch()
                    end
                end
                obj._row = row
                return obj
            end

            function tab:AddLabel(text)
                local page = elementParent
                local row = Instance.new("Frame")
                row.Size = UDim2.new(1, 0, 0, 0)
                row.AutomaticSize = Enum.AutomaticSize.Y
                row.BackgroundTransparency = 1
                EZ_LayoutChild(page, row)
                local pad = Instance.new("UIPadding")
                pad.PaddingLeft = UDim.new(0, EZ_Visual.RowInset); pad.PaddingRight = UDim.new(0, EZ_Visual.RowInset); pad.Parent = row
                local t = Instance.new("TextLabel")
                t.Size = UDim2.new(1, 0, 0, 0); t.AutomaticSize = Enum.AutomaticSize.Y
                t.BackgroundTransparency = 1; t.Text = EZ_TranslateText(text or "")
                t.Font = EZ_Brand.FontBody; t.TextSize = 12; t.TextColor3 = EZ_Theme.TextDim
                t.TextXAlignment = Enum.TextXAlignment.Left; t.TextWrapped = true; t.Parent = row
                EZ_Paint(function() t.TextColor3 = EZ_Theme.TextDim end)
                local source = text or ""
                local binding = EZ_BindText(t, "Text", source, row, function(translated)
                    EZ_SetSearchText(row, translated, "", source, "")
                end)
                local obj = {}
                function obj:Set(x)
                    source = x or ""
                    EZ_SetTextSource(binding, source)
                end
                obj._row = row
                return obj
            end

            function tab:AddToggle(a, b)
                local page = elementParent
                local o = EZ_Normalize(a, b)
                EZ_ValidateFlag(o.Flag)
                local cb = o.Callback or function() end
                local rightCb = o.RightClick or o.RightCallback or function() end
                local middleCb = o.MiddleClick or o.MiddleCallback or function() end
                local id = o.Flag or o.Id or o.Title or "toggle_" .. os.clock()
                local obj = { Value = o.Default and true or false, Id = id, Flag = o.Flag, Type = "toggle", Default = o.Default and true or false }
                local row, hitbox = EZ_NewRow(page, EZ_Visual.RowHeight, obj, true)
                EZ_RowTitle(row, o.Title or "Toggle", o.Description, 82, obj)
                local function updateToggleLayout(compact)
                    local height = (EZ_Window._mobile or (compact and (EZ_Window._layoutAutoScale or 1) >= 1)) and 52 or EZ_Visual.RowHeight
                    if row.Size.Y.Offset ~= height then row.Size = UDim2.new(1, 0, 0, height) end
                end
                registerResponsive(data, updateToggleLayout)
                updateToggleLayout(EZ_Window._compact)
                local track = Instance.new("Frame")
                track.Size = UDim2.fromOffset(46, 26)
                track.Position = UDim2.new(1, -62, 0.5, -13)
                track.BackgroundColor3 = EZ_Theme.Background
                track.BorderSizePixel = 0
                track.ZIndex = 1
                track.Parent = row
                EZ_AddRadius(track, 7)
                local trackStroke = EZ_AddStroke(track, EZ_Theme.BorderHover, 1, obj, function()
                    return obj.Value and EZ_Theme.AccentDim or EZ_Theme.BorderHover
                end)
                local knob = Instance.new("Frame")
                knob.Size = UDim2.fromOffset(18, 18)
                knob.Position = UDim2.fromOffset(4, 4)
                knob.BackgroundColor3 = EZ_Theme.TextDim
                knob.BorderSizePixel = 0
                knob.ZIndex = 1
                knob.Parent = track
                EZ_AddRadius(knob, 5)
                local knobCore = Instance.new("Frame")
                knobCore.Name = "EZ_ToggleCore"
                knobCore.AnchorPoint = Vector2.new(0.5, 0.5)
                knobCore.Position = UDim2.fromScale(0.5, 0.5)
                knobCore.Size = UDim2.fromOffset(4, 4)
                knobCore.BackgroundColor3 = EZ_Theme.Background
                knobCore.BackgroundTransparency = 0.45
                knobCore.BorderSizePixel = 0
                knobCore.ZIndex = 2
                knobCore.Parent = knob
                EZ_AddRadius(knobCore, 2)
                local function renderTween()
                    local on = obj.Value
                    EZ_Animate(track, TweenInfo.new(0.16), {
                        BackgroundColor3 = on and EZ_Theme.Accent or EZ_Theme.Background:Lerp(EZ_Theme.CardHover, 0.45)
                    }):Play()
                    EZ_Animate(trackStroke, TweenInfo.new(0.16), {
                        Color = on and EZ_Theme.AccentDim or EZ_Theme.BorderHover
                    }):Play()
                    EZ_Animate(knob, TweenInfo.new(0.18, Enum.EasingStyle.Quint), {
                        Position = UDim2.fromOffset(on and 24 or 4, 4),
                        BackgroundColor3 = on and EZ_Theme.Background or EZ_Theme.TextDim
                    }):Play()
                    EZ_Animate(knobCore, TweenInfo.new(0.16, Enum.EasingStyle.Quint), {
                        Size = on and UDim2.fromOffset(4, 8) or UDim2.fromOffset(4, 4),
                        BackgroundColor3 = on and EZ_Theme.Accent or EZ_Theme.Background,
                        BackgroundTransparency = on and 0.15 or 0.45
                    }):Play()
                end
                EZ_Paint(renderTween, obj)
                function obj:Set(state, silent)
                    obj.Value = state and true or false
                    renderTween()
                    if not silent then
                        if not obj.Disabled then EZ_SafeUserCall(cb, obj.Value) end
                        if obj.Flag and EZ_Window.AutoSave then
                            EZ_Window.ConfigData[id] = { type = "toggle", value = obj.Value }
                            EZ_Window:_ScheduleSave(EZ_Window.CurrentConfig)
                        end
                    end
                end
                EZ_Connect(hitbox, hitbox.Activated, function()
                    if not obj.Disabled then obj:Set(not obj.Value) end
                end)
                EZ_Connect(hitbox, hitbox.InputBegan, function(i)
                    if obj.Disabled then return end
                    if i.UserInputType == Enum.UserInputType.MouseButton2 then
                        EZ_SafeUserCall(rightCb, obj)
                    elseif i.UserInputType == Enum.UserInputType.MouseButton3 then
                        EZ_SafeUserCall(middleCb, obj)
                    end
                end)
                EZ_InstallDisabled(obj, row, o, function(disabled)
                    hitbox.Active = not disabled
                    track.BackgroundTransparency = disabled and 0.45 or 0
                    knob.BackgroundTransparency = disabled and 0.45 or 0
                end)
                renderTween()
                EZ_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddButton(a, b)
                local page = elementParent
                local o = EZ_Normalize(a, b)
                local cb = o.Callback or function() end
                local rightCb = o.RightClick or o.RightCallback or function() end
                local middleCb = o.MiddleClick or o.MiddleCallback or function() end
                local obj = {}
                local row, hitbox = EZ_NewRow(page, EZ_Visual.RowHeight, obj, true)
                local title, description = EZ_RowTitle(row, o.Title or "Button", o.Description, nil, obj)
                local act = Instance.new("TextButton")
                act.AnchorPoint = Vector2.new(1, 0.5)
                act.Position = UDim2.new(1, -14, 0.5, 0)
                act.BackgroundColor3 = EZ_Theme.CardHover
                act.BorderSizePixel = 0
                act.Text = EZ_TranslateText(o.ButtonText or "Run")
                obj._buttonLabel = act
                act.Font = EZ_Brand.FontMedium
                act.TextSize = 12
                act.TextColor3 = EZ_Theme.Text
                act.TextTruncate = Enum.TextTruncate.AtEnd
                act.AutoButtonColor = false
                act.ZIndex = 3
                act.Parent = row
                local updateButtonLayout
                local buttonBinding = EZ_BindText(act, "Text", o.ButtonText or "Run", row, function()
                    if updateButtonLayout then updateButtonLayout(EZ_Window._compact) end
                end)
                local pressScale = Instance.new("UIScale")
                pressScale.Scale = 1
                pressScale.Parent = act
                local pressVersion = 0
                local pressTween
                EZ_AddRadius(act, "Theme")
                local buttonStroke
                local buttonHovered = false
                local buttonColorTween, buttonStrokeTween
                local measuredText, measuredWidth
                local lastAvailable, lastDesired, lastStacked, lastMobile
                updateButtonLayout = function(compact)
                    if canvasManager.suspended or not row.Parent then return end
                    local mobile = EZ_Window._mobile
                    local available = row.AbsoluteSize.X / EZ_Canvas.FrameVisualScale(frame)
                    if available > 0 and act.Text ~= measuredText then
                        measuredText = act.Text
                        local ok, bounds = pcall(function()
                            return TextService:GetTextSize(act.Text, act.TextSize, act.Font, Vector2.new(100000, 1000))
                        end)
                        measuredWidth = ok and bounds and tonumber(bounds.X) or (#act.Text * act.TextSize * 0.55)
                    end
                    local desired = math.max(72, math.ceil(measuredWidth or 0) + 24)
                    local adaptive = compact or mobile or (available > 0 and available < 320)
                    local inline = adaptive and (EZ_Window._layoutAutoScale or 1) < 1 and EZ_InlineRowFits(row, title, description, 0.55) and desired <= available * 0.45 - 14
                    local stacked = adaptive and not inline
                    if available == lastAvailable and desired == lastDesired and stacked == lastStacked and mobile == lastMobile then return end
                    lastAvailable, lastDesired, lastStacked, lastMobile = available, desired, stacked, mobile
                    local height = stacked and ((description and 92 or 76) + (mobile and 8 or 0)) or (mobile and 52 or EZ_Visual.RowHeight)
                    if row.Size.Y.Offset ~= height then row.Size = UDim2.new(1, 0, 0, height) end
                    act.AnchorPoint = stacked and Vector2.new(1, 0) or Vector2.new(1, 0.5)
                    act.Position = stacked and UDim2.new(1, -14, 0, description and 50 or 34) or UDim2.new(1, -14, 0.5, 0)
                    title.Position = UDim2.fromOffset(14, stacked and (description and 9 or 5) or (description and 9 or 0))
                    local controlHeight = mobile and 44 or (stacked and 36 or 30)
                    if available > 0 then
                        local limit = stacked and (available - 28) or (available * 0.45 - 14)
                        local width = math.min(desired, math.max(0, limit))
                        act.Size = UDim2.fromOffset(width, controlHeight)
                        title.Size = stacked and UDim2.new(1, -28, 0, description and 16 or 22) or UDim2.new(1, -(width + 36), description and 0 or 1, description and 16 or 0)
                        if description then description.Size = UDim2.new(1, stacked and -28 or -(width + 36), 0, 14) end
                    else
                        act.Size = stacked and UDim2.new(1, -28, 0, controlHeight) or UDim2.new(0.4, -14, 0, controlHeight)
                        title.Size = stacked and UDim2.new(1, -28, 0, description and 16 or 22) or UDim2.new(0.6, -22, description and 0 or 1, description and 16 or 0)
                        if description then description.Size = UDim2.new(stacked and 1 or 0.6, stacked and -28 or -22, 0, 14) end
                    end
                end
                registerResponsive(data, updateButtonLayout)
                row:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() updateButtonLayout(EZ_Window._compact) end)
                act:GetPropertyChangedSignal("Text"):Connect(function() updateButtonLayout(EZ_Window._compact) end)
                title:GetPropertyChangedSignal("Text"):Connect(function()
                    if EZ_Window._mobile or EZ_Window._compact then updateButtonLayout(EZ_Window._compact) end
                end)
                if description then description:GetPropertyChangedSignal("Text"):Connect(function()
                    if EZ_Window._mobile or EZ_Window._compact then updateButtonLayout(EZ_Window._compact) end
                end) end
                updateButtonLayout(EZ_Window._compact)
                EZ_Paint(function()
                    if buttonColorTween then pcall(function() buttonColorTween:Cancel() end); buttonColorTween = nil end
                    if buttonStrokeTween then pcall(function() buttonStrokeTween:Cancel() end); buttonStrokeTween = nil end
                    act.BackgroundColor3 = buttonHovered and EZ_Theme.TabActive:Lerp(EZ_Theme.Accent, 0.14) or EZ_Theme.CardHover:Lerp(EZ_Theme.Accent, 0.06)
                    act.TextColor3 = EZ_Theme.Text
                    buttonStroke.Color = buttonHovered and EZ_Theme.Accent or EZ_Theme.BorderHover
                end, obj)
                buttonStroke = EZ_AddStroke(act, EZ_Theme.BorderHover, 1, obj, function()
                    return buttonHovered and EZ_Theme.Accent or EZ_Theme.BorderHover
                end)
                local actSheen = Instance.new("UIGradient")
                actSheen.Name = "EZ_ButtonSheen"
                actSheen.Rotation = 90
                actSheen.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(224, 228, 236))
                actSheen.Parent = act
                local function setButtonHover(hovered, immediate)
                    buttonHovered = hovered and not obj.Disabled
                    if buttonColorTween then pcall(function() buttonColorTween:Cancel() end); buttonColorTween = nil end
                    if buttonStrokeTween then pcall(function() buttonStrokeTween:Cancel() end); buttonStrokeTween = nil end
                    local background = buttonHovered and EZ_Theme.TabActive:Lerp(EZ_Theme.Accent, 0.14) or EZ_Theme.CardHover:Lerp(EZ_Theme.Accent, 0.06)
                    local border = buttonHovered and EZ_Theme.Accent or EZ_Theme.BorderHover
                    if immediate then
                        act.BackgroundColor3 = background
                        buttonStroke.Color = border
                    else
                        buttonColorTween = EZ_Animate(act, EZ_Ease.Fast, { BackgroundColor3 = background })
                        buttonStrokeTween = EZ_Animate(buttonStroke, EZ_Ease.Fast, { Color = border })
                        buttonColorTween:Play()
                        buttonStrokeTween:Play()
                    end
                end
                act.MouseEnter:Connect(function() setButtonHover(true) end)
                act.MouseLeave:Connect(function() setButtonHover(false) end)
                function obj:Fire()
                    if obj.Disabled then return false, "Control is disabled" end
                    pressVersion = pressVersion + 1
                    local version = pressVersion
                    if pressTween then pcall(function() pressTween:Cancel() end) end
                    pressTween = EZ_Animate(pressScale, EZ_Ease.Fast, { Scale = 0.96 })
                    pressTween:Play()
                    task.delay(0.1, function()
                        if version == pressVersion and act.Parent then
                            if pressTween then pcall(function() pressTween:Cancel() end) end
                            pressTween = EZ_Animate(pressScale, EZ_Ease.Med, { Scale = 1 })
                            pressTween:Play()
                        end
                    end)
                    EZ_SafeUserCall(cb)
                end
                act.Activated:Connect(function() obj:Fire() end)
                act.MouseButton2Click:Connect(function() if not obj.Disabled then EZ_SafeUserCall(rightCb, obj) end end)
                EZ_Connect(act, act.InputBegan, function(i)
                    if not obj.Disabled and i.UserInputType == Enum.UserInputType.MouseButton3 then EZ_SafeUserCall(middleCb, obj) end
                end)
                EZ_Connect(hitbox, hitbox.Activated, function() obj:Fire() end)
                EZ_Connect(hitbox, hitbox.InputBegan, function(i)
                    if obj.Disabled then return end
                    if i.UserInputType == Enum.UserInputType.MouseButton2 then
                        EZ_SafeUserCall(rightCb, obj)
                    elseif i.UserInputType == Enum.UserInputType.MouseButton3 then
                        EZ_SafeUserCall(middleCb, obj)
                    end
                end)
                function obj:SetTitle(t)
                    EZ_SetTextSource(buttonBinding, t or "")
                    updateButtonLayout(EZ_Window._compact)
                end
                EZ_InstallDisabled(obj, row, o, function(disabled)
                    act.Active = not disabled
                    hitbox.Active = not disabled
                    act.TextTransparency = disabled and 0.5 or 0
                    act.BackgroundTransparency = disabled and 0.5 or 0
                    if disabled then
                        pressVersion = pressVersion + 1
                        if pressTween then pcall(function() pressTween:Cancel() end); pressTween = nil end
                        pressScale.Scale = 1
                    end
                    setButtonHover(false, true)
                end)
                obj._row = row
                return obj
            end

            function tab:AddSlider(a, b)
                local page = elementParent
                local o = EZ_Normalize(a, b)
                EZ_ValidateFlag(o.Flag)
                local mn, mx, st = tonumber(o.Min) or 0, tonumber(o.Max) or 100, tonumber(o.Step) or 1
                if mn > mx then mn, mx = mx, mn end
                if st <= 0 then st = 1 end
                local cb = o.Callback or function() end
                local id = o.Flag or o.Id or o.Title or "slider_" .. os.clock()
                local obj = { Value = o.Default or mn, Id = id, Flag = o.Flag, Type = "slider", Default = o.Default or mn }
                local lastCallbackValue = obj.Value
                local row = EZ_NewRow(page, 62, obj)
                local tl = Instance.new("TextLabel")
                tl.Position = UDim2.fromOffset(14, 11)
                tl.Size = UDim2.new(0.6, -22, 0, 16)
                tl.BackgroundTransparency = 1
                tl.Text = EZ_TranslateText(o.Title or "Slider")
                obj._titleLabel = tl
                tl.Font = EZ_Brand.FontMedium; tl.TextSize = EZ_Visual.ControlText; tl.TextColor3 = EZ_Theme.Text
                tl.TextXAlignment = Enum.TextXAlignment.Left; tl.TextTruncate = Enum.TextTruncate.AtEnd
                tl.Parent = row
                EZ_BindText(tl, "Text", o.Title or "Slider", row, function(translated)
                    EZ_SetSearchText(row, translated, EZ_TranslateText(o.Description), o.Title or "Slider", o.Description)
                end)
                EZ_Paint(function() tl.TextColor3 = EZ_Theme.Text end, obj)
                local vl = Instance.new("TextLabel")
                vl.AnchorPoint = Vector2.new(1, 0)
                vl.Position = UDim2.new(1, -14, 0, 9)
                vl.Size = UDim2.new(0.4, -14, 0, 22)
                vl.BackgroundColor3 = EZ_Theme.Background
                vl.BackgroundTransparency = 0
                vl.BorderSizePixel = 0
                vl.Font = EZ_Brand.FontMono; vl.TextSize = 11; vl.TextColor3 = EZ_Theme.TextDim
                vl.TextXAlignment = Enum.TextXAlignment.Center
                vl.TextTruncate = Enum.TextTruncate.AtEnd
                vl.Parent = row
                EZ_AddRadius(vl, 6)
                local valueHovered = false
                local vlStroke = EZ_AddStroke(vl, EZ_Theme.Border, 1, obj, function()
                    return valueHovered and EZ_Theme.Accent or EZ_Theme.Border
                end)
                EZ_Paint(function()
                    vl.BackgroundColor3 = EZ_Theme.Background
                    vl.TextColor3 = valueHovered and EZ_Theme.Accent or EZ_Theme.TextDim
                    vlStroke.Color = valueHovered and EZ_Theme.Accent or EZ_Theme.Border
                end, obj)
                local track = Instance.new("Frame")
                track.Position = UDim2.fromOffset(14, 38)
                track.Size = UDim2.new(1, -28, 0, 8)
                track.BackgroundColor3 = EZ_Theme.Background
                track.BorderSizePixel = 0
                track.Parent = row
                EZ_AddRadius(track, 4)
                EZ_AddStroke(track, EZ_Theme.Border, 1, obj)
                local fill = Instance.new("Frame")
                fill.Size = UDim2.new(0, 0, 1, 0)
                fill.BackgroundColor3 = EZ_Theme.Accent
                fill.BorderSizePixel = 0
                fill.Parent = track
                EZ_AddRadius(fill, 4)
                local fillGrad = Instance.new("UIGradient")
                fillGrad.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(205, 212, 225))
                fillGrad.Parent = fill
                local knob = Instance.new("Frame")
                knob.AnchorPoint = Vector2.new(0.5, 0.5)
                knob.Size = UDim2.fromOffset(10, 16)
                knob.Position = UDim2.new(0, 0, 0.5, 0)
                knob.BackgroundColor3 = EZ_Theme.Text
                knob.BorderSizePixel = 0
                knob.Parent = track
                EZ_AddRadius(knob, 4)
                local knobStroke = EZ_AddStroke(knob, EZ_Theme.Accent, 2, obj, function() return EZ_Theme.Accent end)
                local cap = Instance.new("TextButton")
                cap.Position = UDim2.fromOffset(14, 25)
                cap.Size = UDim2.new(1, -28, 0, 34)
                cap.BackgroundTransparency = 1
                cap.Text = ""
                cap.AutoButtonColor = false
                cap.ZIndex = 2
                cap.Parent = row
                local function fmt(n) return EZ_FormatStep(n, st) end
                local renderedValue
                local function refreshVisual()
                    local r = (mx - mn) == 0 and 0 or (obj.Value - mn) / (mx - mn)
                    fill.Size = UDim2.new(r, 0, 1, 0)
                    knob.Position = UDim2.new(r, 0, 0.5, 0)
                    vl.Text = fmt(obj.Value)
                    renderedValue = obj.Value
                end
                EZ_Paint(function()
                    track.BackgroundColor3 = EZ_Theme.Background
                    fill.BackgroundColor3 = EZ_Theme.Accent
                    knob.BackgroundColor3 = EZ_Theme.Text
                    knobStroke.Color = EZ_Theme.Accent
                    refreshVisual()
                end, obj)
                local function applyVisual(raw)
                    local v = EZ_Snap(raw, mn, mx, st)
                    obj.Value = v
                    if renderedValue == v then return end
                    refreshVisual()
                end
                local function applyFinal(silent, forceCallback)
                    if silent then lastCallbackValue = obj.Value; return end
                    if forceCallback or obj.Value ~= lastCallbackValue then
                        lastCallbackValue = obj.Value
                        EZ_SafeUserCall(cb, obj.Value)
                        if obj.Flag and EZ_Window.AutoSave then
                            EZ_Window.ConfigData[id] = { type = "slider", value = obj.Value }
                            EZ_Window:_ScheduleSave(EZ_Window.CurrentConfig)
                        end
                    end
                end
                local function fromPtr(x)
                    local w = track.AbsoluteSize.X
                    if w <= 0 then return obj.Value end
                    return mn + EZ_Clamp((x - track.AbsolutePosition.X) / w, 0, 1) * (mx - mn)
                end
                cap.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        applyVisual(fromPtr(i.Position.X))
                        EZ_StartPointer(i, function(event) applyVisual(fromPtr(event.Position.X)) end, function() applyFinal(false) end)
                    end
                end)
                EZ_EnsureSliderDispatcher()
                local function sliderInc()
                    applyVisual(obj.Value + st)
                    applyFinal(false)
                end
                local function sliderDec()
                    applyVisual(obj.Value - st)
                    applyFinal(false)
                end
                local function sliderVisible()
                    if EZ_Window.Minimized or not EZ_Gui.Enabled then return false end
                    local parent = row
                    while parent and parent ~= frame do
                        if parent:IsA("GuiObject") and not parent.Visible then return false end
                        parent = parent.Parent
                    end
                    return parent == frame and frame.Parent ~= nil and frame.Visible
                end
                local sliderSelection = { inc = sliderInc, dec = sliderDec, isVisible = sliderVisible }
                local function selectSlider()
                    EZ_HoveredSlider = sliderSelection
                end
                local function deselectSlider()
                    if EZ_HoveredSlider == sliderSelection then EZ_HoveredSlider = nil end
                end
                row.MouseEnter:Connect(selectSlider)
                row.MouseLeave:Connect(deselectSlider)
                cap.SelectionGained:Connect(selectSlider)
                cap.SelectionLost:Connect(deselectSlider)
                local editBtn = Instance.new("TextButton")
                editBtn.AnchorPoint = Vector2.new(1, 0)
                editBtn.Position = UDim2.new(1, -14, 0, 0)
                editBtn.Size = UDim2.new(0.4, -14, 0, 36)
                editBtn.BackgroundTransparency = 1
                editBtn.Text = ""
                editBtn.AutoButtonColor = false
                editBtn.ZIndex = 3
                editBtn.Parent = row
                editBtn.MouseEnter:Connect(function()
                    valueHovered = true
                    EZ_Animate(vl, EZ_Ease.Fast, { TextColor3 = EZ_Theme.Accent }):Play()
                    EZ_Animate(vlStroke, EZ_Ease.Fast, { Color = EZ_Theme.Accent }):Play()
                end)
                editBtn.MouseLeave:Connect(function()
                    valueHovered = false
                    EZ_Animate(vl, EZ_Ease.Fast, { TextColor3 = EZ_Theme.TextDim }):Play()
                    EZ_Animate(vlStroke, EZ_Ease.Fast, { Color = EZ_Theme.Border }):Play()
                end)
                local editingBox
                editBtn.Activated:Connect(function()
                    local box = Instance.new("TextBox")
                    editingBox = box
                    box.AnchorPoint = vl.AnchorPoint
                    box.Position = vl.Position
                    box.Size = vl.Size
                    box.BackgroundColor3 = EZ_Theme.Card
                    box.BorderSizePixel = 0
                    box.Text = fmt(obj.Value)
                    box.Font = EZ_Brand.FontMono
                    box.TextSize = EZ_Visual.DetailText
                    box.TextColor3 = EZ_Theme.Accent
                    box.TextXAlignment = Enum.TextXAlignment.Right
                    box.ZIndex = 4
                    box.Parent = row
                    EZ_AddRadius(box, 4)
                    vl.Visible = false
                    editBtn.Visible = false
                    box:CaptureFocus()
                    box.FocusLost:Connect(function(enter)
                        if enter then
                            local n = tonumber(box.Text)
                            if n then applyVisual(n); applyFinal(false) end
                        end
                        box:Destroy()
                        if editingBox == box then editingBox = nil end
                        vl.Visible = true
                        editBtn.Visible = true
                    end)
                end)
                function obj:Set(n, silent, forceCallback)
                    applyVisual(tonumber(n) or mn)
                    applyFinal(silent, forceCallback == true)
                end
                applyVisual(obj.Value)
                EZ_ResponsiveSlider(data, row, tl, vl, track, cap, editBtn, { fmt(mn), fmt(mx) }, function() return editingBox end)
                obj.Default, lastCallbackValue = obj.Value, obj.Value
                EZ_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddRangeSlider(a, b)
                local page = elementParent
                local o = EZ_Normalize(a, b)
                EZ_ValidateFlag(o.Flag)
                local mn, mx, st = tonumber(o.Min) or 0, tonumber(o.Max) or 100, tonumber(o.Step) or 1
                if mn > mx then mn, mx = mx, mn end
                if st <= 0 then st = 1 end
                local cb = o.Callback or function() end
                local id = o.Flag or o.Id or o.Title or "range_" .. os.clock()
                local obj = {
                    MinValue = (type(o.Default) == "table" and o.Default[1]) or mn,
                    MaxValue = (type(o.Default) == "table" and o.Default[2]) or mx,
                    Id = id, Flag = o.Flag, Type = "range",
                    Default = { (type(o.Default) == "table" and o.Default[1]) or mn, (type(o.Default) == "table" and o.Default[2]) or mx }
                }
                obj.MinValue = EZ_Snap(obj.MinValue, mn, mx, st)
                obj.MaxValue = EZ_Snap(obj.MaxValue, mn, mx, st)
                if obj.MinValue > obj.MaxValue then obj.MinValue, obj.MaxValue = obj.MaxValue, obj.MinValue end
                obj.Default = { obj.MinValue, obj.MaxValue }
                local lastCallbackMin = obj.MinValue
                local lastCallbackMax = obj.MaxValue
                local row = EZ_NewRow(page, 62, obj)
                local tl = Instance.new("TextLabel")
                tl.Position = UDim2.fromOffset(14, 11)
                tl.Size = UDim2.new(0.55, -22, 0, 16)
                tl.BackgroundTransparency = 1
                tl.Text = EZ_TranslateText(o.Title or "Range")
                obj._titleLabel = tl
                tl.Font = EZ_Brand.FontMedium; tl.TextSize = EZ_Visual.ControlText; tl.TextColor3 = EZ_Theme.Text
                tl.TextXAlignment = Enum.TextXAlignment.Left; tl.TextTruncate = Enum.TextTruncate.AtEnd
                tl.Parent = row
                EZ_BindText(tl, "Text", o.Title or "Range", row, function(translated)
                    EZ_SetSearchText(row, translated, EZ_TranslateText(o.Description), o.Title or "Range", o.Description)
                end)
                EZ_Paint(function() tl.TextColor3 = EZ_Theme.Text end, obj)
                local vl = Instance.new("TextLabel")
                vl.AnchorPoint = Vector2.new(1, 0)
                vl.Position = UDim2.new(1, -14, 0, 9)
                vl.Size = UDim2.new(0.45, -14, 0, 22)
                vl.BackgroundColor3 = EZ_Theme.Background
                vl.BackgroundTransparency = 0
                vl.BorderSizePixel = 0
                vl.Font = EZ_Brand.FontMono; vl.TextSize = 11; vl.TextColor3 = EZ_Theme.TextDim
                vl.TextXAlignment = Enum.TextXAlignment.Center
                vl.TextTruncate = Enum.TextTruncate.AtEnd
                vl.Parent = row
                EZ_AddRadius(vl, 6)
                EZ_AddStroke(vl, EZ_Theme.Border, 1, obj)
                EZ_Paint(function()
                    vl.BackgroundColor3 = EZ_Theme.Background
                    vl.TextColor3 = EZ_Theme.TextDim
                end, obj)
                local track = Instance.new("Frame")
                track.Position = UDim2.fromOffset(14, 38)
                track.Size = UDim2.new(1, -28, 0, 8)
                track.BackgroundColor3 = EZ_Theme.Background
                track.BorderSizePixel = 0
                track.Parent = row
                EZ_AddRadius(track, 4)
                EZ_AddStroke(track, EZ_Theme.Border, 1, obj)
                local fill = Instance.new("Frame")
                fill.BackgroundColor3 = EZ_Theme.Accent
                fill.BorderSizePixel = 0
                fill.Parent = track
                EZ_AddRadius(fill, 4)
                local fillGrad = Instance.new("UIGradient")
                fillGrad.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(205, 212, 225))
                fillGrad.Parent = fill
                local knobMin = Instance.new("Frame")
                knobMin.AnchorPoint = Vector2.new(0.5, 0.5)
                knobMin.Size = UDim2.fromOffset(10, 16)
                knobMin.BackgroundColor3 = EZ_Theme.Text
                knobMin.BorderSizePixel = 0
                knobMin.ZIndex = 2
                knobMin.Parent = track
                EZ_AddRadius(knobMin, 4)
                EZ_AddStroke(knobMin, EZ_Theme.Accent, 2, obj, function() return EZ_Theme.Accent end)
                local knobMax = Instance.new("Frame")
                knobMax.AnchorPoint = Vector2.new(0.5, 0.5)
                knobMax.Size = UDim2.fromOffset(10, 16)
                knobMax.BackgroundColor3 = EZ_Theme.Text
                knobMax.BorderSizePixel = 0
                knobMax.ZIndex = 2
                knobMax.Parent = track
                EZ_AddRadius(knobMax, 4)
                EZ_AddStroke(knobMax, EZ_Theme.Accent, 2, obj, function() return EZ_Theme.Accent end)
                local cap = Instance.new("TextButton")
                cap.Position = UDim2.fromOffset(14, 25)
                cap.Size = UDim2.new(1, -28, 0, 34)
                cap.BackgroundTransparency = 1
                cap.Text = ""
                cap.AutoButtonColor = false
                cap.ZIndex = 3
                cap.Parent = row
                local function fmt(n) return EZ_FormatStep(n, st) end
                local renderedMin, renderedMax
                local function refreshVisual()
                    local rMin = (mx - mn) == 0 and 0 or (obj.MinValue - mn) / (mx - mn)
                    local rMax = (mx - mn) == 0 and 0 or (obj.MaxValue - mn) / (mx - mn)
                    fill.Position = UDim2.new(rMin, 0, 0, 0)
                    fill.Size = UDim2.new(rMax - rMin, 0, 1, 0)
                    knobMin.Position = UDim2.new(rMin, 0, 0.5, 0)
                    knobMax.Position = UDim2.new(rMax, 0, 0.5, 0)
                    vl.Text = fmt(obj.MinValue) .. " - " .. fmt(obj.MaxValue)
                    renderedMin, renderedMax = obj.MinValue, obj.MaxValue
                end
                EZ_Paint(function()
                    track.BackgroundColor3 = EZ_Theme.Background
                    fill.BackgroundColor3 = EZ_Theme.Accent
                    knobMin.BackgroundColor3 = EZ_Theme.Text
                    knobMax.BackgroundColor3 = EZ_Theme.Text
                    refreshVisual()
                end, obj)
                local function applyVisualMin(raw)
                    local v = math.min(EZ_Snap(raw, mn, mx, st), obj.MaxValue)
                    obj.MinValue = v
                    if renderedMin == obj.MinValue and renderedMax == obj.MaxValue then return end
                    refreshVisual()
                end
                local function applyVisualMax(raw)
                    local v = math.max(EZ_Snap(raw, mn, mx, st), obj.MinValue)
                    obj.MaxValue = v
                    if renderedMin == obj.MinValue and renderedMax == obj.MaxValue then return end
                    refreshVisual()
                end
                local function applyFinal(silent)
                    if not silent then
                        if obj.MinValue ~= lastCallbackMin or obj.MaxValue ~= lastCallbackMax then
                            lastCallbackMin = obj.MinValue
                            lastCallbackMax = obj.MaxValue
                            EZ_SafeUserCall(cb, { obj.MinValue, obj.MaxValue })
                            if obj.Flag and EZ_Window.AutoSave then
                                EZ_Window.ConfigData[id] = { type = "range", value = { obj.MinValue, obj.MaxValue } }
                                EZ_Window:_ScheduleSave(EZ_Window.CurrentConfig)
                            end
                        end
                    end
                end
                local function fromPtr(x)
                    local w = track.AbsoluteSize.X
                    if w <= 0 then return 0 end
                    return mn + EZ_Clamp((x - track.AbsolutePosition.X) / w, 0, 1) * (mx - mn)
                end
                cap.InputBegan:Connect(function(i)
                    if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
                    local value = fromPtr(i.Position.X)
                    local useMin = math.abs(value - obj.MinValue) <= math.abs(value - obj.MaxValue)
                    local apply = useMin and applyVisualMin or applyVisualMax
                    apply(value)
                    EZ_StartPointer(i, function(event) apply(fromPtr(event.Position.X)) end, function() applyFinal(false) end)
                end)
                function obj:Set(values, silent)
                    if type(values) == "table" then
                        local low = EZ_Snap(values[1] or mn, mn, mx, st)
                        local high = EZ_Snap(values[2] or mx, mn, mx, st)
                        obj.MinValue, obj.MaxValue = math.min(low, high), math.max(low, high)
                    end
                    lastCallbackMin, lastCallbackMax = obj.MinValue, obj.MaxValue
                    refreshVisual()
                    if not silent then
                        EZ_SafeUserCall(cb, { obj.MinValue, obj.MaxValue })
                        if obj.Flag and EZ_Window.AutoSave then
                            EZ_Window.ConfigData[id] = { type = "range", value = { obj.MinValue, obj.MaxValue } }
                            EZ_Window:_ScheduleSave(EZ_Window.CurrentConfig)
                        end
                    end
                end
                refreshVisual()
                EZ_ResponsiveSlider(data, row, tl, vl, track, cap, nil, { fmt(mn) .. " - " .. fmt(mx) })
                EZ_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddBanner(o)
                local page = elementParent
                o = o or {}
                local holder = Instance.new("Frame")
                holder.Size = UDim2.new(1, 0, 0, o.Height or 100)
                holder.BackgroundColor3 = EZ_Theme.Card
                holder.BorderSizePixel = 0
                holder.ClipsDescendants = true
                EZ_LayoutChild(page, holder)
                EZ_AddRadius(holder, 12)
                EZ_AddStroke(holder, EZ_Theme.BorderHover)
                EZ_RegTrans(holder)
                local bannerGrad = Instance.new("UIGradient")
                bannerGrad.Rotation = 120
                bannerGrad.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(215, 220, 232))
                bannerGrad.Parent = holder
                local bannerAccent = Instance.new("Frame")
                bannerAccent.Name = "EZ_BannerBar"
                bannerAccent.Position = UDim2.fromOffset(0, 14)
                bannerAccent.Size = UDim2.new(0, 3, 1, -28)
                bannerAccent.BackgroundColor3 = EZ_Theme.Accent
                bannerAccent.BorderSizePixel = 0
                bannerAccent.ZIndex = 2
                bannerAccent.Parent = holder
                EZ_AddRadius(bannerAccent, 2)
                EZ_Paint(function()
                    holder.BackgroundColor3 = EZ_Theme.Card
                    bannerAccent.BackgroundColor3 = EZ_Theme.Accent
                end)
                if o.Image then
                    local img = Instance.new("ImageLabel")
                    img.Size = UDim2.new(1, 0, 1, 0)
                    img.BackgroundTransparency = 1
                    img.Image = o.Image
                    img.ScaleType = Enum.ScaleType.Crop
                    img.Parent = holder
                    EZ_AddRadius(img, 12)
                end
                local titleLbl, subLbl
                if o.Title then
                    titleLbl = Instance.new("TextLabel")
                    titleLbl.Size = UDim2.new(1, -28, 0, 24)
                    titleLbl.Position = UDim2.new(0, 16, 0, 14)
                    titleLbl.BackgroundTransparency = 1
                    titleLbl.Text = EZ_TranslateText(o.Title)
                    titleLbl.Font = EZ_Brand.Font
                    titleLbl.TextSize = 17
                    titleLbl.TextColor3 = o.TextColor or EZ_Theme.Text
                    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
                    titleLbl.ZIndex = 2
                    titleLbl.Parent = holder
                    EZ_Paint(function() titleLbl.TextColor3 = o.TextColor or EZ_Theme.Text end)
                end
                if o.SubTitle then
                    subLbl = Instance.new("TextLabel")
                    subLbl.Size = UDim2.new(1, -28, 0, 16)
                    subLbl.Position = UDim2.new(0, 16, 0, 40)
                    subLbl.BackgroundTransparency = 1
                    subLbl.Text = EZ_TranslateText(o.SubTitle)
                    subLbl.Font = EZ_Brand.FontBody
                    subLbl.TextSize = 12
                    subLbl.TextColor3 = o.SubColor or EZ_Theme.TextDim
                    subLbl.TextXAlignment = Enum.TextXAlignment.Left
                    subLbl.ZIndex = 2
                    subLbl.Parent = holder
                    EZ_Paint(function() subLbl.TextColor3 = o.SubColor or EZ_Theme.TextDim end)
                end
                local titleSource, subSource = o.Title or "", o.SubTitle or ""
                local function updateSearch()
                    EZ_SetSearchText(holder, titleLbl and titleLbl.Text or "", subLbl and subLbl.Text or "", titleSource, subSource)
                end
                local titleBinding = titleLbl and EZ_BindText(titleLbl, "Text", titleSource, holder, updateSearch)
                local subBinding = subLbl and EZ_BindText(subLbl, "Text", subSource, holder, updateSearch)
                if not titleLbl and not subLbl then updateSearch() end
                local obj = {}
                function obj:SetTitle(x)
                    titleSource = x or ""
                    if titleBinding then EZ_SetTextSource(titleBinding, titleSource) else updateSearch() end
                end
                function obj:SetSubtitle(x)
                    subSource = x or ""
                    if subBinding then EZ_SetTextSource(subBinding, subSource) else updateSearch() end
                end
                obj._holder = holder
                return obj
            end

            function tab:AddDropdown(a, b)
                local page = elementParent
                local o = EZ_Normalize(a, b)
                EZ_ValidateFlag(o.Flag)
                local values = o.Values or o.Options or {}
                local cb = o.Callback or function() end
                local multi = o.Multi == true
                local function displayValue(value)
                    local text = tostring(value)
                    return o.TranslateValues == false and text or EZ_TranslateText(text)
                end
                local id = o.Flag or o.Id or o.Title or "dropdown_" .. os.clock()
                local defaultVal
                if multi then
                    if type(o.Default) == "table" then
                        defaultVal = EZ_Copy(o.Default)
                    elseif o.Default ~= nil then
                        defaultVal = { o.Default }
                    else
                        defaultVal = {}
                    end
                else
                    defaultVal = o.Default
                end
                local obj = {
                    Value = multi and EZ_Copy(defaultVal) or defaultVal,
                    Id = id, Flag = o.Flag,
                    Type = multi and "multi" or "dropdown",
                    Default = multi and EZ_Copy(defaultVal) or defaultVal
                }
                local row = EZ_NewRow(page, EZ_Visual.RowHeight, obj)
                local titleLabel, descriptionLabel = EZ_RowTitle(row, o.Title or "Dropdown", o.Description, 200, obj)
                local trigger = Instance.new("TextButton")
                trigger.Size = UDim2.fromOffset(170, 28)
                trigger.Position = UDim2.new(1, -184, 0.5, -14)
                trigger.BackgroundColor3 = EZ_Theme.Background
                trigger.BorderSizePixel = 0
                trigger.Text = ""
                trigger.AutoButtonColor = false
                trigger.Parent = row
                EZ_ResponsiveRow(data, row, titleLabel, descriptionLabel, trigger)
                local tst = EZ_AddStroke(trigger, EZ_Theme.Border)
                EZ_AddRadius(trigger, "Theme")
                EZ_RegTrans(trigger)
                local trigText = Instance.new("TextLabel")
                trigText.Size = UDim2.new(1, -34, 1, 0)
                trigText.Position = UDim2.fromOffset(12, 0)
                trigText.BackgroundTransparency = 1
                trigText.Font = EZ_Brand.FontBody
                trigText.TextSize = 12
                trigText.TextColor3 = EZ_Theme.Text
                trigText.TextXAlignment = Enum.TextXAlignment.Left
                trigText.TextTruncate = Enum.TextTruncate.AtEnd
                trigText.Parent = trigger
                local function updateTrigger()
                    if multi then
                        local labels = {}
                        for _, value in ipairs(obj.Value) do table.insert(labels, displayValue(value)) end
                        trigText.Text = #labels > 0 and table.concat(labels, ", ") or EZ_Locale.None
                    else
                        trigText.Text = obj.Value == nil and EZ_Locale.None or displayValue(obj.Value)
                    end
                end
                EZ_BindLocaleRefresh(row, updateTrigger)
                local sign = EZ_CreateIcon(trigger, "chevron-down", 14)
                if sign then
                    sign.AnchorPoint = Vector2.new(1, 0.5)
                    sign.Position = UDim2.new(1, -8, 0.5, 0)
                    sign.ImageColor3 = EZ_Theme.TextDim
                end
                EZ_Paint(function()
                    trigger.BackgroundColor3 = EZ_Theme.Background
                    trigText.TextColor3 = EZ_Theme.Text
                    if (multi and #obj.Value == 0) or (not multi and obj.Value == nil) then trigText.Text = EZ_Locale.None end
                    if sign and sign:IsA("ImageLabel") then sign.ImageColor3 = EZ_Theme.TextDim end
                end, obj)
                trigger.MouseEnter:Connect(function() EZ_Animate(tst, EZ_Ease.Fast, { Color = EZ_Theme.BorderHover }):Play() end)
                trigger.MouseLeave:Connect(function() EZ_Animate(tst, EZ_Ease.Fast, { Color = EZ_Theme.Border }):Play() end)
                local entry = {
                    trigger = trigger,
                    sign = sign,
                    windowFrame = frame,
                    width = 184,
                    searchable = o.Searchable and true or false,
                    multi = multi,
                    getValues = function() return values end,
                    getValue = function() return obj.Value end,
                    getDisplay = displayValue,
                    pick = function(v)
                        if multi then
                            local found = false
                            for i, item in ipairs(obj.Value) do
                                if item == v then table.remove(obj.Value, i); found = true; break end
                            end
                            if not found then table.insert(obj.Value, v) end
                            updateTrigger()
                            EZ_SafeUserCall(cb, EZ_Copy(obj.Value))
                            if obj.Flag and EZ_Window.AutoSave then
                                EZ_Window.ConfigData[id] = { type = "multi", value = EZ_Copy(obj.Value) }
                                EZ_Window:_ScheduleSave(EZ_Window.CurrentConfig)
                            end
                        else
                            obj:Set(v, false)
                        end
                    end,
                }
                function obj:Set(v, silent)
                    if multi then
                        obj.Value = type(v) == "table" and EZ_Copy(v) or {}
                    else
                        obj.Value = v
                    end
                    updateTrigger()
                    if EZ_DropdownCurrent == entry and entry.refreshTheme then entry.refreshTheme() end
                    if not silent then
                        EZ_SafeUserCall(cb, multi and EZ_Copy(obj.Value) or obj.Value)
                        if obj.Flag and EZ_Window.AutoSave then
                            EZ_Window.ConfigData[id] = { type = multi and "multi" or "dropdown", value = multi and EZ_Copy(obj.Value) or obj.Value }
                            EZ_Window:_ScheduleSave(EZ_Window.CurrentConfig)
                        end
                    end
                end
                function obj:SetValues(newValues)
                    values = type(newValues) == "table" and newValues or {}
                    if EZ_DropdownCurrent == entry then EZ_CloseDropdown() end
                end
                obj.getValues = function() return values end
                trigger.Activated:Connect(function() EZ_OpenDropdown(entry) end)
                EZ_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddInput(a, b)
                local page = elementParent
                local o = EZ_Normalize(a, b)
                EZ_ValidateFlag(o.Flag)
                local cb = o.Callback or function() end
                local id = o.Flag or o.Id or o.Title or "input_" .. os.clock()
                local obj = { Value = o.Default or "", Id = id, Flag = o.Flag, Type = "input", Default = o.Default or "" }
                local row = EZ_NewRow(page, EZ_Visual.RowHeight, obj)
                local titleLabel, descriptionLabel = EZ_RowTitle(row, o.Title or "Input", o.Description, 200, obj)
                local box = Instance.new("TextBox")
                box.Size = UDim2.fromOffset(170, 28)
                box.Position = UDim2.new(1, -184, 0.5, -14)
                box.BackgroundColor3 = EZ_Theme.Background
                box.BorderSizePixel = 0
                box.Text = obj.Value
                box.Font = EZ_Brand.FontMono
                box.TextSize = 12
                box.TextColor3 = EZ_Theme.Text
                box.PlaceholderText = EZ_TranslateText(o.Placeholder or "...")
                box.PlaceholderColor3 = EZ_Theme.TextDim
                box.TextXAlignment = Enum.TextXAlignment.Left
                box.ClearTextOnFocus = false
                box.Parent = row
                EZ_BindText(box, "PlaceholderText", o.Placeholder or "...", row)
                EZ_ResponsiveRow(data, row, titleLabel, descriptionLabel, box)
                local bst = EZ_AddStroke(box, EZ_Theme.Border)
                EZ_AddRadius(box, "Theme")
                EZ_RegTrans(box)
                EZ_Paint(function()
                    box.BackgroundColor3 = EZ_Theme.Background
                    box.TextColor3 = EZ_Theme.Text
                    box.PlaceholderColor3 = EZ_Theme.TextDim
                    if UserInputService:GetFocusedTextBox() == box then bst.Color = EZ_Theme.Accent end
                end, obj)
                local bpad = Instance.new("UIPadding")
                bpad.PaddingLeft = UDim.new(0, 10); bpad.PaddingRight = UDim.new(0, 10); bpad.Parent = box
                EZ_Connect(box, box.Focused, function() bst.Color = EZ_Theme.Accent end)
                EZ_Connect(box, box.FocusLost, function()
                    bst.Color = EZ_Theme.Border
                    obj:Set(box.Text, false)
                end)
                function obj:Set(t, silent)
                    obj.Value = t or ""
                    box.Text = obj.Value
                    if not silent then
                        EZ_SafeUserCall(cb, obj.Value)
                        if obj.Flag and EZ_Window.AutoSave then
                            EZ_Window.ConfigData[id] = { type = "input", value = t }
                            EZ_Window:_ScheduleSave(EZ_Window.CurrentConfig)
                        end
                    end
                end
                obj._box = box
                EZ_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddTextArea(a, b)
                local page = elementParent
                local o = EZ_Normalize(a, b)
                EZ_ValidateFlag(o.Flag)
                local cb = o.Callback or function() end
                local id = o.Flag or o.Id or o.Title or "textarea_" .. os.clock()
                local obj = { Value = o.Default or "", Id = id, Flag = o.Flag, Type = "textarea", Default = o.Default or "" }
                local row = Instance.new("Frame")
                row.Size = UDim2.new(1, 0, 0, 116)
                row.BackgroundTransparency = 1
                row.BorderSizePixel = 0
                EZ_LayoutChild(page, row)
                local tl = Instance.new("TextLabel")
                tl.Position = UDim2.fromOffset(14, 11)
                tl.Size = UDim2.new(1, -24, 0, 16)
                tl.BackgroundTransparency = 1
                tl.Text = EZ_TranslateText(o.Title or "Text Area")
                obj._titleLabel = tl
                tl.Font = EZ_Brand.FontMedium; tl.TextSize = EZ_Visual.ControlText; tl.TextColor3 = EZ_Theme.Text
                tl.TextXAlignment = Enum.TextXAlignment.Left
                tl.Parent = row
                EZ_BindText(tl, "Text", o.Title or "Text Area", row, function(translated)
                    EZ_SetSearchText(row, translated, EZ_TranslateText(o.Description), o.Title or "Text Area", o.Description)
                end)
                EZ_Paint(function() tl.TextColor3 = EZ_Theme.Text end, obj)
                local box = Instance.new("TextBox")
                box.Size = UDim2.new(1, -28, 0, 76)
                box.Position = UDim2.fromOffset(14, 34)
                box.BackgroundColor3 = EZ_Theme.Background
                box.BorderSizePixel = 0
                box.Text = obj.Value
                box.Font = EZ_Brand.FontMono; box.TextSize = 12; box.TextColor3 = EZ_Theme.Text
                box.PlaceholderText = EZ_TranslateText(o.Placeholder or "...")
                box.PlaceholderColor3 = EZ_Theme.TextDim
                box.TextXAlignment = Enum.TextXAlignment.Left
                box.TextYAlignment = Enum.TextYAlignment.Top
                box.TextWrapped = true
                box.ClearTextOnFocus = false
                box.MultiLine = true
                box.Parent = row
                EZ_BindText(box, "PlaceholderText", o.Placeholder or "...", row)
                local bst = EZ_AddStroke(box, EZ_Theme.Border)
                EZ_AddRadius(box, "Theme")
                EZ_RegTrans(box)
                EZ_Paint(function()
                    box.BackgroundColor3 = EZ_Theme.Background
                    box.TextColor3 = EZ_Theme.Text
                    box.PlaceholderColor3 = EZ_Theme.TextDim
                    if UserInputService:GetFocusedTextBox() == box then bst.Color = EZ_Theme.Accent end
                end, obj)
                local bpad = Instance.new("UIPadding")
                bpad.PaddingLeft = UDim.new(0, 10); bpad.PaddingRight = UDim.new(0, 10)
                bpad.PaddingTop = UDim.new(0, 8); bpad.PaddingBottom = UDim.new(0, 8); bpad.Parent = box
                EZ_Connect(box, box.Focused, function() bst.Color = EZ_Theme.Accent end)
                EZ_Connect(box, box.FocusLost, function()
                    bst.Color = EZ_Theme.Border
                    obj:Set(box.Text, false)
                end)
                function obj:Set(t, silent)
                    obj.Value = t or ""
                    box.Text = obj.Value
                    if not silent then
                        EZ_SafeUserCall(cb, obj.Value)
                        if obj.Flag and EZ_Window.AutoSave then
                            EZ_Window.ConfigData[id] = { type = "textarea", value = t }
                            EZ_Window:_ScheduleSave(EZ_Window.CurrentConfig)
                        end
                    end
                end
                obj._box = box
                EZ_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddProgressBar(a, b)
                local page = elementParent
                local o = EZ_Normalize(a, b)
                local obj = { Value = o.Default or 0 }
                local row = EZ_NewRow(page, 50, obj)
                local tl = Instance.new("TextLabel")
                tl.Position = UDim2.fromOffset(14, 11)
                tl.Size = UDim2.new(0.7, -22, 0, 16)
                tl.BackgroundTransparency = 1
                tl.Text = EZ_TranslateText(o.Title or "Progress")
                obj._titleLabel = tl
                tl.Font = EZ_Brand.FontMedium; tl.TextSize = EZ_Visual.ControlText; tl.TextColor3 = EZ_Theme.Text
                tl.TextXAlignment = Enum.TextXAlignment.Left
                tl.TextTruncate = Enum.TextTruncate.AtEnd
                tl.Parent = row
                EZ_BindText(tl, "Text", o.Title or "Progress", row, function(translated)
                    EZ_SetSearchText(row, translated, EZ_TranslateText(o.Description), o.Title or "Progress", o.Description)
                end)
                EZ_Paint(function() tl.TextColor3 = EZ_Theme.Text end, obj)
                local vl = Instance.new("TextLabel")
                vl.AnchorPoint = Vector2.new(1, 0)
                vl.Position = UDim2.new(1, -14, 0, 8)
                vl.Size = UDim2.fromOffset(52, 20)
                vl.BackgroundColor3 = EZ_Theme.Background
                vl.BackgroundTransparency = 0
                vl.Font = EZ_Brand.FontMono; vl.TextSize = 11; vl.TextColor3 = EZ_Theme.Accent
                vl.TextXAlignment = Enum.TextXAlignment.Center
                vl.TextTruncate = Enum.TextTruncate.AtEnd
                vl.Text = tostring(obj.Value) .. "%"
                vl.Parent = row
                EZ_AddRadius(vl, 6)
                EZ_AddStroke(vl, EZ_Theme.Border, 1, obj)
                EZ_Paint(function()
                    vl.BackgroundColor3 = EZ_Theme.Background
                    vl.TextColor3 = EZ_Theme.Accent
                end, obj)
                local track = Instance.new("Frame")
                track.Position = UDim2.fromOffset(14, 34)
                track.Size = UDim2.new(1, -28, 0, 8)
                track.BackgroundColor3 = EZ_Theme.Background
                track.BorderSizePixel = 0
                track.Parent = row
                EZ_AddRadius(track, 4)
                EZ_AddStroke(track, EZ_Theme.Border, 1, obj)
                local fill = Instance.new("Frame")
                fill.Size = UDim2.new(obj.Value / 100, 0, 1, 0)
                fill.BackgroundColor3 = EZ_Theme.Accent
                fill.BorderSizePixel = 0
                fill.Parent = track
                EZ_AddRadius(fill, 4)
                local fillGrad = Instance.new("UIGradient")
                fillGrad.Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(205, 212, 225))
                fillGrad.Parent = fill
                EZ_Paint(function()
                    track.BackgroundColor3 = EZ_Theme.Background
                    fill.BackgroundColor3 = EZ_Theme.Accent
                end, obj)
                function obj:Set(val)
                    obj.Value = EZ_Clamp(val, 0, 100)
                    EZ_Animate(fill, TweenInfo.new(0.2, Enum.EasingStyle.Quint), { Size = UDim2.new(obj.Value / 100, 0, 1, 0) }):Play()
                    vl.Text = tostring(obj.Value) .. "%"
                end
                obj._row = row
                return obj
            end

            function tab:AddColorPicker(a, b)
                local page = elementParent
                local o = EZ_Normalize(a, b)
                EZ_ValidateFlag(o.Flag)
                local cb = o.Callback or function() end
                local id = o.Flag or o.Id or o.Title or "color_" .. os.clock()
                local def = o.Default or Color3.fromRGB(255, 255, 255)
                local obj = { Value = def, Id = id, Flag = o.Flag, Type = "color", Default = def }

                local h, s, v = def:ToHSV()

                local ROW_H = EZ_Visual.RowHeight
                local BODY_H = 184

                local row = EZ_NewRow(page, ROW_H, obj)

                local header = Instance.new("TextButton")
                header.Text = ""
                header.AutoButtonColor = false
                header.Name = "Header"
                header.Size = UDim2.new(1, 0, 0, ROW_H)
                header.Position = UDim2.fromOffset(0, 0)
                header.BackgroundTransparency = 1
                header.Parent = row

                local lbl = Instance.new("TextLabel")
                lbl.Position = UDim2.fromOffset(14, 0)
                lbl.Size = UDim2.new(1, -80, 1, 0)
                lbl.BackgroundTransparency = 1
                lbl.Text = EZ_TranslateText(o.Title or "Color")
                obj._titleLabel = lbl
                lbl.Font = EZ_Brand.FontMedium
                lbl.TextSize = EZ_Visual.ControlText
                lbl.TextColor3 = EZ_Theme.Text
                lbl.TextXAlignment = Enum.TextXAlignment.Left
                lbl.Parent = header
                EZ_BindText(lbl, "Text", o.Title or "Color", row, function(translated)
                    EZ_SetSearchText(row, translated, EZ_TranslateText(o.Description), o.Title or "Color", o.Description)
                end)
                EZ_Paint(function() lbl.TextColor3 = EZ_Theme.Text end, obj)

                local swatch = Instance.new("Frame")
                swatch.AnchorPoint = Vector2.new(1, 0.5)
                swatch.Size = UDim2.fromOffset(36, 22)
                swatch.Position = UDim2.new(1, -46, 0.5, 0)
                swatch.BackgroundColor3 = def
                swatch.BorderSizePixel = 0
                swatch.Parent = header
                EZ_AddStroke(swatch, EZ_Theme.BorderHover, 1, obj)
                EZ_AddRadius(swatch, 6)

                local chev = EZ_CreateIcon(header, "chevron-down", 14)
                if chev then
                    chev.AnchorPoint = Vector2.new(1, 0.5)
                    chev.Position = UDim2.new(1, -14, 0.5, 0)
                    chev.ImageColor3 = EZ_Theme.TextDim
                end
                EZ_Paint(function()
                    if chev and chev:IsA("ImageLabel") then chev.ImageColor3 = EZ_Theme.TextDim end
                end, obj)

                local panel = Instance.new("Frame")
                panel.Position = UDim2.fromOffset(1, ROW_H)
                panel.Size = UDim2.new(1, -2, 0, 0)
                panel.BackgroundColor3 = EZ_Theme.Background
                panel.BorderSizePixel = 0
                panel.ClipsDescendants = true
                panel.Parent = row
                EZ_RegTrans(panel)
                EZ_Paint(function() panel.BackgroundColor3 = EZ_Theme.Background end, obj)

                local canvasBg = Instance.new("Frame")
                canvasBg.Position = UDim2.fromOffset(12, 12)
                canvasBg.Size = UDim2.new(1, -60, 0, 120)
                canvasBg.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                canvasBg.BorderSizePixel = 0
                canvasBg.Parent = panel
                EZ_AddRadius(canvasBg, 6)
                EZ_AddStroke(canvasBg, EZ_Theme.Border, 1)
                EZ_Paint(function()
                    canvasBg.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                end, obj)

                local whiteGrad = Instance.new("Frame")
                whiteGrad.Size = UDim2.new(1, 0, 1, 0)
                whiteGrad.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                whiteGrad.BorderSizePixel = 0
                whiteGrad.Parent = canvasBg
                EZ_AddRadius(whiteGrad, 6)
                local wg = Instance.new("UIGradient")
                wg.Color = ColorSequence.new(Color3.new(1, 1, 1))
                wg.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0),
                    NumberSequenceKeypoint.new(1, 1),
                })
                wg.Parent = whiteGrad

                local blackGrad = Instance.new("Frame")
                blackGrad.Size = UDim2.new(1, 0, 1, 0)
                blackGrad.BackgroundColor3 = Color3.new(0, 0, 0)
                blackGrad.BorderSizePixel = 0
                blackGrad.Parent = canvasBg
                EZ_AddRadius(blackGrad, 6)
                local bg2 = Instance.new("UIGradient")
                bg2.Rotation = 90
                bg2.Color = ColorSequence.new(Color3.new(0, 0, 0))
                bg2.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(1, 0),
                })
                bg2.Parent = blackGrad

                local svCursor = Instance.new("Frame")
                svCursor.AnchorPoint = Vector2.new(0.5, 0.5)
                svCursor.Position = UDim2.new(s, 0, 1 - v, 0)
                svCursor.Size = UDim2.fromOffset(12, 12)
                svCursor.BackgroundColor3 = Color3.new(1, 1, 1)
                svCursor.BorderSizePixel = 0
                svCursor.ZIndex = 5
                svCursor.Parent = canvasBg
                EZ_AddRadius(svCursor, 6)
                EZ_AddStroke(svCursor, Color3.new(0, 0, 0), 2)

                local hueBar = Instance.new("Frame")
                hueBar.Position = UDim2.new(1, -40, 0, 12)
                hueBar.Size = UDim2.fromOffset(20, 120)
                hueBar.BackgroundColor3 = Color3.new(1, 1, 1)
                hueBar.BorderSizePixel = 0
                hueBar.Parent = panel
                EZ_AddRadius(hueBar, 6)
                EZ_AddStroke(hueBar, EZ_Theme.Border, 1)

                local hueGrad = Instance.new("UIGradient")
                hueGrad.Rotation = 90
                hueGrad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255, 0, 0)),
                    ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                    ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                    ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0, 255, 255)),
                    ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                    ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
                    ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255, 0, 0)),
                })
                hueGrad.Parent = hueBar

                local hueCursor = Instance.new("Frame")
                hueCursor.AnchorPoint = Vector2.new(0.5, 0.5)
                hueCursor.Position = UDim2.new(0.5, 0, h, 0)
                hueCursor.Size = UDim2.new(1, 4, 0, 4)
                hueCursor.BackgroundColor3 = Color3.new(1, 1, 1)
                hueCursor.BorderSizePixel = 0
                hueCursor.ZIndex = 5
                hueCursor.Parent = hueBar
                EZ_AddRadius(hueCursor, 2)
                EZ_AddStroke(hueCursor, Color3.new(0, 0, 0), 2)

                local bottomRow = Instance.new("Frame")
                bottomRow.Position = UDim2.fromOffset(12, 144)
                bottomRow.Size = UDim2.new(1, -24, 0, 28)
                bottomRow.BackgroundTransparency = 1
                bottomRow.Parent = panel

                local preview = Instance.new("Frame")
                preview.Size = UDim2.new(0, 28, 1, 0)
                preview.BackgroundColor3 = def
                preview.BorderSizePixel = 0
                preview.Parent = bottomRow
                EZ_AddRadius(preview, 6)
                EZ_AddStroke(preview, EZ_Theme.Border, 1)

                local hexBox = Instance.new("TextBox")
                hexBox.Position = UDim2.fromOffset(36, 0)
                hexBox.Size = UDim2.new(1, -36, 1, 0)
                hexBox.BackgroundColor3 = EZ_Theme.Card
                hexBox.BorderSizePixel = 0
                hexBox.Text = string.format("#%02X%02X%02X",
                    math.floor(def.R * 255 + 0.5),
                    math.floor(def.G * 255 + 0.5),
                    math.floor(def.B * 255 + 0.5))
                hexBox.Font = EZ_Brand.FontMono
                hexBox.TextSize = 13
                hexBox.TextColor3 = EZ_Theme.Text
                hexBox.TextXAlignment = Enum.TextXAlignment.Center
                hexBox.ClearTextOnFocus = false
                hexBox.Parent = bottomRow
                EZ_AddRadius(hexBox, 6)
                EZ_AddStroke(hexBox, EZ_Theme.Border, 1)
                EZ_Paint(function()
                    hexBox.BackgroundColor3 = EZ_Theme.Card
                    hexBox.TextColor3 = EZ_Theme.Text
                end, obj)

                local updateScheduled = false
                local colorGeneration = 0
                local function refreshUI()
                    local col = Color3.fromHSV(h, s, v)
                    obj.Value = col
                    swatch.BackgroundColor3 = col
                    preview.BackgroundColor3 = col
                    canvasBg.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                    svCursor.Position = UDim2.new(s, 0, 1 - v, 0)
                    hueCursor.Position = UDim2.new(0.5, 0, h, 0)
                    if not hexBox:IsFocused() then
                        hexBox.Text = string.format("#%02X%02X%02X",
                            math.floor(col.R * 255 + 0.5),
                            math.floor(col.G * 255 + 0.5),
                            math.floor(col.B * 255 + 0.5))
                    end
                end

                local function fire()
                    if updateScheduled then return end
                    updateScheduled = true
                    local generation = colorGeneration
                    local function flush(detachedCallback)
                        if not updateScheduled or generation ~= colorGeneration then return end
                        updateScheduled = false
                        if EZ_Window._pendingColorUpdates[obj] == flush then EZ_Window._pendingColorUpdates[obj] = nil end
                        if EZ_Destroyed or not row.Parent then return end
                        local col, saveName, revision = obj.Value, nil, EZ_Window._configRevision
                        local function scheduleColorSave()
                            if not obj.Flag or not EZ_Window.AutoSave then return false end
                            local current = obj.Value
                            EZ_Window.ConfigData[id] = {
                                type = "color",
                                value = {
                                    math.floor(current.R * 255 + 0.5),
                                    math.floor(current.G * 255 + 0.5),
                                    math.floor(current.B * 255 + 0.5),
                                }
                            }
                            return EZ_Window:_ScheduleSave(EZ_Window.CurrentConfig)
                        end
                        local originalName = EZ_Window.CurrentConfig
                        if scheduleColorSave() then saveName = originalName end
                        local function notifyColor()
                            EZ_SafeUserCall(cb, col)


                            if saveName and not EZ_Destroyed and row.Parent and EZ_Window.CurrentConfig == saveName and EZ_Window._configRevision == revision then
                                scheduleColorSave()
                            end
                        end


                        if detachedCallback then task.spawn(notifyColor) else notifyColor() end
                    end
                    EZ_Window._pendingColorUpdates[obj] = flush
                    task.delay(0.06, flush)
                end

                local function svFromPtr(x, y)
                    local ap = canvasBg.AbsolutePosition
                    local sz = canvasBg.AbsoluteSize
                    s = math.clamp((x - ap.X) / sz.X, 0, 1)
                    v = 1 - math.clamp((y - ap.Y) / sz.Y, 0, 1)
                    refreshUI()
                    fire()
                end

                local function hueFromPtr(y)
                    local ap = hueBar.AbsolutePosition
                    local sz = hueBar.AbsoluteSize
                    h = math.clamp((y - ap.Y) / sz.Y, 0, 1)
                    refreshUI()
                    fire()
                end

                local svCap = Instance.new("TextButton")
                svCap.BackgroundTransparency = 1
                svCap.Size = UDim2.new(1, 0, 1, 0)
                svCap.Text = ""
                svCap.AutoButtonColor = false
                svCap.ZIndex = 4
                svCap.Parent = canvasBg

                svCap.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        svFromPtr(i.Position.X, i.Position.Y)
                        EZ_StartPointer(i, function(event) svFromPtr(event.Position.X, event.Position.Y) end)
                    end
                end)

                local hueCap = Instance.new("TextButton")
                hueCap.BackgroundTransparency = 1
                hueCap.Size = UDim2.new(1, 0, 1, 0)
                hueCap.Text = ""
                hueCap.AutoButtonColor = false
                hueCap.ZIndex = 4
                hueCap.Parent = hueBar

                hueCap.InputBegan:Connect(function(i)
                    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                        hueFromPtr(i.Position.Y)
                        EZ_StartPointer(i, function(event) hueFromPtr(event.Position.Y) end)
                    end
                end)

                hexBox.FocusLost:Connect(function(enter)
                    if not enter then refreshUI(); return end
                    local hex = hexBox.Text:match("^#?(%x%x%x%x%x%x)$")
                    if hex then
                        local r = tonumber(hex:sub(1, 2), 16)
                        local g = tonumber(hex:sub(3, 4), 16)
                        local bl = tonumber(hex:sub(5, 6), 16)
                        local col = Color3.fromRGB(r, g, bl)
                        h, s, v = col:ToHSV()
                        refreshUI()
                        fire()
                    else
                        refreshUI()
                    end
                end)

                local function setOpen(state)
                    if state then
                        EZ_Animate(row, EZ_Ease.Med, {
                            Size = UDim2.new(1, 0, 0, ROW_H + BODY_H)
                        }):Play()
                        EZ_Animate(panel, EZ_Ease.Med, {
                            Size = UDim2.new(1, -2, 0, BODY_H)
                        }):Play()
                        if chev then
                            EZ_Animate(chev, EZ_Ease.Med, { Rotation = 180 }):Play()
                        end
                    else
                        EZ_Animate(row, EZ_Ease.Med, {
                            Size = UDim2.new(1, 0, 0, ROW_H)
                        }):Play()
                        EZ_Animate(panel, EZ_Ease.Med, {
                            Size = UDim2.new(1, -2, 0, 0)
                        }):Play()
                        if chev then
                            EZ_Animate(chev, EZ_Ease.Med, { Rotation = 0 }):Play()
                        end
                    end
                end

                header.Activated:Connect(function()
                    setOpen(row.Size.Y.Offset <= ROW_H)
                end)

                refreshUI()

                function obj:Set(color, silent)
                    colorGeneration = colorGeneration + 1
                    updateScheduled = false
                    EZ_Window._pendingColorUpdates[obj] = nil
                    color = color or Color3.new(1, 1, 1)
                    h, s, v = color:ToHSV()
                    refreshUI()
                    if not silent then
                        if EZ_Window._applying then EZ_SafeUserCall(cb, obj.Value) else fire() end
                    end
                end
                function obj:Get()
                    return obj.Value
                end

                EZ_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            function tab:AddKeybind(a, b)
                local page = elementParent
                local o = EZ_Normalize(a, b)
                EZ_ValidateFlag(o.Flag)
                local onTriggered = o.OnTriggered or o.Callback or function() end
                local onChanged = o.OnChanged or function() end
                local id = o.Flag or o.Id or o.Title or "keybind_" .. os.clock()
                local defaultKey = o.Default or Enum.KeyCode.RightShift
                local defaultMods = type(o.DefaultMods) == "string" and o.DefaultMods or ""
                local obj = { Value = defaultKey, Id = id, Flag = o.Flag, Type = "keybind", Default = defaultKey, DefaultMods = defaultMods, Mods = defaultMods }
                local listening = false
                local pendingKey, pendingMods = nil, nil
                local row = EZ_NewRow(page, EZ_Visual.RowHeight, obj)
                local titleLabel, descriptionLabel = EZ_RowTitle(row, o.Title or "Keybind", o.Description, 130, obj)
                local kl = Instance.new("TextButton")
                kl.Position = UDim2.new(1, -110, 0.5, -14)
                kl.Size = UDim2.fromOffset(96, 28)
                kl.BackgroundColor3 = EZ_Theme.CardHover
                kl.BorderSizePixel = 0
                kl.ClipsDescendants = true
                kl.Text = obj.Value and (obj.Mods .. obj.Value.Name) or EZ_Locale.None
                kl.Font = EZ_Brand.FontMono
                kl.TextSize = 11
                kl.TextColor3 = EZ_Theme.Text
                kl.TextXAlignment = Enum.TextXAlignment.Center
                kl.TextTruncate = Enum.TextTruncate.AtEnd
                kl.AutoButtonColor = false
                kl.Parent = row
                local keycapBevel = Instance.new("Frame")
                keycapBevel.Name = "EZ_KeycapBevel"
                keycapBevel.AnchorPoint = Vector2.new(0, 1)
                keycapBevel.Position = UDim2.new(0, 0, 1, 0)
                keycapBevel.Size = UDim2.new(1, 0, 0, 2)
                keycapBevel.BackgroundColor3 = EZ_Theme.Background
                keycapBevel.BackgroundTransparency = 0.25
                keycapBevel.BorderSizePixel = 0
                keycapBevel.Active = false
                keycapBevel.Parent = kl
                local klst = EZ_AddStroke(kl, EZ_Theme.BorderHover, 1, obj)
                EZ_AddRadius(kl, 7)
                EZ_RegTrans(kl)
                EZ_Paint(function()
                    kl.BackgroundColor3 = EZ_Theme.CardHover
                    kl.TextColor3 = EZ_Theme.Text
                    keycapBevel.BackgroundColor3 = EZ_Theme.Background
                    if not listening then
                        klst.Color = EZ_Theme.BorderHover
                        if not obj.Value then kl.Text = EZ_Locale.None end
                    end
                end, obj)
                EZ_ResponsiveRow(data, row, titleLabel, descriptionLabel, kl)
                local function cancelCapture()
                    listening = false
                    pendingKey, pendingMods = nil, nil
                    if EZ_CapturingKeybind == obj then EZ_CapturingKeybind = nil end
                    kl.Text = obj.Value and (obj.Mods .. obj.Value.Name) or EZ_Locale.None
                    klst.Color = EZ_Theme.BorderHover
                end
                obj._cancelCapture = cancelCapture
                function obj:Set(key, silent, modifiers)
                    if type(modifiers) == "string" then obj.Mods = modifiers end
                    obj.Value = key
                    kl.Text = key and (obj.Mods .. key.Name) or EZ_Locale.None
                    if not silent then
                        EZ_SafeUserCall(onChanged, key, obj.Mods)
                        if obj.Flag and EZ_Window.AutoSave then
                            EZ_Window.ConfigData[id] = { type = "keybind", value = key and key.Name or nil, mods = obj.Mods }
                            EZ_Window:_ScheduleSave(EZ_Window.CurrentConfig)
                        end
                    end
                end
                obj._captureEnded = function(input)
                    if not listening or input.UserInputType ~= Enum.UserInputType.Keyboard or input.KeyCode ~= pendingKey then return end
                    local key, mods = pendingKey, pendingMods
                    cancelCapture()
                    obj:Set(key, false, mods)
                end
                EZ_RegisterKeybind(function(input, processed)
                    if EZ_LastCaptureInput == input then return end
                    if listening then
                        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
                        if input.KeyCode == Enum.KeyCode.Escape then
                            EZ_LastCaptureInput = input
                            task.defer(function() if EZ_LastCaptureInput == input then EZ_LastCaptureInput = nil end end)
                            cancelCapture()
                        elseif EZ_ModifierToken(input.KeyCode) then
                            pendingKey, pendingMods = input.KeyCode, EZ_CurrentModifiers(input.KeyCode)
                        elseif input.KeyCode ~= Enum.KeyCode.Unknown then
                            EZ_LastCaptureInput = input
                            task.defer(function() if EZ_LastCaptureInput == input then EZ_LastCaptureInput = nil end end)
                            local mods = EZ_CurrentModifiers(input.KeyCode)
                            cancelCapture()
                            obj:Set(input.KeyCode, false, mods)
                        end
                        return
                    end
                    if EZ_CapturingKeybind or processed then return end
                    if obj.Value and input.KeyCode == obj.Value and not UserInputService:GetFocusedTextBox() and EZ_CurrentModifiers(input.KeyCode) == obj.Mods then
                        EZ_SafeUserCall(onTriggered, obj.Value, obj.Mods)
                    end
                end)
                kl.MouseEnter:Connect(function() if not listening then klst.Color = EZ_Theme.BorderHover end end)
                kl.MouseLeave:Connect(function() if not listening then klst.Color = EZ_Theme.Border end end)
                kl.Activated:Connect(function()
                    if EZ_CapturingKeybind and EZ_CapturingKeybind._cancelCapture then EZ_CapturingKeybind._cancelCapture() end
                    EZ_CapturingKeybind = obj
                    listening = true
                    kl.Text = "..."
                    klst.Color = EZ_Theme.Accent
                end)
                EZ_Window:_RegisterElement(obj)
                obj._row = row
                return obj
            end

            tab.CreateSection = tab.AddSection
            tab.CreateBanner = tab.AddBanner
            tab.CreateDivider = tab.AddDivider
            tab.CreateParagraph = tab.AddParagraph
            tab.CreateLabel = tab.AddLabel
            tab.CreateToggle = tab.AddToggle
            tab.CreateButton = tab.AddButton
            tab.CreateSlider = tab.AddSlider
            tab.CreateRangeSlider = tab.AddRangeSlider
            tab.CreateDropdown = tab.AddDropdown
            tab.CreateInput = tab.AddInput
            tab.CreateTextArea = tab.AddTextArea
            tab.CreateProgressBar = tab.AddProgressBar
            tab.CreateColorPicker = tab.AddColorPicker
            tab.CreateKeybind = tab.AddKeybind

            return tab
        end

        EZ_Window.CreateTab = EZ_Window.AddTab

        function EZ_Window:SetTransparency(t)
            EZ_ApplyTransparency(t)
            if self._transparencySlider then self._transparencySlider:Set(EZ_GlobalTransparency * 100, true) end
        end

        function EZ_Window:SetMinimizeKey(key, modifiers)
            EZ_MinKey = key
            EZ_MinMods = type(modifiers) == "string" and modifiers or ""
            if self._minimizeKeyBind then self._minimizeKeyBind:Set(key, true, EZ_MinMods) end
        end

        function EZ_Window:_BuildConfigData()
            local data = EZ_Copy(self.ConfigData or {})
            data._meta = type(data._meta) == "table" and data._meta or {}
            local previousSize = data._meta.windowSize
            local previousSizeVersion = data._meta.windowSizeVersion
            data._meta.windowSize, data._meta.windowSizeVersion = nil, nil
            data._meta.theme = EZ_CurrentThemeName
            data._meta.language = EZ_CurrentLanguage
            data._meta.transparency = EZ_GlobalTransparency
            data._meta.autoSave = self.AutoSave
            data._meta.minimizeMode = self.MinimizeMode
            data._meta.sidebarCollapsed = true
            data._meta.minimizeKeyFormat = 2
            data._meta.uiScale = self.UIScale
            data._meta.reducedMotion = EZ_ReducedMotion
            data._meta.accent = { math.floor(EZ_Theme.Accent.R * 255 + 0.5), math.floor(EZ_Theme.Accent.G * 255 + 0.5), math.floor(EZ_Theme.Accent.B * 255 + 0.5) }
            data._meta.accentMode = EZ_AccentMode
            data._meta.searchScope = self:GetSearchScope()



            local ok, width, height = pcall(function()
                local size = (shrinkPhase and expandedSize) or (self.Frame and self.Frame.Size)
                if not size then return end
                local autoScale = self._layoutAutoScale or 1
                local width, height
                if self.Frame and self.Frame:GetAttribute("EZ_UserResized") then
                    width = tonumber(self.Frame:GetAttribute("EZ_DesiredWidth")) or size.X.Offset
                    height = tonumber(self.Frame:GetAttribute("EZ_DesiredHeight")) or size.Y.Offset
                else
                    local base = EZ_BaseLogicalSize(EZ_BaseSize, autoScale)
                    width, height = base.X, base.Y
                end
                return math.floor(width * autoScale + 0.5), math.floor(height * autoScale + 0.5)
            end)
            if ok and width ~= nil and height ~= nil then
                self._lastConfigWindowSize = { width, height }
                self._lastConfigWindowSizeVersion = 2
                self._warnedWindowSize = false
                data._meta.windowSize = { width, height }
                data._meta.windowSizeVersion = 2
            else
                local last = self._lastConfigWindowSize or previousSize
                if type(last) == "table" then
                    data._meta.windowSize = EZ_Copy(last)
                    data._meta.windowSizeVersion = self._lastConfigWindowSize and self._lastConfigWindowSizeVersion or previousSizeVersion
                end
                if not ok and not self._warnedWindowSize then
                    self._warnedWindowSize = true
                    warn("[Eazy UI] Window size unavailable; keeping the last known size when possible.")
                end
            end
            for _, el in ipairs(self.Elements) do
                if el.Type == "color" then
                    data[el.Id] = { type = "color", value = { math.floor(el.Value.R * 255 + 0.5), math.floor(el.Value.G * 255 + 0.5), math.floor(el.Value.B * 255 + 0.5) } }
                elseif el.Type == "keybind" then
                    data[el.Id] = { type = "keybind", value = el.Value and el.Value.Name or nil, mods = el.Mods }
                elseif el.Type == "multi" then
                    data[el.Id] = { type = "multi", value = EZ_Copy(el.Value) }
                elseif el.Type == "range" then
                    data[el.Id] = { type = "range", value = { el.MinValue, el.MaxValue } }
                else
                    data[el.Id] = { type = el.Type, value = el.Value }
                end
            end
            return data
        end

        function EZ_Window:_FlushPendingColorUpdates(sharedCounts)


            local counts = self._colorFlushCounts
            if not counts then
                counts = sharedCounts or {}
                self._colorFlushCounts, self._colorFlushDepth = counts, 0
            end
            local flushed = 0
            self._colorFlushDepth = self._colorFlushDepth + 1
            while not EZ_Destroyed do
                local selected, flush
                for obj, callback in pairs(self._pendingColorUpdates) do
                    if (counts[obj] or 0) < 32 then selected, flush = obj, callback; break end
                end
                if not selected then break end
                counts[selected] = (counts[selected] or 0) + 1
                flushed = flushed + 1
                EZ_SafeCall(flush, true)
            end
            if flushed > 0 and next(self._pendingColorUpdates) and not EZ_Destroyed then
                warn("[Eazy UI] Color callbacks kept scheduling updates while flushing.")

                for obj in pairs(self._pendingColorUpdates) do
                    if obj.Flag and self.AutoSave then self:_ScheduleSave(self.CurrentConfig); break end
                end
            end
            self._colorFlushDepth = self._colorFlushDepth - 1
            if self._colorFlushDepth == 0 then
                self._colorFlushCounts, self._colorFlushDepth = nil, nil
            end
            return flushed
        end

        function EZ_Window:_CancelPendingSave(name)
            local pending = self._pendingSaves[name]
            if pending and pending.timer then pcall(task.cancel, pending.timer) end
            self._pendingSaves[name] = nil
        end

        function EZ_Window:_ScheduleSave(configName)
            if self._applying or EZ_Destroyed or not self.AutoSave then return false end
            configName = configName or self.CurrentConfig
            if not EZ_ValidConfigName(configName) then return false, "Invalid config name" end


            local built, data = pcall(self._BuildConfigData, self)
            if not built then
                warn("[Eazy UI] Could not prepare auto-save; previous snapshot retained: " .. tostring(data))
                return false, tostring(data)
            end
            local pending = { data = data }
            local scheduled, timer = pcall(task.delay, 1, function()
                if EZ_Destroyed or self._pendingSaves[configName] ~= pending then return end
                local ok, err = EZ_SaveConfig(EZ_ConfigId, configName, pending.data)
                pending.timer = nil
                if ok and self._pendingSaves[configName] == pending then
                    self._pendingSaves[configName] = nil
                elseif not ok then
                    warn("[Eazy UI] Auto-save failed; pending snapshot retained: " .. tostring(err))
                end
            end)
            if not scheduled then
                warn("[Eazy UI] Could not schedule auto-save; previous snapshot retained: " .. tostring(timer))
                return false, tostring(timer)
            end
            pending.timer = timer
            self:_CancelPendingSave(configName)
            self._pendingSaves[configName] = pending
            return true
        end

        function EZ_Window:_RefreshPendingCurrentSnapshot()
            if self._applying or EZ_Destroyed then return true end
            local configName = self.CurrentConfig
            local pending = self._pendingSaves[configName]
            if not pending then return true end
            local ok, data = pcall(self._BuildConfigData, self)
            if not ok then return false, tostring(data) end
            if self._pendingSaves[configName] == pending then pending.data = data end
            return true
        end

        function EZ_Window:_FlushSaveSnapshots()
            if EZ_Destroyed then return false, "Window was destroyed" end
            local names = {}
            for name in pairs(self._pendingSaves) do table.insert(names, name) end
            for _, name in ipairs(names) do
                local pending = self._pendingSaves[name]
                if pending then
                    local ok, err = EZ_SaveConfig(EZ_ConfigId, name, pending.data)
                    if not ok then return false, err end
                    if self._pendingSaves[name] == pending then self:_CancelPendingSave(name) end
                end
            end
            return true
        end

        function EZ_Window:FlushSaves()
            if EZ_Destroyed then return false, "Window was destroyed" end
            self:_FlushPendingColorUpdates()
            local refreshed, refreshErr = self:_RefreshPendingCurrentSnapshot()
            if not refreshed then return false, refreshErr end
            return self:_FlushSaveSnapshots()
        end

        function EZ_Window:SaveConfig(configName)
            if self._applying or EZ_Destroyed then return false, "Window is applying a config or destroyed" end
            configName = configName or self.CurrentConfig
            if not EZ_ValidConfigName(configName) then return false, "Invalid config name" end
            self:_FlushPendingColorUpdates()
            if self._applying or EZ_Destroyed then return false, "Window is applying a config or destroyed" end
            local built, data = pcall(self._BuildConfigData, self)
            if not built then return false, tostring(data) end
            local previousPending = self._pendingSaves[configName]
            local ok, err = EZ_SaveConfig(EZ_ConfigId, configName, data)
            if not ok then return false, err end
            if self._pendingSaves[configName] == previousPending then self:_CancelPendingSave(configName) end
            self._configRevision = self._configRevision + 1
            self.ConfigData = data
            self.CurrentConfig = configName
            if self._configDropdown then self._configDropdown:SetValues(EZ_ListConfigs(EZ_ConfigId)) end
            EZ_SyncConfigDropdown(configName)
            return true
        end

        function EZ_Window:LoadConfig(configName)
            if EZ_Destroyed then return false, "Window was destroyed" end
            configName = configName or self.CurrentConfig
            local flushed, flushErr = self:FlushSaves()
            if not flushed then return false, flushErr end
            local data, err = EZ_LoadConfig(EZ_ConfigId, configName)
            if not data then return false, err end
            self._configRevision = self._configRevision + 1
            self.CurrentConfig = configName
            self.ConfigData = EZ_Copy(data)
            self._lastConfigWindowSize = nil
            self._hasLoadedConfig = true
            self._applying = true
            local ok, result = pcall(EZ_ApplyConfigData, self.ConfigData, false)
            self._applying = false
            if not ok then return false, tostring(result) end
            EZ_SyncConfigDropdown(configName)
            return result
        end

        function EZ_Window:ResetConfig(configName)
            if EZ_Destroyed then return false, "Window was destroyed" end
            configName = configName or self.CurrentConfig
            if not EZ_ValidConfigName(configName) then return false, "Invalid config name" end
            self._configRevision = self._configRevision + 1
            self:_CancelPendingSave(configName)
            self.ConfigData = {}
            self.CurrentConfig = configName
            self._applying = true
            for _, el in ipairs(self.Elements) do
                if el.Default ~= nil or el.Type == "dropdown" then
                    if el.Type == "keybind" then el.Mods = el.DefaultMods or "" end
                    local default = (el.Type == "multi" or el.Type == "range") and EZ_Copy(el.Default) or el.Default
                    local ok, err = pcall(el.Set, el, default, false, el.Type == "slider" and true or nil)
                    if not ok then warn("[Eazy UI] Reset failed for " .. tostring(el.Id) .. ": " .. tostring(err)) end
                end
            end
            self._applying = false
            return self:SaveConfig(configName)
        end

        function EZ_Window:DeleteConfig(configName)
            if EZ_Destroyed then return false, "Window was destroyed" end
            configName = configName or self.CurrentConfig
            if not EZ_ValidConfigName(configName) then return false, "Invalid config name" end
            self:_FlushPendingColorUpdates()
            if EZ_Destroyed then return false, "Window was destroyed" end
            local ok, err = EZ_DeleteConfig(EZ_ConfigId, configName)
            if not ok then return false, err end
            self._configRevision = self._configRevision + 1
            self:_CancelPendingSave(configName)
            if self.CurrentConfig == configName then self.CurrentConfig = "default"; self.ConfigData = {} end
            if self._selectedConfig == configName then self._selectedConfig = nil end
            if self._configDropdown then self._configDropdown:SetValues(EZ_ListConfigs(EZ_ConfigId)); self._configDropdown:Set(nil, true) end
            if EZ_GetAutoloadName(EZ_ConfigId) == configName then
                local cleared, clearErr = EZ_SetAutoloadName(EZ_ConfigId, "default")
                if not cleared then return true, "Config deleted, but autoload could not be reset: " .. tostring(clearErr) end
            end
            return true
        end

        function EZ_Window:ListConfigs()
            if EZ_Destroyed then return {} end
            return EZ_ListConfigs(EZ_ConfigId)
        end

        function EZ_Window:BuildConfigSection(tab)
            if tab._ezConfigBuilt then return end
            tab._ezConfigBuilt = true
            local savedConfigsDropdown, themeDropdown, languageDropdown
            local confirmationOpen = false
            local function confirmAction(key, name, callback)
                if confirmationOpen then return end
                confirmationOpen = true
                local finished = false
                EZ:Notify({
                    _TitleKey = "Confirm", _ContentKey = key, _ContentArgs = { name }, Style = "Warning", Duration = 0,
                    Buttons = {
                        { _TitleKey = "Cancel", Title = EZ_Locale.Cancel },
                        { _TitleKey = "Confirm", Title = EZ_Locale.Confirm, Callback = function()
                            if finished or EZ_Destroyed then return end
                            finished = true
                            callback()
                        end },
                    },
                    OnClose = function() finished = true; confirmationOpen = false end,
                })
            end
            local function persistAppearance()
                if EZ_Window.AutoSave then EZ_Window:_ScheduleSave(EZ_Window.CurrentConfig) end
            end
            local function report(ok, successKey, err, argument)
                local args = ok and (argument ~= nil and { argument } or nil) or { tostring(err or "unknown error") }
                EZ:Notify({ Title = "Config", _ContentKey = ok and successKey or "ConfigFailed", _ContentArgs = args, _TranslateArg = not ok and 1 or nil, Style = ok and "Success" or "Error", Duration = 3 })
            end
            local function selected() return EZ_Window._selectedConfig or EZ_Window.CurrentConfig end
            local function localized(control, titleKey, descriptionKey, buttonKey)
                local function update()
                    if not control or not control._row or not control._row.Parent then return end
                    if control._isSection then
                        control:Set(EZ_Locale[titleKey])
                        EZ_SetSearchText(control._row, control._titleLabel.Text, "", EZ_DefaultLocale[titleKey], "")
                    else
                        if control._titleLabel then control._titleLabel.Text = EZ_Locale[titleKey] end
                        if control._descriptionLabel and descriptionKey then control._descriptionLabel.Text = EZ_Locale[descriptionKey] end
                        if control._buttonLabel and buttonKey then control._buttonLabel.Text = EZ_Locale[buttonKey] end
                        EZ_SetSearchText(control._row, EZ_Locale[titleKey], descriptionKey and EZ_Locale[descriptionKey] or "", EZ_DefaultLocale[titleKey], descriptionKey and EZ_DefaultLocale[descriptionKey] or "")
                    end
                end
                EZ_OnLocaleChange(update)
                update()
                return control
            end
            localized(tab:AddSection({ Title = EZ_Locale.Configuration }), "Configuration")
            EZ_Window._autoSaveToggle = localized(tab:AddToggle({
                Title = EZ_Locale.AutoSave, Description = EZ_Locale.AutoSaveDesc,
                Default = EZ_Window.AutoSave,
                Callback = function(value)
                    EZ_Window.AutoSave = value
                    if not EZ_Window._applying then
                        local ok, err = EZ_Window:SaveConfig(EZ_Window.CurrentConfig)
                        if not ok then report(false, "", err) end
                    end
                end,
            }), "AutoSave", "AutoSaveDesc")
            local configNameInput = localized(tab:AddInput({
                Title = EZ_Locale.ConfigName, Description = EZ_Locale.ConfigNameDesc,
                Placeholder = "default", Default = "",
            }), "ConfigName", "ConfigNameDesc")
            localized(tab:AddButton({
                Title = EZ_Locale.SaveConfig, Description = EZ_Locale.SaveConfigDesc, ButtonText = EZ_Locale.Save,
                Callback = function()
                    local name = configNameInput.Value ~= "" and configNameInput.Value or EZ_Window.CurrentConfig
                    local ok, err = EZ_Window:SaveConfig(name)
                    if ok then
                        if savedConfigsDropdown then savedConfigsDropdown:SetValues(EZ_Window:ListConfigs()) end
                        EZ_SyncConfigDropdown(name)
                        local autoloadOk, autoloadErr = EZ_SetAutoloadName(EZ_ConfigId, name)
                        if not autoloadOk then
                            EZ:Notify({ Title = "Config", _ContentKey = "ConfigSavedAutoloadFailed", _ContentArgs = { name, tostring(autoloadErr) }, _TranslateArg = 2, Style = "Warning", Duration = 4 })
                            return
                        end
                    end
                    report(ok, "ConfigSaved", err, name)
                end,
            }), "SaveConfig", "SaveConfigDesc", "Save")
            savedConfigsDropdown = localized(tab:AddDropdown({
                Title = EZ_Locale.SavedConfigs, Description = EZ_Locale.SavedConfigsDesc,
                Values = EZ_Window:ListConfigs(), Default = nil, TranslateValues = false,
                Callback = function(name) EZ_Window._selectedConfig = name end,
            }), "SavedConfigs", "SavedConfigsDesc")
            EZ_Window._configDropdown = savedConfigsDropdown
            if EZ_Window._pendingConfigSync then
                EZ_SyncConfigDropdown(EZ_Window._pendingConfigSync)
                EZ_Window._pendingConfigSync = nil
            end
            localized(tab:AddButton({
                Title = EZ_Locale.LoadConfig, Description = EZ_Locale.LoadConfigDesc, ButtonText = EZ_Locale.Load,
                Callback = function()
                    local name = selected()
                    local ok, err = EZ_Window:LoadConfig(name)
                    report(ok, "ConfigLoaded", err, name)
                end,
            }), "LoadConfig", "LoadConfigDesc", "Load")
            localized(tab:AddButton({
                Title = EZ_Locale.SetAutoload, Description = EZ_Locale.SetAutoloadDesc, ButtonText = EZ_Locale.Set,
                Callback = function()
                    local name = selected()
                    local data, loadErr = EZ_LoadConfig(EZ_ConfigId, name)
                    if not data then report(false, "", loadErr); return end
                    local ok, err = EZ_SetAutoloadName(EZ_ConfigId, name)
                    report(ok, "AutoloadSet", err, name)
                end,
            }), "SetAutoload", "SetAutoloadDesc", "Set")
            localized(tab:AddButton({
                Title = EZ_Locale.ClearAutoload, Description = EZ_Locale.ClearAutoloadDesc, ButtonText = EZ_Locale.Clear,
                Callback = function()
                    local ok, err = EZ_SetAutoloadName(EZ_ConfigId, "default")
                    report(ok, "AutoloadSet", err, "default")
                end,
            }), "ClearAutoload", "ClearAutoloadDesc", "Clear")
            localized(tab:AddButton({
                Title = EZ_Locale.DeleteConfig, Description = EZ_Locale.DeleteConfigDesc, ButtonText = EZ_Locale.Delete,
                Callback = function()
                    local name = selected()
                    confirmAction("ConfirmDelete", name, function()
                        local ok, err = EZ_Window:DeleteConfig(name)
                        if ok and err then
                            local prefix = "Config deleted, but autoload could not be reset: "
                            if err:sub(1, #prefix) == prefix then
                                EZ:Notify({ Title = "Config", _ContentKey = "ConfigDeletedAutoloadFailed", _ContentArgs = { err:sub(#prefix + 1) }, _TranslateArg = 1, Style = "Warning", Duration = 4 })
                            else
                                EZ:Notify({ Title = "Config", Content = err, Style = "Warning", Duration = 4 })
                            end
                        else
                            report(ok, "ConfigDeleted", err, name)
                        end
                    end)
                end,
            }), "DeleteConfig", "DeleteConfigDesc", "Delete")
            localized(tab:AddButton({
                Title = EZ_Locale.ResetDefaults, Description = EZ_Locale.ResetDefaultsDesc, ButtonText = EZ_Locale.Reset,
                Callback = function()
                    local name = EZ_Window.CurrentConfig
                    confirmAction("ConfirmReset", name, function()
                        local ok, err = EZ_Window:ResetConfig(name)
                        report(ok, "ConfigReset", err)
                    end)
                end,
            }), "ResetDefaults", "ResetDefaultsDesc", "Reset")
            localized(tab:AddSection({ Title = EZ_Locale.Appearance }), "Appearance")
            EZ_Window._minimizeKeyBind = localized(tab:AddKeybind({
                Title = EZ_Locale.MinimizeKey, Description = EZ_Locale.MinimizeKeyDesc,
                Flag = "_minimize_key", Default = EZ_MinKey, DefaultMods = EZ_MinMods,
                OnChanged = function(key, modifiers)
                    if key then
                        EZ_MinKey = key
                        EZ_MinMods = modifiers or ""
                        persistAppearance()
                        if not EZ_Window._applying then EZ:Notify({ _TitleKey = "MinimizeKey", _ContentKey = "KeyChanged", _ContentArgs = { key.Name }, Style = "Success", Duration = 2 }) end
                    end
                end,
            }), "MinimizeKey", "MinimizeKeyDesc")
            EZ_Window._minimizeModeDropdown = localized(tab:AddDropdown({
                Title = EZ_Locale.MinimizeMode, Description = EZ_Locale.MinimizeModeDesc,
                Values = { "Fade", "Shrink" }, Default = EZ_Window.MinimizeMode == "shrink" and "Shrink" or "Fade",
                Callback = function(mode) EZ_Window:SetMinimizeMode(mode:lower()); persistAppearance() end,
            }), "MinimizeMode", "MinimizeModeDesc")
            EZ_Window._transparencySlider = localized(tab:AddSlider({
                Title = EZ_Locale.Transparency, Description = EZ_Locale.TransparencyDesc,
                Min = 0, Max = 90, Default = math.floor(EZ_GlobalTransparency * 100), Step = 5,
                Callback = function(v) EZ_Window:SetTransparency(v / 100); persistAppearance() end,
            }), "Transparency", "TransparencyDesc")
            EZ_Window._scaleSlider = localized(tab:AddSlider({
                Title = EZ_Locale.Scale, Description = EZ_Locale.ScaleDesc,
                Min = 80, Max = 120, Default = EZ_Window.UIScale * 100, Step = 5,
                Callback = function(v) EZ_Window:SetScale(v / 100); persistAppearance() end,
            }), "Scale", "ScaleDesc")
            EZ_Window._motionToggle = localized(tab:AddToggle({
                Title = EZ_Locale.ReducedMotion, Description = EZ_Locale.ReducedMotionDesc, Default = EZ_ReducedMotion,
                Callback = function(enabled) EZ_Window:SetReducedMotion(enabled); persistAppearance() end,
            }), "ReducedMotion", "ReducedMotionDesc")
            themeDropdown = localized(tab:AddDropdown({
                Title = EZ_Locale.Theme, Description = EZ_Locale.ThemeDesc,
                Values = EZ:ListThemes(), Default = EZ_CurrentThemeName,
                Callback = function(theme)
                    EZ:SetTheme(theme)
                    persistAppearance()
                    EZ:Notify({ _TitleKey = "Theme", _ContentKey = "ThemeChanged", _ContentArgs = { theme }, Style = "Success", Duration = 2 })
                end,
            }), "Theme", "ThemeDesc")
            EZ_OnThemeChange(function(name)
                if themeDropdown and themeDropdown.Value ~= name then themeDropdown:Set(name, true) end
            end)
            table.insert(EZ_ThemeListListeners, function(names)
                if themeDropdown and themeDropdown._row and themeDropdown._row.Parent then themeDropdown:SetValues(names) end
            end)
            EZ_Window._themeDropdown = themeDropdown
            EZ_Window._accentPicker = localized(tab:AddColorPicker({
                Title = EZ_Locale.AccentColor, Description = EZ_Locale.AccentColorDesc, Default = EZ_Theme.Accent,
                Callback = function(color) EZ_Window:SetAccent(color); persistAppearance() end,
            }), "AccentColor", "AccentColorDesc")
            localized(tab:AddButton({
                Title = EZ_Locale.ResetAccent, Description = EZ_Locale.ResetAccentDesc, ButtonText = EZ_Locale.Reset,
                Callback = function()
                    local theme = EZ_Themes[EZ_CurrentThemeName] or EZ_Themes.Default
                    if not EZ_Destroyed then EZ_SetAccentColor(theme.Accent, true) end
                    persistAppearance()
                end,
            }), "ResetAccent", "ResetAccentDesc", "Reset")
            languageDropdown = localized(tab:AddDropdown({
                Title = EZ_Locale.Language, Description = EZ_Locale.LanguageDesc,
                Values = { "English", "Português (Brasil)", "Español" }, Default = EZ_LanguageNames[EZ_CurrentLanguage],
                Callback = function(name)
                    local code = EZ_LanguageCodes[name]
                    if code and EZ:SetLanguage(code) then persistAppearance() end
                end,
            }), "Language", "LanguageDesc")
            EZ_OnLocaleChange(function()
                if languageDropdown and languageDropdown.Value ~= EZ_LanguageNames[EZ_CurrentLanguage] then
                    languageDropdown:Set(EZ_LanguageNames[EZ_CurrentLanguage], true)
                end
            end)
            EZ_Window._languageDropdown = languageDropdown
        end

        EZ_Window.Frame = frame
        EZ_Window.Titlebar = titlebar
        EZ_Window.Sidebar = sidebar
        EZ_Window.Dock = sidebar
        EZ_Window.TabBar = tabsContainer
        EZ_Window.TabList = dockList
        EZ_Window.Content = content
        function EZ_Window:SetMinimized(state) setMinimized(state == true) end

        function EZ_Window:LoadAutoConfig()
            if EZ_Destroyed then return false, "Window was destroyed" end
            if not EZ_AutoLoad then return false, "AutoLoad is disabled" end
            if self._autoLoaded then return false, "AutoLoad already attempted" end
            self._autoLoaded = true
            local name = EZ_GetAutoloadName(EZ_ConfigId) or "default"
            local saved, err = EZ_LoadConfig(EZ_ConfigId, name)
            if not saved then return false, err end
            self._configRevision = self._configRevision + 1
            self.ConfigData = EZ_Copy(saved)
            self.CurrentConfig = name
            self._lastConfigWindowSize = nil
            self._hasLoadedConfig = true
            self._applying = true
            local ok, result = pcall(EZ_ApplyConfigData, self.ConfigData, true)
            self._applying = false
            if not ok then return false, tostring(result) end
            EZ_SyncConfigDropdown(name)
            EZ_Repaint()
            EZ_ApplyTransparency(EZ_GlobalTransparency)
            return result
        end

        if EZ_AutoLoad then EZ_Window:LoadAutoConfig() end

        return EZ_Window
    end

    return EZ_BuildWindow()
end

function EZ:Destroy()
    if EZ_DestroyState.complete then return true end
    if EZ_Destroying then return false, "Destruction is already in progress" end
    EZ_Destroying = true
    local ok, err = pcall(function()
        if not EZ_Destroyed then
            local focused = UserInputService:GetFocusedTextBox()
            if focused then
                for _, window in ipairs(EZ_Windows) do
                    for _, element in ipairs(window.Elements) do
                        if element._box == focused then
                            local text = focused.Text
                            if EZ_DestroyState.focused[element] ~= text then
                                local ok, err = pcall(element.Set, element, text, false)
                                if ok then
                                    EZ_DestroyState.focused[element] = text
                                else
                                    error("[Eazy UI] Could not commit focused text: " .. tostring(err), 0)
                                end
                            end
                        end
                    end
                end
            end


            local shutdownColorCounts = {}
            for _ = 1, 32 do
                local madeProgress = false
                for _, window in ipairs(EZ_Windows) do
                    if window._FlushPendingColorUpdates and next(window._pendingColorUpdates or {}) then
                        if window:_FlushPendingColorUpdates(shutdownColorCounts) > 0 then madeProgress = true end
                    end
                end
                if not madeProgress then break end
            end


            local failedWindows = {}
            for _ = 1, 32 do
                local madeProgress = false
                for _, window in ipairs(EZ_Windows) do
                    if window._FlushPendingColorUpdates and next(window._pendingColorUpdates or {}) then
                        if window:_FlushPendingColorUpdates(shutdownColorCounts) > 0 then madeProgress = true end
                    end
                end
                for _, window in ipairs(EZ_Windows) do
                    if window._FlushSaveSnapshots and not failedWindows[window] and next(window._pendingSaves or {}) then
                        madeProgress = true
                        if window._RefreshPendingCurrentSnapshot then
                            local refreshed, refreshErr = window:_RefreshPendingCurrentSnapshot()
                            if not refreshed then warn("[Eazy UI] Could not refresh save; flushing previous snapshot: " .. tostring(refreshErr)) end
                        end
                        local ok, err = window:_FlushSaveSnapshots()
                        if not ok then
                            failedWindows[window] = true
                            warn("[Eazy UI] Could not flush pending saves: " .. tostring(err))
                        end
                    end
                end
                if not madeProgress then break end
            end
            for _, window in ipairs(EZ_Windows) do
                if next(window._pendingColorUpdates or {}) then
                    warn("[Eazy UI] Color callbacks kept scheduling updates during destruction.")
                    for obj in pairs(window._pendingColorUpdates) do
                        if obj.Flag and window.AutoSave then window:_ScheduleSave(window.CurrentConfig); break end
                    end
                end
                if window._FlushSaveSnapshots and not failedWindows[window] and next(window._pendingSaves or {}) then
                    if window._RefreshPendingCurrentSnapshot then
                        local refreshed, refreshErr = window:_RefreshPendingCurrentSnapshot()
                        if not refreshed then warn("[Eazy UI] Could not refresh save; flushing previous snapshot: " .. tostring(refreshErr)) end
                    end
                    local ok, err = window:_FlushSaveSnapshots()
                    if not ok then warn("[Eazy UI] Could not flush pending saves: " .. tostring(err)) end
                end
                if not failedWindows[window] and next(window._pendingSaves or {}) then
                    warn("[Eazy UI] Some pending saves remained during destruction.")
                end
                for name in pairs(window._pendingSaves or {}) do window:_CancelPendingSave(name) end
            end
            EZ_CloseDropdown()
            EZ_Destroyed = true
        end
        EZ_CapturingKeybind = nil
        EZ_HoveredSlider = nil
        EZ_LastCaptureInput = nil
        EZ_Pointer.input, EZ_Pointer.move, EZ_Pointer.finish = nil, nil, nil
        table.clear(EZ_KeybindHandlers)
        EZ_LogoRequest = EZ_LogoRequest + 1
        EZ_LogoLoading = false
        EZ_CancelLogoTask()
        table.clear(EZ_LogoWatchers)
        if EZ_IconTask then pcall(function() task.cancel(EZ_IconTask) end); EZ_IconTask = nil end
        table.clear(EZ_IconWatchers)
        for connection in pairs(EZ_ServiceConnections) do
            if connection.Connected then connection:Disconnect() end
        end
        table.clear(EZ_ServiceConnections)
        table.clear(EZ_Notify.Queue)
        if not EZ_DestroyState.notifications then EZ_DestroyState.notifications = table.clone(EZ_Notify.Visible) end
        while #EZ_DestroyState.notifications > 0 do
            local entry = EZ_DestroyState.notifications[1]
            if entry.destroy then entry.destroy("Destroy") end
            table.remove(EZ_DestroyState.notifications, 1)
        end
        table.clear(EZ_Notify.Visible)
        table.clear(EZ_Windows)
        if not EZ_DestroyState.transient then
            EZ_DestroyState.transient = {}
            for gui in pairs(EZ_TransientGuis) do EZ_DestroyState.transient[gui] = true end
        end
        for gui in pairs(EZ_DestroyState.transient) do
            EZ_CloseTransientGui(gui)
            EZ_DestroyState.transient[gui] = nil
        end
        table.clear(EZ_TransientGuis)
        if not EZ_DestroyState.gui then
            EZ_Gui:Destroy()
            EZ_DestroyState.gui = true
        end
        if not EZ_DestroyState.notifyGui then
            EZ_Notify.Gui:Destroy()
            EZ_DestroyState.notifyGui = true
        end
        table.clear(EZ_Painters)
        table.clear(EZ_PaintersByElement)
        table.clear(EZ_TransSurf)
        table.clear(EZ_TransFactors)
        table.clear(EZ_StrokeSurf)
        for _, list in pairs(EZ_Connections) do
            for _, conn in ipairs(list) do
                if conn.Connected then conn:Disconnect() end
            end
        end
        table.clear(EZ_Connections)
        for conn in pairs(EZ_ScaleConns) do
            if conn.Connected then conn:Disconnect() end
        end
        table.clear(EZ_ScaleConns)
        table.clear(EZ_ThemeListeners)
        table.clear(EZ_ThemeListListeners)
        table.clear(EZ_LocaleListeners)
        for owner in pairs(EZ_TextBindingsByOwner) do EZ_ClearTextBindings(owner) end
        for owner in pairs(EZ_TextOwnerConnections) do EZ_ClearTextBindings(owner) end
        table.clear(EZ_TextBindings)
        table.clear(EZ_TextBindingsByOwner)
        table.clear(EZ_TextOwnerConnections)
        table.clear(EZ_SearchParents)
        table.clear(EZ_SearchRefresh)
        EZ_PreviousInstance = nil
        EZ_CurrentWindow = nil
        table.clear(EZ_DestroyState.focused)
        if EZ_Environment and EZ_Environment.EazyUI == EZ then
            local previous
            if EZ_InstanceRegistry then
                for i = #EZ_InstanceRegistry, 1, -1 do
                    if EZ_InstanceRegistry[i] ~= EZ then previous = EZ_InstanceRegistry[i]; break end
                end
            end
            EZ_Environment.EazyUI = previous
        end
        if EZ_InstanceRegistry then
            for i = #EZ_InstanceRegistry, 1, -1 do if EZ_InstanceRegistry[i] == EZ then table.remove(EZ_InstanceRegistry, i) end end
        end
        EZ_DestroyState.complete = true
    end)
    EZ_Destroying = false
    if not ok then error(err, 0) end
    return true
end

function EZ:Logout()
    if EZ_CurrentWindow then
        local configId = EZ_CurrentWindow.ConfigId or tostring(game.PlaceId)
        EZ_ClearKey(EZ_KeyFilePath(configId))
    end
    EZ:Notify({ Title = "Eazy UI", _ContentKey = "LogoutMessage", Style = "Info", Duration = 3 })
end

if EZ_Environment then
    table.insert(EZ_InstanceRegistry, EZ)
    EZ_Environment.EazyUI = EZ
end

return EZ