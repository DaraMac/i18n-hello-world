set default-list := true

# Generate the langauge template file
extract-template:
    @xgettext --from-code=utf-8 src/i18n_hello_world/hello.py -o locales/base.pot

# Copy the language template to each lang directory
init-msg-catalog:
    msginit --no-translator -i locales/base.pot --locale=en_US.utf8 -o locales/en/LC_MESSAGES/hello.po
    msginit --no-translator -i locales/base.pot --locale=ga_IE.utf8 -o locales/ga/LC_MESSAGES/hello.po
    msginit --no-translator -i locales/base.pot --locale=it_IT.utf8 -o locales/it/LC_MESSAGES/hello.po

# Generate the translation files
compile-msg-catalog:
    msgfmt locales/en/LC_MESSAGES/hello.po -o locales/en/LC_MESSAGES/hello.mo
    msgfmt locales/ga/LC_MESSAGES/hello.po -o locales/ga/LC_MESSAGES/hello.mo
    msgfmt locales/it/LC_MESSAGES/hello.po -o locales/it/LC_MESSAGES/hello.mo

delete-all-i18n:
    @rm locales/base.pot locales/**/LC_MESSAGES/*.?o
