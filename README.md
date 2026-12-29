# Tree-sitter EEx

[Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar and parser for [EEx](https://eex.hexdocs.pm/EEx.html) (Embedded Elixir).

For HEEx support, see [tree-sitter-heex](https://github.com/phoenixframework/tree-sitter-heex).

## Installation

### Requirements
* [NodeJS](https://nodejs.org/en/) LTS
* [mise](https://mise.jdx.dev/) (optional)
* [Docker](https://www.docker.com/) (optional)

See [Creating Parsers](https://tree-sitter.github.io/tree-sitter/creating-parsers) for more information.

### Usage
1. Clone this repository:
```sh
git clone https://github.com/AlternateRT/tree-sitter-eex.git
```

2. (Optional) Install NodeJS via mise:
```sh
cd tree-sitter-eex
mise install
```

3. Install npm dependencies:
```sh
npm install
```

4. Run the tests:
```sh
npm test
```

5. Run the code formatter:
```sh
npm run format
```

6. (Optional) Update the tests (useful when contributing):
```sh
npm run update_test
```

7. (Optional) Run the web playground (requires Docker):
```sh
npm run playground
```

See [Using Parsers](https://tree-sitter.github.io/tree-sitter/using-parsers) for more information.

## Editor Support

* [Neovim](https://neovim.io/) via [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
* [Helix](https://helix-editor.com/)
* [Zed](https://zed.dev/) via the [Elixir extension](https://zed.dev/extensions/elixir)
