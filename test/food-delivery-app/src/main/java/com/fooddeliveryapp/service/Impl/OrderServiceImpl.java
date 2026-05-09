package com.fooddeliveryapp.service.Impl;

import com.fooddeliveryapp.config.SystemConfig;
import com.fooddeliveryapp.exception.FoodDeliveryException;
import com.fooddeliveryapp.model.Cart;
import com.fooddeliveryapp.model.Order;
import com.fooddeliveryapp.model.OrderItem;
import com.fooddeliveryapp.model.Payment;
import com.fooddeliveryapp.model.CartItem;
import com.fooddeliveryapp.model.MenuItem;
import com.fooddeliveryapp.repository.MenuItemRepository;
import com.fooddeliveryapp.repository.OrderRepository;
import com.fooddeliveryapp.service.CartService;
import com.fooddeliveryapp.service.OrderService;
import com.fooddeliveryapp.service.PaymentService;
import com.fooddeliveryapp.strategy.Impl.PaymentStrategy;
import com.fooddeliveryapp.type.ErrorType;
import com.fooddeliveryapp.type.IdType;
import com.fooddeliveryapp.type.OrderStatus;
import com.fooddeliveryapp.util.IdGenerator;

import java.util.List;
import java.util.Optional;

public class OrderServiceImpl implements OrderService {

    private final OrderRepository orderRepository;
    private final CartService cartService;
    private final MenuItemRepository menuItemRepository;
    private final PaymentService paymentService;

    public OrderServiceImpl(OrderRepository orderRepository, CartService cartService, PaymentService paymentService, MenuItemRepository menuItemRepository) {
        this.orderRepository = orderRepository;
        this.cartService = cartService;
        this.paymentService = paymentService;
        this.menuItemRepository = menuItemRepository;
    }

    @Override
    public Order placeOrder(Long customerId, PaymentStrategy paymentStrategy) {
        Cart cart = cartService.getCart(customerId);
        if (cart.isEmpty()) {
            throw new FoodDeliveryException(ErrorType.ORDER_ERROR, "Cannot place order with an empty cart");
        }

        List<OrderItem> orderItems = cart.getItems().stream()
                .map(ci -> {
                    MenuItem menuItem = menuItemRepository.findById(ci.getMenuItemId())
                            .orElseThrow(() -> new FoodDeliveryException(ErrorType.RESOURCE_NOT_FOUND, "Menu item not found: " + ci.getMenuItemId()));
                    return new OrderItem(menuItem.getId(), menuItem.getName(), menuItem.getPrice(), ci.getQuantity());
                })
                .toList();

        SystemConfig config = SystemConfig.getInstance();
        double subTotal = orderItems.stream()
                .mapToDouble(OrderItem::getLineTotal)
                .sum();

        // Temp order to calculate discount
        Order tempOrder = new Order(null, customerId, orderItems, subTotal, 0, 0);
        double discount = config.getDiscountStrategy().calculateDiscount(tempOrder);

        // Create actual order
        Order order = new Order(
                null,
                customerId,
                orderItems,
                subTotal,
                discount,
                config.getDeliveryFee()
        );

        // Process Payment
        Payment payment = paymentService.processPayment(order, paymentStrategy);
        order.attachPayment(payment.getPaymentId());

        orderRepository.save(order);
        cartService.clearCart(customerId);

        return order;
    }

    @Override
    public void assignDeliveryAgent(Long orderId, Long agentId) {
        Order order = getOrderOrThrow(orderId);
        order.assignDeliveryAgent(String.valueOf(agentId));
        orderRepository.update(order);
    }

    @Override
    public void markOrderOutForDelivery(Long orderId) {
        Order order = getOrderOrThrow(orderId);
        order.markOutForDelivery();
        orderRepository.update(order);
    }

    @Override
    public void markOrderDelivered(Long orderId) {
        Order order = getOrderOrThrow(orderId);
        order.markDelivered();
        orderRepository.update(order);
    }

    @Override
    public void cancelOrder(Long orderId) {
        Order order = getOrderOrThrow(orderId);
        order.cancel();
        orderRepository.update(order);
    }

    @Override
    public Optional<Order> getOrderById(Long orderId) {
        return orderRepository.findById(orderId);
    }

    @Override
    public List<Order> getOrdersByCustomer(Long customerId) {
        return orderRepository.findByCustomerId(customerId);
    }

    @Override
    public List<Order> getOrdersByDeliveryAgent(Long agentId) {
        return orderRepository.findByDeliveryAgentId(agentId);
    }

    @Override
    public List<Order> getOrdersByStatus(OrderStatus status) {
        return orderRepository.findAllByStatus(status);
    }

    @Override
    public List<Order> getOngoingOrders() {
        return orderRepository.findOngoingOrders();
    }

    @Override
    public List<Order> getAllOrders() {
        return orderRepository.findAll();
    }

    private Order getOrderOrThrow(Long orderId) {
        return orderRepository.findById(orderId)
                .orElseThrow(() -> new FoodDeliveryException(ErrorType.RESOURCE_NOT_FOUND, "Order not found"));
    }
}