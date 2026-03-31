# Infrastructure Diagram

Below is a diagram showing the architecture of the restricted load balancer setup on Scaleway:

```
+-------------------+     +---------------------+
|                   |     |                     |
|   Internet Users  +----->   Edge Service      |
|                   |     | (SSL Offloading,    |
+-------------------+     |  WAF, etc.)         |
                          |                     |
                          +----------+----------+
                                     |
                                     | (Restricted Traffic)
                                     |
                          +----------v----------+
                          |                     |
                          |  Scaleway Load      |
                          |  Balancer           |
                          |  (Restricted Access)|
                          |                     |
                          +----------+----------+
                                     |
                                     | (Load Balanced Traffic)
                                     |
                          +----------v----------+
                          |                     |
                          |  Backend Servers    |
                          |  (Application Tier) |
                          |                     |
                          +---------------------+
```

## Component Descriptions

1. **Internet Users**: External clients accessing the service through the internet.

2. **Edge Service**: The first point of contact that handles SSL offloading, WAF (Web Application Firewall), and other edge functions. This service is publicly accessible.

3. **Scaleway Load Balancer**: The load balancer that distributes traffic to backend servers. Its access is restricted so that only the Edge Service can communicate with it.


4. **Backend Servers**: The internal application servers that process the actual business logic. These are not directly accessible from the internet.

## Traffic Flow

1. Internet users connect to the Edge Service
2. The Edge Service processes the request (SSL termination, security checks, etc.)
3. The Edge Service forwards validated requests to the Scaleway Load Balancer
4. The Load Balancer distributes the traffic to the appropriate Backend Server
5. Responses flow back through the same path to the user

## Security Boundaries

- The Edge Service is in the public zone, accessible from the internet
- The Load Balancer has restricted access, only allowing traffic from the Edge Service
- The Backend Servers are in a private network, only accessible through the Load Balancer

This architecture ensures defense in depth, with multiple layers of security protecting the application infrastructure.