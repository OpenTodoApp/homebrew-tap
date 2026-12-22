# Made by scripts/release/stores.sh in https://github.com/OpenTodoApp/OpenTodoRead: do not edit by hand.
class OpentodoRead < Formula
  desc "Self-hosted reader: everything you follow, down to five articles a day"
  homepage "https://read.open-todo.app"
  version "0.3.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.3.0/opentodoread-darwin-arm64"
      sha256 "083134edcff89cac95c21f9ec22375f4ad5b9f7ca77efe90d37e38d25f8e0943"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.3.0/otr-darwin-arm64"
        sha256 "4a8ee2ab64529c37a867afc971a9f12a56a8e4c6936933265447147147c4d754"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.3.0/opentodoread-darwin-amd64"
      sha256 "195cb2d754eba482ecaeae9a6f1e042bbe42bb5fe30c0cf3e0088b38eed8bcda"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.3.0/otr-darwin-amd64"
        sha256 "15a614974c0a6477b139cbb24732bda946ebca9540c4af3c99b474a79af64545"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.3.0/opentodoread-linux-arm64"
      sha256 "45a3bdc9e8ef2c9aec87c90b857a6d53793daa474eb0317442830e6b223d753e"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.3.0/otr-linux-arm64"
        sha256 "6e9ea282a3be69a761896691546b20ffc3b7fbd794ca0583e14010d08e15097c"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.3.0/opentodoread-linux-amd64"
      sha256 "49a00afd3680ee11de802ad9b5442ddab46466e9d5701b3da632ec445f981122"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.3.0/otr-linux-amd64"
        sha256 "365d3e0394a6d37486877144430d6eda0b9aad697376eed80b88f530df54d52a"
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
