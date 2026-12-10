# __PROJECT__

Minimal C++17 skeleton: library, executable, GoogleTest, CTest, sanitizers,
install rules.

    ./scripts/bootstrap.sh
    USE_CONAN=0 ./scripts/bootstrap.sh   # use system GTest instead

Layout:

    include/__PROJECT__/   public headers
    src/                   implementation and main
    tests/                 GoogleTest suite
    cmake/                 installed package config
    scripts/               bootstrap and scaffolding
