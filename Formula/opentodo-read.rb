# Made by scripts/release/stores.sh in https://github.com/OpenTodoApp/OpenTodoRead: do not edit by hand.
class OpentodoRead < Formula
  desc "Self-hosted reader: everything you follow, down to five articles a day"
  homepage "https://read.open-todo.app"
  version "0.4.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.4.0/opentodoread-darwin-arm64"
      sha256 "965c204f306afe08e9dd0e86ba16a0686250384ed4aedf8f7871b46ddeae30aa"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.4.0/otr-darwin-arm64"
        sha256 "c88743b73a26712245627a8cfd2d3d74a4dd09f570bd07cc80bb3624b8e4f928"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.4.0/opentodoread-darwin-amd64"
      sha256 "841eb7cde8a5fd887068f070eec732f093412c023f52aada15a8c2fe6159e36e"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.4.0/otr-darwin-amd64"
        sha256 "8f237d01442ee8f77e1b0677b2a1f0ea8bd96444824c032add43ba8903b9e5c7"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.4.0/opentodoread-linux-arm64"
      sha256 "9868f3d94326a50083abda0544e96517ba63eaa773940db659e442b67c4fedbf"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.4.0/otr-linux-arm64"
        sha256 "9a630b249902d893af005a96c14564cadbce67db0edee24ec8fef32306e98087"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.4.0/opentodoread-linux-amd64"
      sha256 "50465486294af20cdd4b19f050fb599e116ae9da98a917f192b83d8fa50c5e00"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.4.0/otr-linux-amd64"
        sha256 "73f53917655f3bd05ac70057202da9f74b7d3054e204d4058e876a5f2d6268a3"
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
