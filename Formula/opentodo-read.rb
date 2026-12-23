# Made by scripts/release/stores.sh in https://github.com/OpenTodoApp/OpenTodoRead: do not edit by hand.
class OpentodoRead < Formula
  desc "Self-hosted reader: everything you follow, down to five articles a day"
  homepage "https://read.open-todo.app"
  version "0.5.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.5.0/opentodoread-darwin-arm64"
      sha256 "f7e78a0c39633f54baf133c84514f399af7199e0ce23c20e65438eedef3c89ce"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.5.0/otr-darwin-arm64"
        sha256 "df8242680ec7c95f59fb5b3f303a2fb9dc04ffe197f5f97b37140300f1c61be4"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.5.0/opentodoread-darwin-amd64"
      sha256 "7c4317573247335739370fad9a49a11c1f4206bea2624bebd778882f6ee5f41e"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.5.0/otr-darwin-amd64"
        sha256 "8ae13fcb2d7fb517cba24b79748fa8f964a4054cfd074843f41c7d9e150a7dc3"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.5.0/opentodoread-linux-arm64"
      sha256 "7d5d368c01022baaf25a598328cd9d1b85d9153a0b249c41115cfec9ef2f471f"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.5.0/otr-linux-arm64"
        sha256 "35cc1e0096a2513ba338c1db7128b60b555130e21bbc9961e32d7d7961c07707"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.5.0/opentodoread-linux-amd64"
      sha256 "17119cd421bb05f0aa9642016904c37c4437e34ebb57a5a4b0950fdcd651f67a"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.5.0/otr-linux-amd64"
        sha256 "e72d2f8d14e1026ca3d3f47a16a702a13fc074ef0de299f8ffc67c156d3b89f8"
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
