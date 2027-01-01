{
  inputs,
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.features.desktop.apps;
  inherit (lib) mkIf;
  inherit (config.lib.colorscheme) palette rgb;
  # NOTE: { red, green, blue } decimal channels of a color
  rgbOf =
    color:
    let
      channels = map lib.toInt (lib.splitString ", " (rgb color));
    in
    {
      red = lib.elemAt channels 0;
      green = lib.elemAt channels 1;
      blue = lib.elemAt channels 2;
    };
in
{
  imports = [ inputs.zen-browser.homeModules.default ];

  config = mkIf cfg.enable {
    home.sessionVariables.MOZ_LEGACY_PROFILES = 1;

    programs.zen-browser = {
      enable = true;

      policies =
        let
          mkLockedAttrs = builtins.mapAttrs (
            _: value: {
              Value = value;
              Status = "locked";
            }
          );

          mkPluginUrl = id: "https://addons.mozilla.org/firefox/downloads/latest/${id}/latest.xpi";

          mkExtensionEntry =
            {
              id,
              pinned ? false,
            }:
            let
              base = {
                install_url = mkPluginUrl id;
                installation_mode = "force_installed";
              };
            in
            if pinned then base // { default_area = "navbar"; } else base;

          mkExtensionSettings = builtins.mapAttrs (
            _: entry: if builtins.isAttrs entry then entry else mkExtensionEntry { id = entry; }
          );
        in
        {
          AutofillAddressEnabled = false;
          AutofillCreditCardEnabled = false;
          DisableAppUpdate = true;
          DisableFeedbackCommands = true;
          DisableFirefoxStudies = true;
          DisablePocket = true;
          DisableTelemetry = true;
          DontCheckDefaultBrowser = true;
          OfferToSaveLogins = false;
          HardwareAcceleration = true;

          ExtensionSettings = mkExtensionSettings {
            "uBlock0@raymondhill.net" = "ublock-origin";
            "leechblockng@proginosko.com" = "leechblock-ng";
            "extension@tabliss.io" = "tabliss";
            "markdown-viewer@outofindex.com" = "markdown-viewer-chrome";
            "youtube-custom-speed@niziolek.dev" = "youtube-custom-speed";
            "{3c6bf0cc-3ae2-42fb-9993-0d33104fdcaf}" = "youtube-addon";
            "{26b4f076-089c-4c69-8497-44b7e5c9faef}" = "socialfocus";
            "{d7742d87-e61d-4b78-b8a1-b469842139fa}" = "vimium-ff";
            "{7a7a4a92-a2a0-41d1-9fd7-1e92480d612d}" = "styl-us";
            "{bbb880ce-43c9-47ae-b746-c3e0096c5b76}" = "catppuccin-web-file-icons";
            "addon@darkreader.org" = mkExtensionEntry {
              id = "darkreader";
              pinned = true;
            };
          };

          Preferences = mkLockedAttrs {
            "browser.aboutConfig.showWarning" = false;
            "browser.newtab.extensionControlled" = true;
            "privacy.resistFingerprinting" = true;
            "privacy.firstparty.isolate" = true;
            "gfx.webrender.all" = true;
          };
        };

      profiles.default = {
        id = 0;
        isDefault = true;

        settings = {
          "browser.tabs.closeWindowWithLastTab" = false;
          "zen.welcome-screen.seen" = true;
          "zen.theme.accent-color" = palette.dark_background;
          "zen.theme.gradient.show-custom-colors" = true;
          "zen.theme.content-element-separation" = 0;
          # NOTE: Auto (2) keys Zen's own chrome colors on the GTK theme, not
          # prefers-color-scheme like userChrome, leaving parts of the sidebar light
          "zen.view.window.scheme" = 0;
          "zen.urlbar.behavior" = "normal";
          "zen.urlbar.replace-newtab" = false;
          "zen.view.experimental-no-window-controls" = true;
          "zen.workspaces.open-new-tab-if-last-unpinned-tab-is-closed" = true;
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        };

        mods = [
          # NOTE: Cleaner Bookmark Menu
          "b0f635d7-c3bf-4709-af68-4712f0e5b2e5"
          # NOTE: Floating Status Bar
          "906c6915-5677-48ff-9bfc-096a02a72379"
        ];

        spacesForce = true;
        spaces = {
          Space = {
            id = "f1b6fb21-0b09-42c9-8850-9c5598917783";
            theme = {
              type = "gradient";
              opacity = 1.0;
              colors = [
                {
                  algorithm = "floating";
                  type = "explicit-lightness";
                  inherit (rgbOf palette.dark_background) red green blue;
                }
              ];
            };
          };
        };

        pinsForce = true;
        pinsForceAction = "remove";

        search = {
          force = true;
          default = "ddg";
          engines =
            let
              nixSnowflakeIcon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            in
            {
              "Nix Packages" = {
                icon = nixSnowflakeIcon;
                definedAliases = [ "@np" ];
                urls = [
                  {
                    template = "https://search.nixos.org/packages";
                    params = [
                      {
                        name = "type";
                        value = "packages";
                      }
                      {
                        name = "channel";
                        value = "unstable";
                      }
                      {
                        name = "query";
                        value = "{searchTerms}";
                      }
                    ];
                  }
                ];
              };
              "Nix Options" = {
                icon = nixSnowflakeIcon;
                definedAliases = [ "@nop" ];
                urls = [
                  {
                    template = "https://search.nixos.org/options";
                    params = [
                      {
                        name = "channel";
                        value = "unstable";
                      }
                      {
                        name = "query";
                        value = "{searchTerms}";
                      }
                    ];
                  }
                ];
              };
              "Home Manager Options" = {
                icon = nixSnowflakeIcon;
                definedAliases = [ "@hmop" ];
                urls = [
                  {
                    template = "https://search.nixos.org/options";
                    params = [
                      {
                        name = "source";
                        value = "home_manager";
                      }
                      {
                        name = "channel";
                        value = "unstable";
                      }
                      {
                        name = "query";
                        value = "{searchTerms}";
                      }
                    ];
                  }
                ];
              };
            };
        };

        # NOTE: Theme-shipped stylesheets, or rendered from the palette
        userContent = config.lib.colorscheme.file "zen/userContent.css";
        userChrome = config.lib.colorscheme.file "zen/userChrome.css";
      };
    };
  };
}
