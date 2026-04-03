package com.lab.billingservice;

import org.springframework.kafka.annotation.KafkaListener;
import org.springframework.stereotype.Service;

@Service
public class BillingService {
    @KafkaListener(topics = "order-topic", groupId = "billing-group")
    public void consumeOrderEvent(String event) {
        System.out.println("Billing Service Received Event: " + event + " - Generating invoice.");
    }
}
