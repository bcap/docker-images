variable "TAG" {
  default = "latest"
}

group "default" {
  targets = ["base", "netshoot", "base-ai", "ai-cuda", "ai-rocm"]
}

target "base" {
  context = "images/base/"
  tags = ["bcap/base:${TAG}"]
  platforms = ["linux/amd64"]
}

target "netshoot" {
  context = "images/netshoot/"
  tags = ["bcap/netshoot:${TAG}"]
  platforms = ["linux/amd64"]
  contexts = {
    "bcap/base" = "target:base"
  }
}

target "base-ai" {
  context = "images/ai/"
  tags = ["bcap/base-ai:${TAG}"]
  platforms = ["linux/amd64"]
  contexts = {
    "bcap/base" = "target:base"
  }
}

target "ai-cuda" {
  context = "images/ai/cuda/"
  tags = ["bcap/ai:cuda-${TAG}"]
  platforms = ["linux/amd64"]
  contexts = {
    "bcap/base-ai" = "target:base-ai"
  }
}

target "ai-rocm" {
  context = "images/ai/rocm/"
  tags = ["bcap/ai:rocm-${TAG}"]
  platforms = ["linux/amd64"]
  contexts = {
    "bcap/base-ai" = "target:base-ai"
  }
}