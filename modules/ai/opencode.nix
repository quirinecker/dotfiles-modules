{ ... }:
{
  flake.modules.homeManager.opencode = {
    programs.opencode = {
      enable = true;

      # Declarative settings, written to ~/.config/opencode/opencode.json.
      settings = {
        # Ordered permission rules; the LAST matching rule wins.
        # Effects: "allow" | "deny" | "ask"
        permissions = [
          # Confirm every tool call (read, edit, glob, grep, subagent, skill,
          # MCP tools, execute/Code Mode, external directories, ...) unless a
          # more specific rule below overrides it.
          {
            action = "*";
            resource = "*";
            effect = "ask";
          }

          # Require explicit approval for every shell command.
          {
            action = "shell";
            resource = "*";
            effect = "ask";
          }

          # Confirm web access: search queries and fetched URLs.
          {
            action = "websearch";
            resource = "*";
            effect = "ask";
          }
          {
            action = "webfetch";
            resource = "*";
            effect = "ask";
          }

          { action = "edit"; resource = "*"; effect = "ask"; }

          # Auto-allow safe read-only commands (listed after the catch-all so they win):
          # { action = "shell"; resource = "git status *"; effect = "allow"; }
          # { action = "shell"; resource = "ls *"; effect = "allow"; }
          #
          # Hard-deny dangerous commands (deny always beats saved "allow always" approvals):
          # { action = "shell"; resource = "git push *"; effect = "deny"; }
          # { action = "shell"; resource = "rm -rf *"; effect = "deny"; }
        ];
      };

      # Terminal client settings, written to ~/.config/opencode/cli.json.
      cli = {
        theme = {
          # "lucent-orng" is the built-in transparent theme: it paints no
          # background itself, so the terminal's own background (e.g. Ghostty
          # background-opacity) shows through. Mode follows the terminal.
          name = "lucent-orng";
          mode = "system";
        };

        # Carried over from the previously app-managed cli.json.
        session = {
          permissions = "prompt";
        };
      };
    };
  };
}
