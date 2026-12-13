package dev.prodflow.api.order;

import java.math.BigDecimal;

public record OrderResponse(Long id, BigDecimal total) {

    static OrderResponse from(Order order) {
        return new OrderResponse(order.getId(), order.getTotal());
    }
}
