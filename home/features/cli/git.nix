{ config, lib, ... }:

with lib;
let
  cfg = config.features.cli.git;
in
{
  options.features.cli.git.enable = mkEnableOption "Enable Git configuration";

  config = mkIf cfg.enable {
    programs = {
      git = {
        enable = true;
        lfs.enable = true;
        settings.user.name = "Youssef Fathy";
        signing.signByDefault = true;

        includes =
          let
            githubUser = {
              email = "32334265+0xzer0x@users.noreply.github.com";
              signingKey = "BC1D649B6BBB5688C340BC9A351A211452609055";
            };
            gitlabUser = {
              email = "11070545-0xzer0x@users.noreply.gitlab.com";
              signingKey = "5603EF4A4522D88C84EF5B4C3FB9FC2625A55F95";
            };
          in
          [
            {
              condition = "hasconfig:remote.*.url:git@github.com:**/**";
              contents.user = githubUser;
            }
            {
              condition = "hasconfig:remote.*.url:git@gitlab.com:**/**";
              contents.user = gitlabUser;
            }
          ];
      };

      # NOTE: TUI
      lazygit.enable = true;
    };
  };
}
