# Fireball Wrangler terminal UI + headless host (fireball_wrangler#894).
# Rendered by `invoke wrangler.tui.formula` (fireball_orchestrator modules/wrangler/tui.py) into the family tap,
# fireballenterprise/homebrew-tap Formula/fireball-wrangler.rb. Do not edit the rendered copy by hand.
# The tarballs come from the public downloads host (never GitHub release assets: the tap and the app repo are private).
class FireballWrangler < Formula
  desc "Run and steer your AI coding agents from the terminal"
  homepage "https://fireballwrangler.com"
  version "3.10.0.182"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.10.0.182-macos-arm64.tar.gz"
      sha256 "c416b1847e0333565e6c48967b6434ab9101a7b3340f28f513ac192f207a90c2"
    end
    on_intel do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.10.0.182-macos-x86_64.tar.gz"
      sha256 "474dcad973fc74d04d3730183638a0518126387f2279bbbf29ee8f7484c23743"
    end
  end

  on_linux do
    on_arm do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.10.0.182-linux-arm64.tar.gz"
      sha256 "0d2c5a1640fd2981e13f0114b1ad26556efe44f7c60ef1a361cb20e0342fb069"
    end
    on_intel do
      url "https://downloads.fireballenterprise.com/wrangler/cli/fireball-wrangler-3.10.0.182-linux-x86_64.tar.gz"
      sha256 "9df74bec82c7110f65160c5822194cfadf79736ce495ddae80b3953331c52128"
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
