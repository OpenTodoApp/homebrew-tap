# Made by scripts/release/stores.sh in https://github.com/OpenTodoApp/OpenTodoRead: do not edit by hand.
class OpentodoRead < Formula
  desc "Self-hosted reader: everything you follow, down to five articles a day"
  homepage "https://read.open-todo.app"
  version "0.2.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.2.0/opentodoread-darwin-arm64"
      sha256 "02c06972a3f76137e90b8a3d76b5edcb631395f4e43d9e783b9e35f2d3610be5"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.2.0/otr-darwin-arm64"
        sha256 "7bfed8505412267fa0b3a97fdb561009757ad60abbcff74e3e762e65796f86e7"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.2.0/opentodoread-darwin-amd64"
      sha256 "61f9f5bba3f7f7622b8f6f01a0c6f54cd8fa6eae47880a6bf15c1c66e078a120"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.2.0/otr-darwin-amd64"
        sha256 "2c4ecdedfa6f40165777669493fb35434d2aff0bc3e94c815315c4429f945fc7"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.2.0/opentodoread-linux-arm64"
      sha256 "f92d037f9417201baf317a113a0df25acdc0ce34d8e88377c7d834dff6b1edc0"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.2.0/otr-linux-arm64"
        sha256 "8a222c9015ee60bdef8ec5e3c3b27316356a4a84176d6d61f4efffe37a69f1b3"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.2.0/opentodoread-linux-amd64"
      sha256 "e6472362542dd5a06ef2ae795d683c07eaa6e480ef0a16ffa78be748185cd634"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.2.0/otr-linux-amd64"
        sha256 "b5832badf087316e5c795283aade48381e7ed182189ea703874e669d0b309646"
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
