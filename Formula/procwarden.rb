class Procwarden < Formula
  desc "A memory warden for AI coding sessions on macOS"
  homepage "https://github.com/Aliixxx0/ProcWarden"
  # license "..." # add a LICENSE file to the ProcWarden repo and set it here
  url "https://github.com/Aliixxx0/ProcWarden.git",
      tag:      "v0.1.0",
      revision: "b632f3f5964da51226af116bceaa13624b1538a2"
  version "0.1.0"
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
      ProcWarden needs graphify for `procwarden install` (the editor panel reads
      graphify-out/GRAPH_REPORT.md). Install graphify first, then inside each
      project:

        procwarden init --storage local
        procwarden install
        procwarden run -- <your-agent>
    EOS
  end

  test do
    assert_match "ProcWarden", shell_output("#{bin}/procwarden --help")
  end
end
