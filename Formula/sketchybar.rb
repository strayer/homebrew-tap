class Sketchybar < Formula
  env :std
  desc "Custom macOS statusbar with shell plugin, interaction and graph support"
  homepage "https://github.com/FelixKratz/SketchyBar"
  # Upstream parent of the original macOS 27 fix, four commits after v2.24.1.
  url "https://github.com/FelixKratz/SketchyBar/archive/a18fc9488d14cba1f15f2c95e61822dc01b2d032.tar.gz"
  version "2.24.1"
  sha256 "8d37253e8de866649807a5ffe8df4575bccc129ad8fba2bca270b97338310456"
  license "GPL-3.0-only"
  revision 2
  version_scheme 1 # Migrate from 2.24.1-fix852.3_1.

  livecheck do
    skip "verify both patches before updating the pinned upstream commit"
  end

  # Let clicks reach the bar while the macOS 27 menu bar is hidden (FelixKratz/SketchyBar#852).
  patch do
    url "https://github.com/strayer/SketchyBar/commit/dd43bf67dde4f5f9b31509d3ab85a37158d26777.patch?full_index=1"
    sha256 "496ce977222e4bda31d05684c17acbd672112260a0c9eceec59e8125ef74f2ba"
  end

  # Restore global mouse exits through popup rows (FelixKratz/SketchyBar#907).
  patch do
    url "https://github.com/januz/SketchyBar/commit/f3a32c1d10887d206fc8602646c521205444f2b3.patch?full_index=1"
    sha256 "4cc8641379e2cf5f266f9c1cef6e03660b95f5bfef0115c5d6814c7604f44ad6"
  end

  def install
    ENV.delete("CFLAGS")
    ENV.delete("LDFLAGS")
    ENV.delete("CXXFLAGS")
    (var/"log/sketchybar").mkpath
    system "make"

    system "codesign", "--force", "-s", "-", "#{buildpath}/bin/sketchybar"
    bin.install "bin/sketchybar"
    (pkgshare/"examples").install "sketchybarrc"
    (pkgshare/"examples").install "plugins/"

    # Man pages come from the upstream documentation site, as in felixkratz/formulae.
    system "curl", "https://felixkratz.github.io/SketchyBar/documentation.tar.gz",
           "-o", "#{buildpath}/documentation.tar.gz"
    system "tar", "-xzf", "#{buildpath}/documentation.tar.gz", "-C", buildpath
    man1.install "sketchybar.1"
    man5.install Dir["sketchybar*.5"]
  end

  def caveats
    <<~EOS
      This build fixes menu bar clicks on macOS 27 (#852) and hover popup exits (#864).
      Setting topmost=off keeps the revealed menu bar usable.

      To return to the upstream release:
        brew services stop sketchybar
        brew uninstall sketchybar
        brew install felixkratz/formulae/sketchybar
        brew services start sketchybar
    EOS
  end

  service do
    run opt_bin/"sketchybar"
    environment_variables PATH: std_service_path_env, LANG: "en_US.UTF-8"
    keep_alive true
    process_type :interactive
    log_path var/"log/sketchybar/sketchybar.out.log"
    error_log_path var/"log/sketchybar/sketchybar.err.log"
  end

  test do
    assert_match "sketchybar-v2.24.1", shell_output("#{bin}/sketchybar --version")
  end
end
