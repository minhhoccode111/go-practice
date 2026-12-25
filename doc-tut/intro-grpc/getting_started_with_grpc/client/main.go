package main

import (
	"context"
	"fmt"
	"log"
	"os"
	"time"

	pb "intro-grpc/getting_started_with_grpc/v1"

	"google.golang.org/grpc"
	"google.golang.org/grpc/credentials/insecure"
	"google.golang.org/grpc/status"
)

func main() {
	name := "World"
	if len(os.Args) > 1 {
		name = os.Args[1]
	}
	conn, err := grpc.NewClient(
		"localhost:50051",
		grpc.WithTransportCredentials(insecure.NewCredentials()),
	)
	if err != nil {
		log.Fatalf("new client: %v", err)
	}
	defer conn.Close()
	client := pb.NewGreeterServiceClient(conn)
	ctx, cancel := context.WithTimeout(context.Background(), 1*time.Second)
	defer cancel()

	resp1, err := client.SayHello(ctx, &pb.SayHelloRequest{Name: name})
	if err != nil {
		if st, ok := status.FromError(err); ok {
			log.Fatalf("SayHello failed: code=%s, message=%s", st.Code(), st.Message())
		}
		log.Fatalf("SayHello failed: %v", err)
	}
	fmt.Println(resp1.GetMessage())

	resp2, err := client.SayHelloAgain(ctx, &pb.SayHelloAgainRequest{Name: name})
	if err != nil {
		if st, ok := status.FromError(err); ok {
			log.Fatalf("SayHelloAgain failed: code=%s, message=%s", st.Code(), st.Message())
		}
		log.Fatalf("SayHelloAgain failed: %v", err)
	}
	fmt.Println(resp2.GetMessage())
}
