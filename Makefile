.DEFAULT_GOAL := help
.PHONY: help
help:  ## Отображение данного сообщения help
	@awk 'BEGIN {FS = ":.*##"; printf "\nUsage:\n  make \033[36m<target>\033[0m\n\nTargets:\n"} /^[a-zA-Z_-]+:.*?##/ { printf "  \033[36m%-10s\033[0m %s\n", $$1, $$2 }' $(MAKEFILE_LIST)


.PHONY: proto_inst
proto_inst: ## Установить пакеты proto
	go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
	go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest

.PHONY: gen
gen: ## Сгенерировать proto файлы
	GOBIN=$$(go env GOBIN) && \
		PATH="$$PATH:$${GOBIN:-$$(go env GOPATH)/bin}" protoc -I proto proto/sso/*.proto \
		--go_out=./gen/go/ \
		--go_opt=paths=source_relative \
		--go-grpc_out=./gen/go/ \
		--go-grpc_opt=paths=source_relative
