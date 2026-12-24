class Hls < Formula
  desc "Video converter for HLS format"
  homepage "https://github.com/kract/homebrew-hls"
  url "https://github.com/kract/homebrew-hls/archive/refs/tags/v0.0.2.tar.gz"
  sha256 "8065868dbb884aa9fecdf913356afdb52a38c984ab376e4919b947b6f99689f3"
  version "0.0.2"

  depends_on "ffmpeg"

  def install
    bin.install "bin/hls"
  end

  test do
    system "#{bin}/hls", "--help"
  end
end
