class Libcore < Formula
  desc "C++ library of types and utilities shared across EduceLab projects"
  homepage "https://github.com/educelab/libcore"
  url "https://github.com/educelab/libcore/archive/refs/tags/v0.3.0-rc.3.tar.gz"
  sha256 "80c637876d1396b5bc2549744588d19206472d0b53e2139e15bbe26b95afe939"
  license "GPL-3.0-or-later"
  head "https://github.com/educelab/libcore.git", branch: "develop"

  bottle do
    root_url "https://ghcr.io/v2/educelab/code"
    manifest_sha256 "7fe6a124ced3eb24688b444847c0338d16067e9ab3e8a6592043ff5c3cd7da37"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "9500cccfc334a10b130a3da9ffe7a41f411fb60c6850927ca5ec6f6b91fc3a0f"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "78157c76e41b741b49394aaf6ace42ebc882b2d136ad196ddf9f800221818ade"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "80c3fa291a2c44c958f0c243533d280263361543f13afd11a02f3dc16b42a207"
  end

  depends_on "cmake" => [:build, :test]

  def install
    system "cmake", "-S", ".", "-B", "build",
                    "-DEDUCE_CORE_BUILD_DOCS=OFF",
                    "-DEDUCE_CORE_BUILD_EXAMPLES=OFF",
                    "-DEDUCE_CORE_BUILD_TESTS=OFF",
                    *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    (testpath/"test.cpp").write <<~EOS
      #include <educelab/core/Version.hpp>
      #include <educelab/core/types/Vec.hpp>
      #include <iostream>

      using namespace educelab;

      auto main() -> int {
        Vec3f a{1, 0, 0};
        Vec3f b{0, 1, 0};
        auto c = a.cross(b);
        if (c[0] != 0 || c[1] != 0 || c[2] != 1) {
          return 1;
        }
        std::cout << core::ProjectInfo::NameAndVersion() << std::endl;
        return 0;
      }
    EOS
    (testpath/"CMakeLists.txt").write <<~EOS
      cmake_minimum_required(VERSION 3.15)
      project(test CXX)
      find_package(EduceLabCore REQUIRED)
      add_executable(test test.cpp)
      target_link_libraries(test educelab::core)
    EOS
    system "cmake", "-S", testpath, "-B", "build",
                    "-DCMAKE_PREFIX_PATH=#{prefix}"
    system "cmake", "--build", "build"
    system "./build/test"
  end
end
