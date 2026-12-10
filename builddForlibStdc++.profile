[settings]
os=Linux
arch=x86_64
compiler=clang
compiler.version=17
# Must be libstdc++11, not libstdc++: Conan maps the latter to
# _GLIBCXX_USE_CXX11_ABI=0, while Ubuntu 22.04's Qt 5.15.3, GTest and a default
# consumer build use the new ABI. ClientConfig, ScopeChannelConfig and RichError
# all contain std::string, so a mixed ABI corrupts their layout across the
# static-library boundary. Re-run `conan install` after changing this setting.
compiler.libcxx=libstdc++11
compiler.cppstd=17
build_type=Debug

[conf]
tools.build:cflags=["-fno-lto"]
tools.build:cxxflags=["-fno-lto", "--gcc-install-dir=/usr/lib/gcc/x86_64-linux-gnu/11"]
tools.build:exelinkflags=["-fno-lto", "-L/usr/lib/gcc/x86_64-linux-gnu/11", "-Wl,-rpath,/usr/lib/gcc/x86_64-linux-gnu/11"]
tools.build:sharedlinkflags=["-fno-lto", "-L/usr/lib/gcc/x86_64-linux-gnu/11", "-Wl,-rpath,/usr/lib/gcc/x86_64-linux-gnu/11"]
tools.build:compiler_executables={"c": "/usr/bin/clang-17", "cpp": "/usr/bin/clang++-17"}

[buildenv]
CC=clang-17
CXX=clang++-17