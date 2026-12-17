# Base image inputs shared by local builds and CI. Each digest identifies the complete
# multi-platform image index. Ordinary images build on the ASP.NET Core runtime and -dev
# images on the .NET SDK whose runtime is the same patch release.
BASE_IMAGE_VERSION_SUFFIX := -alpine3.25
RUNTIME_BASE_IMAGE_REPOSITORY := mcr.microsoft.com/dotnet/aspnet
SDK_BASE_IMAGE_REPOSITORY := mcr.microsoft.com/dotnet/sdk

BASE_IMAGE_DIGEST_aspnet_10.0.16-alpine3.25 := sha256:1a4be4c6917001c0b73a6274eaac9527babfc805d9b8bc9e2922a7b515daef8d
BASE_IMAGE_DIGEST_sdk_10.0.405-alpine3.25 := sha256:13358777d2b00b97ba6b357a97a16907f57a87c36755c8acc78870a0a12f367c

# Fail before building when a version or variant has no reviewed pin.
pinned_image = $(1):$(2)@$(or $(BASE_IMAGE_DIGEST_$(notdir $(1))_$(2)),$(error No base image digest for $(1):$(2); update base-images.mk))
RUNTIME_IMAGE = $(call pinned_image,$(RUNTIME_BASE_IMAGE_REPOSITORY),$(DOTNET_VER)$(BASE_IMAGE_VERSION_SUFFIX))
SDK_IMAGE = $(call pinned_image,$(SDK_BASE_IMAGE_REPOSITORY),$(DOTNET_SDK_VER)$(BASE_IMAGE_VERSION_SUFFIX))
BASE_IMAGE = $(if $(DOTNET_DEV),$(SDK_IMAGE),$(RUNTIME_IMAGE))
