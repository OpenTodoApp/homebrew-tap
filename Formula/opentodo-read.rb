# Made by scripts/release/stores.sh in https://github.com/OpenTodoApp/OpenTodoRead: do not edit by hand.
class OpentodoRead < Formula
  desc "Self-hosted reader: everything you follow, down to five articles a day"
  homepage "https://read.open-todo.app"
  version "0.7.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.7.0/opentodoread-darwin-arm64"
      sha256 "4767507f88595d871560d0014f550bf8fee37fcb4ce465fb7fd26dbd710713f6"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.7.0/otr-darwin-arm64"
        sha256 "d5818ef0ba1bb0ff27f78d20dab8f3b41f3f00dd91562d2143ff6e18469a2070"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.7.0/opentodoread-darwin-amd64"
      sha256 "c5022151b9825e2b7b913319c409935018632b21c4f638f57ade892eaccad5d6"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.7.0/otr-darwin-amd64"
        sha256 "1470020c25123c08ff1f4c9d3f12350e618be14479fc6efab7a313c4a4cd7f06"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.7.0/opentodoread-linux-arm64"
      sha256 "63caac4f6a17356fe672f4045f835cbed13e96f0bc938ec9dc0848d9f0b960aa"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.7.0/otr-linux-arm64"
        sha256 "f3585f6f871dd07c77477c381f02f47ecfc0ed7ff6075dafe9b931b478aa6d38"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.7.0/opentodoread-linux-amd64"
      sha256 "69b758d2de9e14c08df01bc8688251f7ef8a6baf1453e0813d59358564da0bf1"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.7.0/otr-linux-amd64"
        sha256 "31dcc614a86659883917e42aee860da0d27eec4104420989b3c1c28b4905ccf8"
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
