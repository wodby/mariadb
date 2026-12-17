# Official MariaDB image pins for the Ubuntu variant. Each digest identifies
# the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := mariadb
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_11.4.14 := sha256:a106fece95d9c406df814614fb6c7922df0687a04b38810c794223e12758eca0
BASE_IMAGE_DIGEST_11.8.10 := sha256:2b25eed044d8a905fc485627cd479a424b44561ae5f5a39b63cc3e89edbb20d8
BASE_IMAGE_DIGEST_12.3.4 := sha256:b34e1f2b9d369e43e98f3345357ad009bbbe05ccba97c83f1ee616b6f614d021

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update ubuntu/base-images.mk))
