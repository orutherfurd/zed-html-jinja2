; HTML elements
(element (end_tag) @end) @indent
(script_element (end_tag) @end) @indent
(style_element (end_tag) @end) @indent

; Jinja block statements
(jinja_for_statement (end_statement) @end) @indent
(jinja_if_statement (end_statement) @end) @indent
(jinja_block_statement (end_statement) @end) @indent
(jinja_macro_statement (end_statement) @end) @indent
(jinja_with_statement (end_statement) @end) @indent
(jinja_filter_statement (end_statement) @end) @indent
(jinja_call_statement (end_statement) @end) @indent
(jinja_raw_statement (end_statement) @end) @indent
