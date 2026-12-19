class FibreRecorder < Formula
  desc "IPTV recorder for Fibre Tuner and other apps"
  homepage "https://github.com/ralph/fibre-recorder"
  license "Apache-2.0"
  url "https://github.com/ralph/fibre-recorder/releases/download/v0.1.0/fibre-recorder_0.1.0_macos.tar.gz"
  sha256 "4f6bd96488a92a4454004455703d0b6eb13df467465e098bf16d5a3d3e4bcbe0"

  depends_on "ffmpeg"
  depends_on :macos

  def install
    bin.install "fibre-recorder"
  end

  def caveats
    <<~EOS
      Once Fibre Recorder is running, get a code for Fibre Tuner:
        fibre-recorder pair
      Recordings are saved in ~/Movies/Fibre Recorder.
    EOS
  end

  service do
    run [opt_bin/"fibre-recorder", "serve"]
    keep_alive true
    environment_variables PATH: std_service_path_env
    log_path var/"log/fibre-recorder.log"
    error_log_path var/"log/fibre-recorder.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fibre-recorder version")
  end
end
