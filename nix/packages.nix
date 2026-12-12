{ pkgs, ... }:
{
  # CLIツールはすべてnixpkgsで管理する。
  # バージョンは flake.lock で固定され、新しいMacでも同一バージョンが入る。
  # 更新したいときは `nix flake update` → `darwin-rebuild switch`
  environment.systemPackages = with pkgs; [
    # バージョン管理
    git
    gh

    # JavaScript / Node.js
    nodejs_26
    # pnpm はメジャーを明示する。nixpkgs の pnpm は 12 系になったが、
    # 各プロジェクトの lockfile と private-memo の Workers Builds（PNPM_VERSION）は 11 系
    pnpm_11

    # コンテナ・インフラ
    docker # dockerクライアントCLI（Docker Desktop本体はcask側）
    docker-compose
    supabase-cli
    # Cloudflare の CLI（どこでも使う用）。プロジェクトでは各リポジトリの
    # devDependencies の wrangler（pnpm wrangler）を使い、バージョンはそちらに合わせる
    wrangler
    # 注: Claude Code・Codex・Cursor・Devin・Antigravity の各CLIは意図的にNix管理外。
    # 常に最新版を使うため、公式インストーラー（自動更新あり）で
    # 導入する（bootstrap.sh が担当）

    # ユーティリティ
    jq
  ];
}
