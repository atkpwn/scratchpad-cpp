[group('dev')]
configure preset="debug":
    cmake --preset {{preset}}

[group('dev')]
build preset="debug": configure
    cmake --build --preset {{preset}} -j $(nproc)

[group('dev')]
run preset="debug": (build preset)
    ./build/{{preset}}/src/scratch

[group('dev')]
rebuild: clean build

clean:
    rm -rf build
