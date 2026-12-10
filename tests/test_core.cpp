#include <gtest/gtest.h>

#include "__PROJECT__/core.h"

TEST(Core, Answer) { EXPECT_EQ(__PROJECT__::answer(), 42); }
