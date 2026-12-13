package dev.prodflow.api.order;

import dev.prodflow.api.product.Product;
import dev.prodflow.api.product.ProductRepository;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.function.Function;
import java.util.stream.Collectors;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
public class OrderService {

    private final ProductRepository products;
    private final OrderRepository orders;

    public OrderService(ProductRepository products, OrderRepository orders) {
        this.products = products;
        this.orders = orders;
    }

    /** Validates every product first, then writes the order and its items in one transaction. */
    @Transactional
    public Order create(OrderRequest request) {
        Set<Long> ids = request.items().stream()
                .map(OrderRequest.Item::productId)
                .collect(Collectors.toSet());
        Map<Long, Product> found = products.findAllById(ids).stream()
                .collect(Collectors.toMap(Product::getId, Function.identity()));

        Set<Long> missing = new TreeSet<>(ids);
        missing.removeAll(found.keySet());
        if (!missing.isEmpty()) {
            throw new ResponseStatusException(HttpStatus.UNPROCESSABLE_CONTENT, "unknown products: " + missing);
        }

        Order order = new Order();
        request.items().forEach(item -> order.addItem(found.get(item.productId()), item.qty()));
        return orders.save(order);
    }
}
