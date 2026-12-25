# Fireball Wrangler terminal UI + headless host (fireball_wrangler#894).
# Rendered by `invoke wrangler.tui.formula` (fireball_orchestrator modules/wrangler/tui.py) into the family tap,
# fireballenterprise/homebrew-tap Formula/fireball-wrangler.rb. Do not edit the rendered copy by hand.
# The tarballs come from the public downloads host (never GitHub release assets: the tap and the app repo are private).
class FireballWrangler < Formula
  desc "Run and steer your AI coding agents from the terminal"
  homepage "https://fireballwrangler.com"
  version "3.18.8.202"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.18.8.202-macos-arm64.tar.gz"
      sha256 "7fe9a3a28ba5c2ed1800a55d0e3be7ef52fab4a32418b82179df676c18dcc0b6"
    end
    on_intel do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.18.8.202-macos-x86_64.tar.gz"
      sha256 "a957bb5c92815f2d655db71293ab9e6c3113dcc72e8e3e39d024e4dfcba267ab"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.18.8.202-linux-arm64.tar.gz"
      sha256 "1353f2532918a1fcd90db8c706818a74b5904a21a69301a243a6225fed7a8df1"
    end
    on_intel do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.18.8.202-linux-x86_64.tar.gz"
      sha256 "38c5067c370d188b88c8d3f6ef39ec230b5f0f6bc5ec54109e367906529788b0"
    end
  end

  # fireball_wrangler#1019: three names, each its own process: fireball-wranglerd (the engine), fireball-wrangler (the CLI and
  # terminal UI, a link to the engine) and fireball-wrangler-mcp (the MCP bridge). The short `wrangler` is added only when no
  # other program has that name (Cloudflare's npm `wrangler` does).
  def install
    bin.install "fireball-wranglerd", "fireball-wrangler-mcp"
    bin.install_symlink "fireball-wranglerd" => "fireball-wrangler"
    taken = which("wrangler", ORIGINAL_PATHS.join(File::PATH_SEPARATOR))
    # Ours already (an older version of this formula linked it): keep it.
    ours = taken && taken.realpath.to_s.start_with?("#{HOMEBREW_CELLAR}/fireball-wrangler/")
    bin.install_symlink "fireball-wranglerd" => "wrangler" if taken.nil? || ours
  end

  # `brew services start fireball-wrangler`: the engine at login.
  service do
    run [opt_bin/"fireball-wranglerd"]
    keep_alive true
    log_path var/"log/fireball-wranglerd.log"
    error_log_path var/"log/fireball-wranglerd.log"
  end

  def caveats
    <<~EOS
      Open the terminal UI with:
        fireball-wrangler        (or wrangler, when nothing else has that name)
      Run the engine in the background at login with:
        fireball-wrangler autostart on
      Don't start the service on a Mac that runs the Fireball Wrangler app: the app runs its own host.
    EOS
  end

  test do
    # The binary reports the Wrangler release (X.Y.Z); a terminal UI build adds .N to the formula version.
    assert_match version.to_s.split(".").first(3).join("."), shell_output("#{bin}/fireball-wrangler --version")
  end
end
