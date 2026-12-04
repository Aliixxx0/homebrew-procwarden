class Procwarden < Formula
  desc "A memory warden for AI coding sessions on macOS"
  homepage "https://github.com/Aliixxx0/ProcWarden"
  # license "..." # add a LICENSE file to the ProcWarden repo and set it here
  url "https://github.com/Aliixxx0/ProcWarden.git",
      tag:      "v0.2.0",
      revision: "a46b982b02f5d33eb32d0802bd4068166ed74ab3"
  version "0.2.0"
  head "https://github.com/Aliixxx0/ProcWarden.git", branch: "ProcWarden"

  depends_on "cmake" => :build

  def install
    system "cmake", "--preset", "release"
    system "cmake", "--build", "--preset", "release"
    bin.install "build/release/bin/procwarden",
                "build/release/bin/procwardend",
                "build/release/bin/pw-sim",
                "build/release/bin/pw-eval"
  end

  def caveats
    <<~EOS
      `procwarden install` installs graphify automatically if it is missing and
      updates it in place if it is already present, then asks whether to run on
      every session or only specific agents (Claude Code / Codex / OpenCode).
      Inside each project:

        procwarden init --storage local
        procwarden install
        procwarden run -- <your-agent>
    EOS
  end

  test do
    assert_match "ProcWarden", shell_output("#{bin}/procwarden --help")
  end
end
