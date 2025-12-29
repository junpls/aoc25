# install community std lib
rm -rf ./deps/std
git clone https://github.com/koka-community/std.git ./deps/std && git -C deps/std checkout d987e13f58d29531ad1460d5f1810b3898ee30c4
ln -sf ./deps/std ./std
