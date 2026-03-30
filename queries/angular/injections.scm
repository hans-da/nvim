(interpolation
  (interpolation_expression) @injection.content
  (#set! injection.combined)
  (#set! injection.language "typescript"))

(template_call
  (template_argument
    (template_expression) @injection.content
    (#set! injection.combined)
    (#set! injection.language "typescript")))

(attribute
  (attribute_value) @injection.content
  (#set! injection.combined)
  (#set! injection.language "typescript"))

(element
  (attribute
    (attribute_value) @injection.content
    (#set! injection.combined)
    (#set! injection.language "typescript")))

((attribute_value) @injection.content
  (#set! injection.combined)
  (#set! injection.language "typescript"))
