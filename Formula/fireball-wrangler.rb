# Fireball Wrangler terminal UI + headless host (fireball_wrangler#894).
# Rendered by `invoke wrangler.tui.formula` (fireball_orchestrator modules/wrangler/tui.py) into the family tap,
# fireballenterprise/homebrew-tap Formula/fireball-wrangler.rb. Do not edit the rendered copy by hand.
# The tarballs come from the public downloads host (never GitHub release assets: the tap and the app repo are private).
class FireballWrangler < Formula
  desc "Run and steer your AI coding agents from the terminal"
  homepage "https://fireballwrangler.com"
  version "3.9.0.171"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.9.0.171-macos-arm64.tar.gz"
      sha256 "86cd0d972554b359af9ee95cdb3fc3fcc9edba4192e03d6e486959cd99ed1e96"
    end
    on_intel do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.9.0.171-macos-x86_64.tar.gz"
      sha256 "8781757f881fd100fba49e0ff0b7ca01c6caa5d3020c19db4085dfb7b36e94fa"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.9.0.171-linux-arm64.tar.gz"
      sha256 "48734288dd97410ca81d077eff7c13b6acd5c15261b81c4fee0d4df92068b153"
    end
    on_intel do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.9.0.171-linux-x86_64.tar.gz"
      sha256 "208582ad3ccd984c3625ec55d6632e38d6446fb4cedeebd5a01e2bf1627f9d21"
    end
  end

  def install
    bin.install "fireball-wrangler"
    # Called as `wrangler`, the binary opens the terminal UI.
    bin.install_symlink "fireball-wrangler" => "wrangler"
  end

  # `brew services start fireball-wrangler`: the headless host at login.
  service do
    run [opt_bin/"fireball-wrangler", "serve"]
    keep_alive true
    log_path var/"log/fireball-wrangler.log"
    error_log_path var/"log/fireball-wrangler.log"
  end

  def caveats
    <<~EOS
      Open the terminal UI with:
        wrangler
      Run the host in the background at login with:
        wrangler autostart on
      Don't start the service on a Mac that runs the Fireball Wrangler app: the app runs its own host.
    EOS
  end

  test do
    # The binary reports the Wrangler release (X.Y.Z); a terminal UI build adds .N to the formula version.
    assert_match version.to_s.split(".").first(3).join("."), shell_output("#{bin}/fireball-wrangler --version")
  end
end
