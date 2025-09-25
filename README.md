# Rails Microservices Architecture

## Services

- **Gateway** (Port 3000): API Gateway that routes requests to appropriate services
- **User Service** (Port 3001): Manages user data and operations
- **Order Service** (Port 3002): Manages orders with user validation

## Architecture

```
Client → Gateway → User Service
              ↘ Order Service
```

## API Endpoints

### Gateway (localhost:3000)
- `GET /api/v1/users` - List all users
- `POST /api/v1/users` - Create user
- `GET /api/v1/orders` - List all orders
- `POST /api/v1/orders` - Create order

### User Service (localhost:3001)
- `GET /users` - List users
- `POST /users` - Create user

### Order Service (localhost:3002)
- `GET /orders` - List orders
- `POST /orders` - Create order

## Running

```bash
# Start all services
docker-compose up

# Or run individually
cd user-service && rails server -p 3001
cd order-service && rails server -p 3002
cd gateway && rails server -p 3000
```