# Official MariaDB image pins for the Ubuntu variant. Each digest identifies
# the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := mariadb
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_11.4.14 := sha256:221c31c85c2243416cd7067326bc803694243bcf1d1edd3e655bee3e3124a476
BASE_IMAGE_DIGEST_11.8.10 := sha256:f9c8e1499321d4fef75cd16828bfa6e64a108710ab50c27a27e27812f22afc24
BASE_IMAGE_DIGEST_12.3.4 := sha256:627879448e584e4483ca080e2278c504e222324a745185b4e313a4e9a5ae3bba

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update ubuntu/base-images.mk))
