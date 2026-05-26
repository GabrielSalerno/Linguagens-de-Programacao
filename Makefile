TARGET = trabalho

all: $(TARGET)

$(TARGET): trabalho.hs FuncoesTrabalho.hs
	ghc -o $(TARGET) trabalho.hs

clean:
	rm -f *.o *.hi $(TARGET) *.exe
