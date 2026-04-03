Write-Host "Starting API Gateway..."
Start-Process -NoNewWindow -FilePath "mvnw.cmd" -ArgumentList "spring-boot:run" -WorkingDirectory "api-gateway"

Write-Host "Starting Order Service..."
Start-Process -NoNewWindow -FilePath "mvnw.cmd" -ArgumentList "spring-boot:run" -WorkingDirectory "order-service"

Write-Host "Starting Inventory Service..."
Start-Process -NoNewWindow -FilePath "mvnw.cmd" -ArgumentList "spring-boot:run" -WorkingDirectory "inventory-service"

Write-Host "Starting Billing Service..."
Start-Process -NoNewWindow -FilePath "mvnw.cmd" -ArgumentList "spring-boot:run" -WorkingDirectory "billing-service"

Write-Host "All services started! Press Ctrl+C to exit."
