# Made by scripts/release/stores.sh in https://github.com/OpenTodoApp/OpenTodoWall: do not edit by hand.
class OpentodoWall < Formula
  desc "Self-hosted walls for pictures, notes, links and tasks"
  homepage "https://wall.open-todo.app"
  version "0.1.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoWall/releases/download/v0.1.0/opentodowall-darwin-arm64"
      sha256 "de30e227bdaed107f8c4c65a4246ff66a7a02b7321b02ee22bee908128db13a4"
      resource "otw" do
        url "https://github.com/OpenTodoApp/OpenTodoWall/releases/download/v0.1.0/otw-darwin-arm64"
        sha256 "83293cf039da0940f722decdf891512fff04f402d6d42d9ffa14f5c27bfdaa71"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoWall/releases/download/v0.1.0/opentodowall-darwin-amd64"
      sha256 "8f8be8513dd57fb2f9fecea5a8c4f8260456a873e8a9c025875f71b9203f3ef4"
      resource "otw" do
        url "https://github.com/OpenTodoApp/OpenTodoWall/releases/download/v0.1.0/otw-darwin-amd64"
        sha256 "31a0d8084b86311c9e8a57931bc6f6413088c1aab102aadf286053f6ab136bbd"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/OpenTodoApp/OpenTodoWall/releases/download/v0.1.0/opentodowall-linux-arm64"
      sha256 "39e5e69c9bfdaaecc68f5095dda91e1dbb3fd10a9327f5025477dfc9b047a4d3"
      resource "otw" do
        url "https://github.com/OpenTodoApp/OpenTodoWall/releases/download/v0.1.0/otw-linux-arm64"
        sha256 "4cbaf3773be437ec48e17c9067997800c6f47d80cad868351e3fcfaf56a680d6"
      end
    end
    on_intel do
      url "https://github.com/OpenTodoApp/OpenTodoWall/releases/download/v0.1.0/opentodowall-linux-amd64"
      sha256 "95cd276306efc67635a4dd984d17f8807944c8456f88eda0547c5d9ef29959bd"
      resource "otw" do
        url "https://github.com/OpenTodoApp/OpenTodoWall/releases/download/v0.1.0/otw-linux-amd64"
        sha256 "558b61925c5cbd5fbf4566913fda0ab22f3db865a349d6feaee81e956f52c0a1"
      end
    end
  end

  def install
    bin.install Dir["opentodowall-*"].first => "opentodowall"
    resource("otw").stage { bin.install Dir["otw-*"].first => "otw" }
    chmod 0555, [bin/"opentodowall", bin/"otw"]
  end

  def caveats
    <<~EOS
      Start it with: brew services start opentodo-wall
      Then open http://localhost:8083 and make your account with the code in the log:
        grep code= #{var}/log/opentodo-wall.log
    EOS
  end

  service do
    run opt_bin/"opentodowall"
    environment_variables OTW_DATA_DIR: var/"opentodo-wall", OTW_ADDR: "127.0.0.1:8083"
    keep_alive true
    log_path var/"log/opentodo-wall.log"
    error_log_path var/"log/opentodo-wall.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/opentodowall version")
    assert_match version.to_s, shell_output("#{bin}/otw version")
  end
end
