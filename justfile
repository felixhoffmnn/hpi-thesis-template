# Generate the template thumbnail from the example document
thumbnail:
    sed 's|#import "@preview/cleanified-hpi-thesis:0.2.0": \*|#import "../template/lib.typ": *|' example/main.typ > example/main.thumbnail.typ
    typst compile example/main.thumbnail.typ thumbnail.png --root . --format png --pages 1
    rm example/main.thumbnail.typ
