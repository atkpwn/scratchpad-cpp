[group('dev')]
configure preset="debug":
    cmake --preset {{preset}}

[group('dev')]
build preset="debug": configure
    cmake --build --preset {{preset}} --parallel $(nproc)

[group('dev')]
test preset="debug": build
    ctest --preset {{preset}} --parallel $(nproc)

[group('dev')]
run preset="debug": (build preset)
    ./build/{{preset}}/src/scratch

[group('dev')]
rebuild: clean build

clean:
    rm -rf build
