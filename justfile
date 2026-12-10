set default-list := true

gen-template:
    @xgettext -d hello -o locales/base.pot src/i18n_hello_world/hello.py

copy-template: gen-template
    @cp ./locales/base.pot ./locales/en/LC_MESSAGES/hello.po
