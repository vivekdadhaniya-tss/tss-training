package com.fooddeliveryapp.service.Impl;

import com.fooddeliveryapp.exception.FoodDeliveryException;
import com.fooddeliveryapp.model.Cart;
import com.fooddeliveryapp.model.CartItem;
import com.fooddeliveryapp.model.Customer;
import com.fooddeliveryapp.model.MenuItem;
import com.fooddeliveryapp.model.User;
import com.fooddeliveryapp.repository.MenuItemRepository;
import com.fooddeliveryapp.repository.UserRepository;
import com.fooddeliveryapp.service.CartService;
import com.fooddeliveryapp.type.ErrorType;

public class CartServiceImpl implements CartService {

    private final UserRepository userRepository;
    private final MenuItemRepository menuItemRepository;

    public CartServiceImpl(UserRepository userRepository, MenuItemRepository menuItemRepository) {
        this.userRepository = userRepository;
        this.menuItemRepository = menuItemRepository;
    }

    // Helper method with strict type checking
    private Cart getCustomerCart(Long customerId) {
        User user = userRepository.findById(customerId)
                .orElseThrow(() -> new FoodDeliveryException(ErrorType.RESOURCE_NOT_FOUND, "Customer not found"));

        if (!(user instanceof Customer)) {
            throw new FoodDeliveryException(ErrorType.CART_ERROR, "Invalid operation: User is not a customer");
        }
        return ((Customer) user).getActiveCart();
    }

    @Override
    public Cart getCart(Long customerId) {
        return getCustomerCart(customerId);
    }

    @Override
    public void addItem(Long customerId, Long menuItemId, int quantity) {
        if (quantity <= 0) {
            throw new FoodDeliveryException(ErrorType.CART_ERROR, "Quantity must be at least 1");
        }

        Cart cart = getCustomerCart(customerId);

        MenuItem menuItem = menuItemRepository.findById(menuItemId)
                .orElseThrow(() -> new FoodDeliveryException(ErrorType.RESOURCE_NOT_FOUND, "Menu item not found: " + menuItemId));

        if (!menuItem.isAvailable()) {
            throw new FoodDeliveryException(ErrorType.CART_ERROR, menuItem.getName() + "Item is currently unavailable");
        }

        cart.getItems().stream()
                .filter(item -> item.getMenuItemId().equals(menuItemId))
                .findFirst()
                .ifPresentOrElse(
                        existingItem -> existingItem.setQuantity(existingItem.getQuantity() + quantity),
                        () -> cart.getItems().add(new CartItem(menuItem.getId(), quantity))
                );
    }

    @Override
    public void removeItem(Long customerId, Long menuItemId) {
        Cart cart = getCustomerCart(customerId);
        boolean removed = cart.getItems().removeIf(item -> item.getMenuItemId().equals(menuItemId));

        if (!removed) {
            throw new FoodDeliveryException(ErrorType.CART_ERROR, "Item not found in cart");
        }
    }

    @Override
    public void updateItemQuantity(Long customerId, Long menuItemId, int quantity) {
        Cart cart = getCustomerCart(customerId);
        cart.getItems().stream()
                .filter(item -> item.getMenuItemId().equals(menuItemId))
                .findFirst()
                .ifPresentOrElse(
                        existing -> existing.setQuantity(quantity),
                        () -> { throw new FoodDeliveryException(ErrorType.CART_ERROR, "Item not found in cart"); }
                );
    }

    @Override
    public void clearCart(Long customerId) {
        getCustomerCart(customerId).clear();
    }

    @Override
    public double getTotalPrice(Long customerId) {
        Cart cart = getCustomerCart(customerId);
        return cart.getItems().stream()
                .mapToDouble(item -> {
                    MenuItem menuItem = menuItemRepository.findById(item.getMenuItemId())
                            .orElseThrow(() -> new FoodDeliveryException(ErrorType.RESOURCE_NOT_FOUND, "Menu item not found: " + item.getMenuItemId()));
                    return menuItem.getPrice() * item.getQuantity();
                })
                .sum();
    }

    @Override
    public int getTotalItems(Long customerId) {
        // Uses the getTotalItems() method already built in the Cart model --> Delegation
        return getCustomerCart(customerId).getTotalItems();
    }
}