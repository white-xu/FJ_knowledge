# 打包 app bundle 上传 google
# build-number 需要根据当前google play版本递增
flutter build appbundle --release --build-number $1 --flavor google --dart-define=ENV=prod