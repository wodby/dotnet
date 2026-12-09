# Base image inputs shared by local builds and CI. Each digest identifies the complete
# multi-platform image index. Ordinary images build on the ASP.NET Core runtime and -dev
# images on the .NET SDK whose runtime is the same patch release.
BASE_IMAGE_VERSION_SUFFIX := -alpine3.25
RUNTIME_BASE_IMAGE_REPOSITORY := mcr.microsoft.com/dotnet/aspnet
SDK_BASE_IMAGE_REPOSITORY := mcr.microsoft.com/dotnet/sdk

BASE_IMAGE_DIGEST_aspnet_10.0.16-alpine3.25 := sha256:3ba74c4b828c5a814f17b7089997ad2f03833b660349d0e2b1f6ef986260026a
BASE_IMAGE_DIGEST_sdk_10.0.405-alpine3.25 := sha256:387c6d03fd3d1c40cbed7278696f4d14707462572cced757781090524d007048

# Fail before building when a version or variant has no reviewed pin.
pinned_image = $(1):$(2)@$(or $(BASE_IMAGE_DIGEST_$(notdir $(1))_$(2)),$(error No base image digest for $(1):$(2); update base-images.mk))
RUNTIME_IMAGE = $(call pinned_image,$(RUNTIME_BASE_IMAGE_REPOSITORY),$(DOTNET_VER)$(BASE_IMAGE_VERSION_SUFFIX))
SDK_IMAGE = $(call pinned_image,$(SDK_BASE_IMAGE_REPOSITORY),$(DOTNET_SDK_VER)$(BASE_IMAGE_VERSION_SUFFIX))
BASE_IMAGE = $(if $(DOTNET_DEV),$(SDK_IMAGE),$(RUNTIME_IMAGE))
