# Answer Q86. Remove a secret baked into the image

FROM golang:1.23 AS build
    WORKDIR /src
    COPY . .
    RUN CGO_ENABLED=0 go build -o /app .

    FROM gcr.io/distroless/static:nonroot
    COPY --from=build /app /app
    USER 65532
    ENTRYPOINT ["/app"]

Supply the token at runtime from a Secret. If the build needs it, use `RUN --mount=type=secret`. Deleting it in a later layer does not remove it.
