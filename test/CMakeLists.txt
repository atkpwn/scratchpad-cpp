add_executable(testScratch
  testScratch.cpp
)

add_test(NAME emptiness COMMAND testScratch)
