; ---------------------------------------------------------------------------
; HTML
; ---------------------------------------------------------------------------
(doctype) @constant

(tag_name) @tag
(erroneous_end_tag_name) @tag

(attribute_name) @attribute
[
  (attribute_value)
  (quoted_attribute_value)
] @string

(entity) @constant.character.escape

(html_comment) @comment

[
  "<"
  ">"
  "</"
  "/>"
  "<!"
] @punctuation.bracket

"=" @punctuation.delimiter

; ---------------------------------------------------------------------------
; Jinja — comments & delimiters
; ---------------------------------------------------------------------------
(jinja_comment) @comment
(jinja_line_comment) @comment

; Covers {{ }}, {# #}, {% %} and the line-statement `%` marker (aliased to
; "jinja_statement_start" in the grammar).
[
  "{{"
  "}}"
  "{#"
  "#}"
  "jinja_statement_start"
  "jinja_statement_end"
] @punctuation.special

[
  "keyword"
  "_keyword"
] @keyword

; ---------------------------------------------------------------------------
; Jinja — decomposed expression interior
; Patterns are ordered low→high priority (Zed: last match wins). The bare
; identifier is the fallback; dotted attributes and filter names override it.
; ---------------------------------------------------------------------------
(jinja_string) @string
(jinja_number) @number
(jinja_boolean) @boolean
(jinja_none) @constant.builtin
(jinja_operator) @operator
(jinja_filter "|" @operator)

(jinja_identifier) @variable
(jinja_attribute name: (jinja_identifier) @property)
(jinja_filter name: (jinja_identifier) @function)
(jinja_test name: (jinja_identifier) @function)
