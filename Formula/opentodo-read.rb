# Made by scripts/release/stores.sh in https://github.com/OpenTodoApp/OpenTodoRead: do not edit by hand.
class OpentodoRead < Formula
  desc "Self-hosted reader: everything you follow, down to five articles a day"
  homepage "https://read.open-todo.app"
  version "0.10.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.10.0/opentodoread-darwin-arm64"
      sha256 "b0a1b681022d2bd433a3a3e60c9f72e35d724a1d16da6ee9a3f9436f4073527c"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.10.0/otr-darwin-arm64"
        sha256 "e2dcf8f00a8725804b8bb054d5c34b0ca78458c5b5cfd2a18a2609c73daf9395"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.10.0/opentodoread-darwin-amd64"
      sha256 "e976ba5aa39c759ad99485392a15300fe83033fd99de125b67c6b9fe6f36aeaf"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.10.0/otr-darwin-amd64"
        sha256 "21bc4e4ddb604cc2b59c7e2e3f192489f15a74d5ac9938427101bcdd396d690b"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.10.0/opentodoread-linux-arm64"
      sha256 "f8e50b69afb0a1eb4f0bb1caa12bf25285f56cfa923498626488397deaf212b6"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.10.0/otr-linux-arm64"
        sha256 "913aa28701d2b6d43b10573a43cd3d41669a3cfb6016d11ac0c601e67d3ad66a"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.10.0/opentodoread-linux-amd64"
      sha256 "03cca0862b0832d1a0f175c234dba1a43a363568f8dce119255d70862e80246a"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.10.0/otr-linux-amd64"
        sha256 "2af6e684c7ccd96e8879a910779ccc624edcc1d5c401b46b1b67b681a329e392"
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
