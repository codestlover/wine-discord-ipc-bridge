# optional flags that make the stripped binary smaller
EXTRAFLAGS = -D__USE_MINGW_ANSI_STDIO=0 -Wl,--disable-reloc-section -fno-asynchronous-unwind-tables -O2

# -static-libstdc++ -static-libgcc: the C++ build must not depend on
# libgcc_s_dw2-1.dll / libstdc++-6.dll -- those are absent from a Wine prefix,
# so a dynamically-linked build fails to start under Wine/Proton.
winediscordipcbridge.exe: main.cpp
	i686-w64-mingw32-g++ $(EXTRAFLAGS) -masm=intel -std=c++20 -static-libstdc++ -static-libgcc main.cpp -o winediscordipcbridge

.PHONY: clean
clean:
	rm -f winediscordipcbridge.exe
