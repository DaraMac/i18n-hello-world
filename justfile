set default-list := true

# Generate the langauge template file
gen-template:
    @xgettext src/i18n_hello_world/hello.py -o locales/base.pot -d hello

# Copy the language template to each lang directory
copy-template:
    cp --update=none-fail ./locales/base.pot ./locales/en/LC_MESSAGES/hello.po
    cp --update=none-fail ./locales/base.pot ./locales/ga/LC_MESSAGES/hello.po
    cp --update=none-fail ./locales/base.pot ./locales/it/LC_MESSAGES/hello.po
