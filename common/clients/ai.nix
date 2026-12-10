{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
let
  llm-agents = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  config = lib.mkMerge [
    { ai = lib.mkDefault config.desktop.programming; }

    (lib.mkIf config.ai {
      environment.systemPackages = [
        llm-agents.claude-code
        llm-agents.qwen-code
      ];
    })

    (lib.mkIf (config.ai && config.desktop.enable) {
      environment.systemPackages = [
        pkgs.chromium # claude chrome
        llm-agents.claude-desktop
      ];
    })
  ];
}
