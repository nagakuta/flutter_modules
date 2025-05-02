# Base image
FROM dart:3.3-sdk

# Maintainer
LABEL maintainer="nagakuta <nagakuta0314+github@gmail.com>"

# Workdir
WORKDIR /workspace

# Activate Dart dependencies
RUN dart pub global activate fvm \<4.0.0 --verbose
