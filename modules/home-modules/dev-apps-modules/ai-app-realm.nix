{...}: {
  flake.homeModules = {
    "ai-app-realm" = {pkgs, ...}: {
      home.packages = with pkgs; [
        # ─────────────────────────────────────────────
        # AI coding CLI / agents
        # ─────────────────────────────────────────────
        codex
        chatgpt

        antigravity-cli
        # ollama-vulkan
        opencode
        # opencode-desktop

        claude-code

        # kilo
        deepseek-harness
        qwen-code
        # aider-chat-full

        kiro

        # ─────────────────────────────────────────────
        # AI-powered editors
        # ─────────────────────────────────────────────
        devin-desktop
        # void-editor
      ];
    };
  };
}
