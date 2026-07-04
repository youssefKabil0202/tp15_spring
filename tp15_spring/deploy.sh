#!/bin/bash

echo "========================================="
echo "Spring Boot Docker Deployment"
echo "========================================="

# Step 1: Clean and build the Spring Boot application
echo "Step 1: Building Spring Boot application..."
mvn clean package

if [ $? -ne 0 ]; then
    echo "❌ Maven build failed. Please check your code."
    exit 1
fi
echo "✅ Build successful!"

# Step 2: Build Docker image
echo "Step 2: Building Docker image..."
docker build -t ens/springdocker:1.0 .

if [ $? -ne 0 ]; then
    echo "❌ Docker image build failed."
    exit 1
fi
echo "✅ Docker image built successfully!"

# Step 3: Verify image
echo "Step 3: Verifying Docker images..."
docker images | grep ens/springdocker

# Step 4: Run with Docker Compose
echo "Step 4: Starting containers with Docker Compose..."
docker-compose up -d

# Step 5: Check status
echo "Step 5: Checking running containers..."
sleep 5
docker ps

echo ""
echo "========================================="
echo "✅ Deployment Complete!"
echo "========================================="
echo "Application URL: http://localhost:8080"
echo "Health Check: http://localhost:8080/api/users/health"
echo "Users API: http://localhost:8080/api/users"
echo ""
echo "Useful commands:"
echo "  - View logs: docker-compose logs -f"
echo "  - Stop containers: docker-compose down"
echo "  - Check container status: docker ps"
echo "========================================="