# Made by scripts/release/stores.sh in https://github.com/OpenTodoApp/OpenTodoRead: do not edit by hand.
class OpentodoRead < Formula
  desc "Self-hosted reader: everything you follow, down to five articles a day"
  homepage "https://read.open-todo.app"
  version "0.12.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.12.0/opentodoread-darwin-arm64"
      sha256 "c64d15c70563d728752c15bf7167498130e7971ce8df95f919fdabfffc7c3989"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.12.0/otr-darwin-arm64"
        sha256 "e9252c07ca9da71a0bbf1612a2680ad21e5c895c8ab0b49fa97b4373f5b264c5"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.12.0/opentodoread-darwin-amd64"
      sha256 "c42b282231561e608676010c32e9c3cf2c58da34d6c400f2072e5bc81d0fb318"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.12.0/otr-darwin-amd64"
        sha256 "45a365a1e8fb0fdcb485003e5ae80aea930436d43e409caf141a25c230ffcb32"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.12.0/opentodoread-linux-arm64"
      sha256 "6a155a27f4dea23c98668f0c411b6b5c1b19f3f84d53dfe1788353406b6e8508"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.12.0/otr-linux-arm64"
        sha256 "56cd1a1d3646d78bae53fc6ef2ac0e8cdc238121cdc12c3b2386495dec29af78"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.12.0/opentodoread-linux-amd64"
      sha256 "a557aa5a63d2d91293609705abb554a7929408108cb960eef46c1f0aa1d96cbe"
      resource "otr" do
        url "https://github.com/OpenTodoApp/OpenTodoRead/releases/download/v0.12.0/otr-linux-amd64"
        sha256 "9c89dde7206f769e14caeee3286fc00b58ce9f377a225baeb07388f5919af583"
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
