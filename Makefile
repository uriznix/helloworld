.PHONY: clean test

hello: hello.c
	cc -std=c99 -pedantic -Wall -o hello hello.c

clean:
	rm -f hello

test: hello
	@output=$$(./hello && printf '.') && test "$$output" = "$$(printf 'Hello, World!\n.')"
