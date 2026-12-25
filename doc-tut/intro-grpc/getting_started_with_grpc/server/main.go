package main

import (
	"context"
	"log"
	"net"

	pb "intro-grpc/getting_started_with_grpc/v1"

	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/reflection"
	"google.golang.org/grpc/status"
)

type greeterServer struct {
	pb.UnimplementedGreeterServiceServer
}

func (s *greeterServer) SayHello(ctx context.Context, req *pb.SayHelloRequest) (*pb.SayHelloResponse, error) {
	if req.GetName() == "" {
		return nil, status.Error(codes.InvalidArgument, "Name is required")
	}
	return &pb.SayHelloResponse{Message: "Hello, " + req.GetName() + "!"}, nil
}

func (s *greeterServer) SayHelloAgain(ctx context.Context, req *pb.SayHelloAgainRequest) (*pb.SayHelloAgainResponse, error) {
	if req.GetName() == "" {
		return nil, status.Error(codes.InvalidArgument, "Name is required")
	}
	return &pb.SayHelloAgainResponse{Message: "Hello again, " + req.GetName() + "!"}, nil
}

func main() {
	lis, err := net.Listen("tcp", ":50051")
	if err != nil {
		log.Fatalf("listen: %v", err)
	}

	srv := grpc.NewServer()
	pb.RegisterGreeterServiceServer(srv, &greeterServer{})
	reflection.Register(srv)
	log.Println("gRPC server listening on :50051")
	if err := srv.Serve(lis); err != nil {
		log.Fatalf("serve: %v", err)
	}
}
