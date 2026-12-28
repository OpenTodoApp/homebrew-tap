# Made by scripts/release/stores.sh in https://github.com/OpenTodoApp/OpenTodoRead: do not edit by hand.
class OpentodoRead < Formula
  desc "Self-hosted reader: everything you follow, down to five articles a day"
  homepage "https://read.open-todo.app"
  version "0.11.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.11.0/opentodoread-darwin-arm64"
      sha256 "633706057a8ab33e3fca5e21f74d8f102886cb47b21a71e5087be8a90faa4957"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.11.0/otr-darwin-arm64"
        sha256 "29bc795e93d2775f42d1c0470572e33961ee56cf84086e6311ec3bdf41251ea6"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.11.0/opentodoread-darwin-amd64"
      sha256 "e5536b1c6182284e98fc4d784391972805dab9dcbc515d2f23cd61c78952180c"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.11.0/otr-darwin-amd64"
        sha256 "51e4497adbdd5df9c395a444bebe40fdb718df02f51ae95572bfa87d46994583"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.11.0/opentodoread-linux-arm64"
      sha256 "bbbfafe2bb287db14a43a08607bf175ecf9142a10a4b0b535744db5dfdab82fc"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.11.0/otr-linux-arm64"
        sha256 "cfe791adaaccdc64580dae974b74a496e7c35a1bcc45dddf9a6540f615d03d4c"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.11.0/opentodoread-linux-amd64"
      sha256 "0c4dc0f88c573301c0b32ee2a4e8c9aea28a9c45dbfa068bc4258574b0a932dd"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.11.0/otr-linux-amd64"
        sha256 "60f45dd381e2421baa8032bbdc2ec9734a056cfde7bf1a4a83e3116e4916d4fe"
      end
    end
  end

  def install
    bin.install Dir["opentodoread-*"].first => "opentodoread"
    resource("otr").stage { bin.install Dir["otr-*"].first => "otr" }
    chmod 0555, [bin/"opentodoread", bin/"otr"]
  end

  def caveats
    <<~EOS
      Start it with: brew services start opentodo-read
      Then open http://localhost:8082 and make your account with the code in the log:
        grep code= #{var}/log/opentodo-read.log
    EOS
  end

  service do
    run opt_bin/"opentodoread"
    environment_variables OTR_DATA_DIR: var/"opentodo-read", OTR_ADDR: "127.0.0.1:8082"
    keep_alive true
    log_path var/"log/opentodo-read.log"
    error_log_path var/"log/opentodo-read.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opentodoread version")
    assert_match version.to_s, shell_output("#{bin}/otr version")
  end
end
