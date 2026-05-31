TARGET = trabalho

all: $(TARGET)

$(TARGET): trabalho.hs
	ghc -o $(TARGET) trabalho.hs

clean:
	rm -f *.o *.hi $(TARGET) *.exe
