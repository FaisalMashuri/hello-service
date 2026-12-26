FROM golang:1.25-alpine AS build
WORKDIR /src
COPY go.mod ./
COPY *.go ./
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/hello-service .

FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=build /out/hello-service /hello-service
EXPOSE 8080
ENTRYPOINT ["/hello-service"]
