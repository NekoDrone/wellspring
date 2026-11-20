{
  ...
}:
{
  programs.vesktop =
    let
      cfg = {
        light = {
          flavour = "mocha";
        };
        dark = {
          flavour = "mocha";
        };
        accent = "mauve";
      };
      ctpTheme = "catppuccin-auto.theme";
      fontTheme = "serenity-fonts.theme";
    in
    {
      enable = true;
      vencord = {
        themes.${ctpTheme} = ''
          /**
           * @name Catppuccin ${cfg.light.flavour}/${cfg.dark.flavour} (${cfg.accent})
           * @author Catppuccin
           * @description Soothing pastel theme for Discord
           * @website https://github.com/catppuccin/discord
          **/
          @import url("https://catppuccin.github.io/discord/dist/catppuccin-${cfg.dark.flavour}-${cfg.accent}.theme.css")
          (prefers-color-scheme: dark);
          @import url("https://catppuccin.github.io/discord/dist/catppuccin-${cfg.light.flavour}-${cfg.accent}.theme.css")
          (prefers-color-scheme: light);
        '';
        themes.${fontTheme} = ''
          /**
           * @name Serenity's Fonts
           * @description Amiri (serif), Hanken Grotesk (sans), Maple Mono (mono)
           * @version 1.0.0
           * @author you
           */

          @import url("https://fonts.googleapis.com/css2?family=Amiri:ital,wght@0,400;0,700;1,400;1,700&family=Hanken+Grotesk:ital,wght@0,100..900;1,100..900&display=swap");
          @import url("https://cdn.jsdelivr.net/npm/@fontsource/maple-mono/index.css");
          @import url("https://cdn.jsdelivr.net/npm/@fontsource/maple-mono/400-italic.css");
          @import url("https://cdn.jsdelivr.net/npm/@fontsource/maple-mono/700.css");

          :root {
            --fs-serif: "Amiri", "Noto Naskh Arabic", serif;
            --fs-sans: "Hanken Grotesk", system-ui, sans-serif;
            --fs-mono: "Maple Mono", ui-monospace, Consolas, monospace;

            --font-primary: var(--fs-sans);
            --font-display: var(--fs-sans);
            --font-headline: var(--fs-sans);
            --font-code: var(--fs-mono);
          }

          body,
          button,
          input,
          textarea,
          select {
            font-family: var(--fs-sans);
          }

          code,
          pre,
          .hljs,
          [class*="markup"] code,
          [class*="codeLine"] {
            font-family: var(--fs-mono) !important;
          }

          blockquote,
          [class*="blockquoteContainer"] {
            font-family: var(--fs-serif);
            font-size: 1.1em;
          }
        '';
        settings = {
          autoUpdate = true;
          autoUpdateNotification = false;
          notifyAboutUpdates = false;
          enabledThemes = [
            "${ctpTheme}.css"
            "${fontTheme}.css"
          ];
          plugins = {
            BetterGifPicker = {
              enabled = true;
            };
            FavoriteGifSearch = {
              enabled = true;
            };
            CallTimer = {
              enabled = true;
            };
            WhoReacted = {
              enabled = true;
            };
            VolumeBooster = {
              enabled = true;
            };
          };
        };
      };
    };
}
