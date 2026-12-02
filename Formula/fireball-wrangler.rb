# Fireball Wrangler terminal UI + headless host (fireball_wrangler#894).
# Rendered by `invoke wrangler.tui.formula` (fireball_orchestrator modules/wrangler/tui.py) into the family tap,
# fireballenterprise/homebrew-tap Formula/fireball-wrangler.rb. Do not edit the rendered copy by hand.
# The tarballs come from the public downloads host (never GitHub release assets: the tap and the app repo are private).
class FireballWrangler < Formula
  desc "Run and steer your AI coding agents from the terminal"
  homepage "https://fireballwrangler.com"
  version "3.8.0.165"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.8.0.165-macos-arm64.tar.gz"
      sha256 "c86ce72637510099eaa58eddb16d1e121ca7e2a42196cb386bdccfb98f041470"
    end
    on_intel do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.8.0.165-macos-x86_64.tar.gz"
      sha256 "25c500f73079676c239c1b25693db40d0a664575d13299c2f2e30824dc7f51b5"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.8.0.165-linux-arm64.tar.gz"
      sha256 "d180014b2839b4392e40aa3e1205aa7c77dbb495531672ef048cb7d2e60fed19"
    end
    on_intel do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.8.0.165-linux-x86_64.tar.gz"
      sha256 "a006e56b70044e3a37268168f9115d4d33cba4caef1236f581a32818fdfdda26"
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
