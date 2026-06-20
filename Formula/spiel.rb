class Spiel < Formula
  desc "Spiel Engine CLI — single entrypoint for the Spiel Engine"
  homepage "https://github.com/ShayanSpiel/TheSpielEngine"
  url "https://github.com/ShayanSpiel/TheSpielEngine/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "df3c0f10d9dd9da4a4c5b2c030f4d26f0a152694cdd7812f6123a603558e362e"
  license "MIT"
  version "0.1.0"

  depends_on "python@3.11"

  def install
    bin.install "scripts/bin/spiel" => "spiel"
  end

  def caveats
    <<~EOS
      The Spiel Engine requires a vault directory to be configured.
      Set VAULT_DIR in ~/.config/opencode/.env:
        echo 'VAULT_DIR=/path/to/vault' >> ~/.config/opencode/.env

      Or create a .spiel-vault file in your project:
        echo 'VAULT_DIR=/path/to/vault' > .spiel-vault
    EOS
  end

  test do
    system "#{bin}/spiel", "--version"
  end
end