{
  pkgs,
  lib,
  inputs,
  ...
}: let
  # lspServers only load from a plugin, not from settings.json
  lsp = pkgs.runCommand "lsp-plugin" {} ''
    mkdir -p $out/.claude-plugin
    cp ${pkgs.writeText "plugin.json" (builtins.toJSON {name = "lsp";})} $out/.claude-plugin/plugin.json
    cp ${pkgs.writeText "lsp.json" (builtins.toJSON {
      gopls = {
        command = lib.getExe pkgs.gopls;
        extensionToLanguage.".go" = "go";
      };
      typescript = {
        command = lib.getExe pkgs.typescript-language-server;
        args = ["--stdio"];
        extensionToLanguage = {
          ".ts" = "typescript";
          ".tsx" = "typescriptreact";
          ".mts" = "typescript";
          ".cts" = "typescript";
          ".js" = "javascript";
          ".jsx" = "javascriptreact";
          ".mjs" = "javascript";
          ".cjs" = "javascript";
        };
      };
      nixd = {
        command = lib.getExe pkgs.nixd;
        extensionToLanguage.".nix" = "nix";
      };
    })} $out/.lsp.json
  '';

  # upstream's skill runs `npx ctx7@latest`, ctx7 comes from nixpkgs instead
  context7 = pkgs.runCommand "context7-plugin" {} ''
    mkdir -p $out/.claude-plugin $out/skills
    cp ${pkgs.writeText "plugin.json" (builtins.toJSON {name = "context7";})} $out/.claude-plugin/plugin.json
    cp -r ${inputs.context7}/skills/find-docs $out/skills/
    cp ${inputs.context7}/LICENSE $out/
    chmod -R u+w $out
    substituteInPlace $out/skills/find-docs/SKILL.md \
      --replace-fail 'Run commands with `npx ctx7@latest` so setup always uses the latest CLI without a global install:' 'Run commands with `ctx7`:' \
      --replace-fail $'Optionally install globally if you prefer a bare `ctx7` command:\n\n```bash\nnpm install -g ctx7@latest\n```\n\n' "" \
      --replace-fail 'npx ctx7@latest' 'ctx7'
  '';
in {
  home.packages = [pkgs.ctx7];

  # loads the plugins in place from the store, a marketplace install would need a writable ~/.claude/plugins
  home.sessionVariables.CLAUDE_CODE_PLUGIN_DIRS = lib.concatStringsSep ":" [
    "${inputs.plugin-egm}/distributions/claude"
    lsp
    context7
    "${inputs.plugins-official}/plugins/claude-security"
    "${inputs.plugins-official}/plugins/session-report"
    "${inputs.plugins-official}/plugins/skill-creator"
    ./plugin
  ];
}
