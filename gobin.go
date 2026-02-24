package main

import (
	"fmt"
	"os"
	"golang.org/x/text/cases"
	"golang.org/x/text/language"
)

func main() {
	os.WriteFile(os.Args[1], []byte(fmt.Sprintf("%s", cases.Title(language.English).String("SOME_STRING"))), 0644)
}
