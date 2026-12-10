set default-list := true

# Generate the langauge template file
gen-template:
    @xgettext --from-code=utf-8 src/i18n_hello_world/hello.py -o locales/base.pot

# Copy the language template to each lang directory
copy-template:
    cp --update=none-fail locales/base.pot locales/en/LC_MESSAGES/hello.po
    cp --update=none-fail locales/base.pot locales/ga/LC_MESSAGES/hello.po
    cp --update=none-fail locales/base.pot locales/it/LC_MESSAGES/hello.po
# Actually want to use msginit here I think
#
# https://stackoverflow.com/questions/37290384/no-charset-indication-in-pot-file-after-a-pygettext-extraction try the sed command from here too

# Generate the translation files
gen-trans:
    msgfmt locales/en/LC_MESSAGES/hello.po -o locales/en/LC_MESSAGES/hello.mo
    msgfmt locales/ga/LC_MESSAGES/hello.po -o locales/ga/LC_MESSAGES/hello.mo
    msgfmt locales/it/LC_MESSAGES/hello.po -o locales/it/LC_MESSAGES/hello.mo
