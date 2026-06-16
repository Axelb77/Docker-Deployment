FROM golang:1.16

WORKDIR /app

COPY . .

RUN go build -o server

EXPOSE 8080

ENV PORT=8080
ENV REQUEST_ORIGIN=http://localhost:5001

CMD ["./server"]
