module.exports = grammar({
  name: "eex",

  rules: {
    fragment: ($) => repeat($._node),

    _node: ($) => choice($.text, $.comment, $.directive),

    directive: ($) =>
      seq(
        choice("<%", "<%=", "<%%", "<%%="),
        prec.left(
          seq(
            optional(
              choice(
                $.partial_expression_value,
                $.ending_expression_value,
                $.expression_value
              )
            ),
            "%>"
          )
        )
      ),

    comment: ($) => choice($._bang_comment, $._hash_comment),

    _bang_comment: ($) =>
      seq("<%!--", prec.left(seq(repeat(/[^-]+|-/), "--%>"))),

    _hash_comment: ($) => seq("<%#", prec.left(seq(repeat($._code), "%>"))),

    expression_value: ($) => repeat1($._code),

    partial_expression_value: ($) =>
      seq(
        repeat($._code),
        choice("do", "catch", "rescue", "after", "else", "->"),
        optional(seq("#", repeat($._code)))
      ),

    ending_expression_value: ($) => seq(/end[\)\]\}]*/, repeat($._code)),

    _code: ($) => /[^%\s]+|[%\s]/,

    text: ($) => prec.right(repeat1(/[^<]+|</)),
  },
});
