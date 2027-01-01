# Made by scripts/release/stores.sh in https://github.com/OpenTodoApp/OpenTodoRead: do not edit by hand.
class OpentodoRead < Formula
  desc "Self-hosted reader: everything you follow, down to five articles a day"
  homepage "https://read.open-todo.app"
  version "0.13.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.13.0/opentodoread-darwin-arm64"
      sha256 "9f7d31fcff6ee67e322197a09a277541c45d9e750afc128bef3e7f94b88c0f2e"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.13.0/otr-darwin-arm64"
        sha256 "22c012dc1d7699c1437b48ac08bb27a91065554d4b8b2c43d63582f4f60dc8ae"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.13.0/opentodoread-darwin-amd64"
      sha256 "d126f21684c3166b454c7ff2b1c5f0382230c6d4c5afacaa82de7f8b0b024d86"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.13.0/otr-darwin-amd64"
        sha256 "92f0af3f14c5d79400dddd3a0f86ac981d229a50a9870f45df84a5cc1eeab085"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.13.0/opentodoread-linux-arm64"
      sha256 "fc3718dd5ac5245537049f596ff4864d90a3cc7759e92554b6a4f52d1de84f3f"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.13.0/otr-linux-arm64"
        sha256 "9b4eb71ac1fe441971ee0964554370b75a88766b53cac504bd5996e1b67764dc"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.13.0/opentodoread-linux-amd64"
      sha256 "08f7496ee1c218d712e170f61e689e21d4242a323747e2b991fe95e4af393d68"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.13.0/otr-linux-amd64"
        sha256 "1e9cab737c44a1d03842039c5dca01ae28c918dadf113fdc3241f6f4ff44251e"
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
