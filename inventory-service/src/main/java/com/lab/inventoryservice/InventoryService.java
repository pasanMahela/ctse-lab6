package com.lab.inventoryservice;

import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Service;

@Service
public class InventoryService {
    @KafkaListener(topics = "order-topic", groupId = "inventory-group")
    public void consumeOrderEvent(String event) {
        System.out.println("Inventory Service Received Event: " + event + " - Updating stock.");
    }
}
