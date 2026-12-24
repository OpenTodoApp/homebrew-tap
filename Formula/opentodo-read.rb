# Made by scripts/release/stores.sh in https://github.com/OpenTodoApp/OpenTodoRead: do not edit by hand.
class OpentodoRead < Formula
  desc "Self-hosted reader: everything you follow, down to five articles a day"
  homepage "https://read.open-todo.app"
  version "0.6.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.6.0/opentodoread-darwin-arm64"
      sha256 "7b7e2b5b34629cf09a4fde62cc8b4816183eb66aa5b90a3c32353ff3058c6cf5"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.6.0/otr-darwin-arm64"
        sha256 "5a488748590b66542a2f339469fd6f7ffc7f96632d8afb7500d1193c2a4c880b"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.6.0/opentodoread-darwin-amd64"
      sha256 "515184155c9039e3e7d653b2d6f68813be04e1b11f8e558bdd2d02c855f99743"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.6.0/otr-darwin-amd64"
        sha256 "0115e5bc31f2e88fbcc9e3336ecc1d1370b1ea0a11d384119032c5d933991c6d"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.6.0/opentodoread-linux-arm64"
      sha256 "7e30363a44c7ea5da08172a897104cc069b486639045e831ff8444e478c4e36e"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.6.0/otr-linux-arm64"
        sha256 "2e19b1f4702aa0039e00451f59a5579b4ea52ec86451112068e805beb31bf3fe"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.6.0/opentodoread-linux-amd64"
      sha256 "1b731071e947d81151b44d9900c3353dc808ac9402f54a52b05f80f01224bbbf"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.6.0/otr-linux-amd64"
        sha256 "62b055494558867df127dfc5f256e79cf16b9895c11d514f265d270ac3179640"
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
