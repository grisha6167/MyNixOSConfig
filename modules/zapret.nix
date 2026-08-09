{...}: 
{
  services.zapret-discord-youtube = {
    enable = true;

    configName = "general (FAKE_TLS_AUTO_ALT3)";

    gameFilter = "null";

    listGeneral = [
      "github.com"
      "steamcommunity.com"
      "steampowered.com"
      "web.telegram.org"
    ];
  };
}
