# Must match the Lambda function architecture: arm64 or amd64 (x86_64).
ARCH ?= arm64
BUILD_ENVS = GOARCH=$(ARCH) GOOS=linux CGO_ENABLED=0

.PHONY: aws_lambda test

aws_lambda:
	${BUILD_ENVS} go build -trimpath -ldflags="-s -w" -tags lambda.norpc -o bootstrap cmd/main.go
	rm -f archive.zip
	zip archive.zip bootstrap

test:
	go test -race ./...
