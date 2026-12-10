.PHONY: install all build run fmt vet lint test generate clean

BUILD_DIR = build
BINARY_NAME = $(BUILD_DIR)/ghkit
VERSION ?= $(shell git describe --tags --always --dirty)

# Dev tool versions are pinned in mise.toml
install:
	mise install

all: generate fmt vet lint test build

build:
	mkdir -p $(BUILD_DIR)
	go build -ldflags "-X github.com/optiflowic/ghkit/cmd.version=$(VERSION)" -o $(BINARY_NAME) ./main.go

run:
	go run ./main.go

fmt:
	go fmt ./...
	golines --base-formatter=gofmt -w .

vet:
	go vet ./...

lint:
	golangci-lint run ./...
	gosec -quiet ./...

test:
	go test ./...

generate:
	go generate ./...

clean:
	rm -rf $(BUILD_DIR)
