set working-directory := '..'

check:
    rubocop

fix:
    rubocop --autocorrect
