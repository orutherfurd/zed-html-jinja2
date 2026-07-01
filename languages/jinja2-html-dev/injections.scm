; JavaScript inside <script> ... </script>
(script_element
  (raw_text) @injection.content
  (#set! injection.language "javascript"))

; CSS inside <style> ... </style>
(style_element
  ("raw_text") @injection.content
  (#set! injection.language "css"))
