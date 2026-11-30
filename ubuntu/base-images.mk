# Official MariaDB image pins for the Ubuntu variant. Each digest identifies
# the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := mariadb
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_11.4.14 := sha256:3142de550b6cd60c30636e2b260eb2f923fe10a5675e88dc86a8ea09eacda8c5
BASE_IMAGE_DIGEST_11.8.10 := sha256:73c35e8483b56390cc98f8d6d9840244bd03c929aea7109490641b9389a18088
BASE_IMAGE_DIGEST_12.3.4 := sha256:7a6c5d2070f93bb2b233ca818e46dc5ae2f25dd655f794e5216e36dba2d114a3

# Fail before building when a version has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update ubuntu/base-images.mk))
