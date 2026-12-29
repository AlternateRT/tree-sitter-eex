package tree_sitter_eex_test

import (
	"testing"

	tree_sitter "github.com/tree-sitter/go-tree-sitter"
	tree_sitter_eex "github.com/AlternateRT/tree-sitter-eex/bindings/go"
)

func TestCanLoadGrammar(t *testing.T) {
	language := tree_sitter.NewLanguage(tree_sitter_eex.Language())
	if language == nil {
		t.Errorf("Error loading EEx grammar")
	}
}
