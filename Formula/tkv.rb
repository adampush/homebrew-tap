class Tkv < Formula
  desc "Graph-aware task management TUI for tk ticket projects"
  homepage "https://github.com/adampush/ticket_viewer"
  url "https://github.com/adampush/ticket_viewer/archive/5e3b9eda6747464906ad9c7ed5728b40bee2c2a1.tar.gz"
  version "0.14.4"
  sha256 "7579278f356be87f0b4cc8ca84dbfd30cf04c1ef965c09ffd7ee4b2c715f8b63"
  license "MIT"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X github.com/adampush/ticket_viewer/pkg/version.version=v#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/bv"
  end

  test do
    output = shell_output("#{bin}/tkv --version")
    assert_match "v", output
  end
end