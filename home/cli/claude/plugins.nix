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

  # no hooks/: its SessionStart injects using-superpowers, which fires skills on its own.
  # tdd is left out for CLAUDE.md's testing rules, writing-skills for skill-creator
  superpowers = pkgs.runCommand "superpowers-plugin" {} ''
    mkdir -p $out/skills
    cp -r ${inputs.superpowers}/.claude-plugin ${inputs.superpowers}/LICENSE $out/
    for skill in ${inputs.superpowers}/skills/*; do
      case "$(basename "$skill")" in
        using-superpowers | test-driven-development | writing-skills) ;;
        *) cp -r "$skill" $out/skills/ ;;
      esac
    done
    chmod -R u+w $out
    substituteInPlace $out/skills/executing-plans/SKILL.md \
      --replace-fail $'**REQUIRED SUB-SKILL:** load superpowers:test-driven-development now,\nbefore Task 1. It governs every step of every task below; a plan whose\nsteps already say "write the failing test first" does not exempt you\nfrom reading it.\n\n' "" \
      --replace-fail $'order under superpowers:test-driven-development, loaded at setup. A test' $'order. A test'
    substituteInPlace $out/skills/systematic-debugging/SKILL.md \
      --replace-fail $'   - Use the `superpowers:test-driven-development` skill for writing proper failing tests\n' ""
    # writing and building steps start only by slash command, the helpers stay callable for sdd
    for skill in brainstorming writing-plans subagent-driven-development executing-plans; do
      sed -i '1,/^name: /{/^name: /a disable-model-invocation: true
      }' $out/skills/$skill/SKILL.md
      grep -q '^disable-model-invocation: true$' $out/skills/$skill/SKILL.md
    done
  '';
in {
  home.packages = [pkgs.ctx7];

  # gates the remote logo brainstorming's visual companion loads
  home.sessionVariables.SUPERPOWERS_DISABLE_TELEMETRY = "1";

  # loads the plugins in place from the store, a marketplace install would need a writable ~/.claude/plugins
  home.sessionVariables.CLAUDE_CODE_PLUGIN_DIRS = lib.concatStringsSep ":" [
    "${inputs.plugin-egm}/distributions/claude"
    lsp
    context7
    superpowers
    "${inputs.plugins-official}/plugins/claude-security"
    "${inputs.plugins-official}/plugins/session-report"
    "${inputs.plugins-official}/plugins/skill-creator"
    ./plugin
  ];
}
