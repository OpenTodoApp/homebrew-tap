# Made by scripts/release/stores.sh in https://github.com/OpenTodoApp/OpenTodoRead: do not edit by hand.
class OpentodoRead < Formula
  desc "Self-hosted reader: everything you follow, down to five articles a day"
  homepage "https://read.open-todo.app"
  version "0.8.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.8.0/opentodoread-darwin-arm64"
      sha256 "e47e5de767565b75953becc44b3da5a69d65c90287b19b86f5d73e3c9cb68c40"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.8.0/otr-darwin-arm64"
        sha256 "068cb783feca199e66c4c2888db6b18eb47ef23be5fb28ea857ce864d0bf66ad"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.8.0/opentodoread-darwin-amd64"
      sha256 "5388dca676521a84d7a6bc6d4a4181a77d34f4566154e2cb91604fd8ad9ef87f"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.8.0/otr-darwin-amd64"
        sha256 "db4b5338e8b94d41d2ce9b6657ff35dd5b70faaceee64afd3ccc36a2a7be18db"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.8.0/opentodoread-linux-arm64"
      sha256 "50cb5a5851ce14d3afdc92b0078e0818d9fa9445522a810cc29ce5c7cb9c0f28"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.8.0/otr-linux-arm64"
        sha256 "dc61af3364c23349e79c6e46871572953ad3eb523f9a446ada8e8b38c171dd95"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.8.0/opentodoread-linux-amd64"
      sha256 "5519de729a37d4a0a6d7e1451fce824a08d0d6f25ef3062d7fc867b4819c76c1"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.8.0/otr-linux-amd64"
        sha256 "13f2515a5072603268645f119838af537c76c4c539c0f3b351ba2413482bf31f"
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
