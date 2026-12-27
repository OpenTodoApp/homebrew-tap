# Made by scripts/release/stores.sh in https://github.com/OpenTodoApp/OpenTodoRead: do not edit by hand.
class OpentodoRead < Formula
  desc "Self-hosted reader: everything you follow, down to five articles a day"
  homepage "https://read.open-todo.app"
  version "0.9.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.9.0/opentodoread-darwin-arm64"
      sha256 "340465b5f3e3a39e344fbaf047422acd5bbc0aa62bf5d800619d8bc62a4e7224"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.9.0/otr-darwin-arm64"
        sha256 "760c1348691fe4bc32a3dfc748760d06a93d6be340ad8b2bb18c95699f1f8f66"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.9.0/opentodoread-darwin-amd64"
      sha256 "052c9a2f2fabcb5f56264aa78b1d5e06e5d8a6ff9f7136ad12d2dfdc9ab66e2c"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.9.0/otr-darwin-amd64"
        sha256 "ab872e4a0ef82fd89d34e3c3d376cc428f2fc5d23f197e1b0dbcd29d36813f90"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.9.0/opentodoread-linux-arm64"
      sha256 "8d31dcaaf4d59059d4cc66cbc03b6447e129ffbed75c87681664b261a2734426"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.9.0/otr-linux-arm64"
        sha256 "583d9faff428c20fb262b7ce780efc8c45da5cbb1c7c29c789d01563cc00f631"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.9.0/opentodoread-linux-amd64"
      sha256 "6271e06aaf13bc6ac2c69fabcd32c295a3d6b29f8a835a68d56020d72c43f0a9"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.9.0/otr-linux-amd64"
        sha256 "7042f2466acc13770cd7c539ba756fdbd4828d8b88c8c7180766d3164ae8cc66"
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
