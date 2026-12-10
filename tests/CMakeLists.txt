find_package(GTest REQUIRED)
include(GoogleTest)

add_executable(__PROJECT___tests test_core.cpp)
target_link_libraries(__PROJECT___tests PRIVATE
  __PROJECT__::__PROJECT__ GTest::gtest_main)
gtest_discover_tests(__PROJECT___tests PROPERTIES TIMEOUT 30)
