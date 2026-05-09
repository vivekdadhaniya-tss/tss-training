package com.fooddeliveryapp.service.Impl;

import com.fooddeliveryapp.exception.FoodDeliveryException;
import com.fooddeliveryapp.model.Category;
import com.fooddeliveryapp.model.MenuItem;
import com.fooddeliveryapp.repository.CategoryRepository;
import com.fooddeliveryapp.repository.MenuItemRepository;
import com.fooddeliveryapp.service.MenuService;
import com.fooddeliveryapp.type.ErrorType;
import com.fooddeliveryapp.util.InputUtil;

import java.util.List;
import java.util.Optional;

public class MenuServiceImpl implements MenuService {

    private final CategoryRepository categoryRepository;
    private final MenuItemRepository menuItemRepository;

    public MenuServiceImpl(CategoryRepository categoryRepository, MenuItemRepository menuItemRepository) {
        this.categoryRepository = categoryRepository;
        this.menuItemRepository = menuItemRepository;
    }

    // --- Category Management ---
    @Override
    public Category addCategory(String name) {
        if (categoryRepository.existsByName(name)) {
            throw new FoodDeliveryException(ErrorType.RESOURCE_NOT_FOUND, "Category name already exists");
        }
        Category category = new Category(null, name);
        return categoryRepository.save(category);
    }

    @Override
    public void renameCategory(String categoryId, String newName) {
        Long id = Long.parseLong(categoryId);
        Category category = categoryRepository.findById(id)
                .orElseThrow(() -> new FoodDeliveryException(ErrorType.RESOURCE_NOT_FOUND, "Category not found"));
        category.rename(newName);
        categoryRepository.save(category);
    }

    @Override
    public void toggleCategoryStatus(String categoryId, boolean activate) {
        Long id = Long.parseLong(categoryId);
        Category category = categoryRepository.findById(id)
                .orElseThrow(() -> new FoodDeliveryException(ErrorType.RESOURCE_NOT_FOUND, "Category not found"));
        if (activate) category.activate();
        else category.deactivate();
        categoryRepository.save(category);
    }

    @Override
    public List<Category> getAllCategories() {
        return categoryRepository.findAll();
    }

    @Override
    public List<Category> getActiveCategories() {
        return categoryRepository.findAllActive();
    }

    // --- MenuItem Management ---
    @Override
    public MenuItem addMenuItem(String name, double price, String categoryId) {
        InputUtil.requireNonBlank(name, "Name");
        InputUtil.requirePositive(price, "Price");

        Long catId = Long.parseLong(categoryId);
        if (!categoryRepository.existsById(catId)) {
            throw new FoodDeliveryException(ErrorType.RESOURCE_NOT_FOUND, "Category does not exist");
        }

        MenuItem item = new MenuItem(null, name, price, catId);
        return menuItemRepository.save(item);
    }

    @Override
    public void updateMenuItem(String itemId, String name, double price, String categoryId) {
        Long id = Long.parseLong(itemId);
        MenuItem item = menuItemRepository.findById(id)
                .orElseThrow(() -> new FoodDeliveryException(ErrorType.RESOURCE_NOT_FOUND, "Menu item not found"));
        Long catId = Long.parseLong(categoryId);
        if (!categoryRepository.existsById(catId)) {
            throw new FoodDeliveryException(ErrorType.RESOURCE_NOT_FOUND, "Category does not exist");
        }
        item.rename(name);
        item.updatePrice(price);
        item.changeCategory(categoryId);
        menuItemRepository.save(item);
    }

    @Override
    public void toggleMenuItemAvailability(String itemId, boolean available) {
        Long id = Long.parseLong(itemId);
        MenuItem item = menuItemRepository.findById(id)
                .orElseThrow(() -> new FoodDeliveryException(ErrorType.RESOURCE_NOT_FOUND, "Menu item not found"));
        item.changeAvailability(available);
        menuItemRepository.save(item);
    }

    @Override
    public void removeMenuItem(String itemId) {
        Long id = Long.parseLong(itemId);
        menuItemRepository.deleteById(id);
    }

    @Override
    public Optional<MenuItem> getMenuItemById(String itemId) {
        Long id = Long.parseLong(itemId);
        return menuItemRepository.findById(id);
    }

    @Override
    public List<MenuItem> getAllMenuItems() {
        return menuItemRepository.findAll();
    }

    @Override
    public List<MenuItem> getAvailableMenuItemsByCategory(String categoryId) {
        Long id = Long.parseLong(categoryId);
        return menuItemRepository.findByCategoryId(id);
    }

    @Override
    public List<MenuItem> searchMenuItemsByName(String keyword) {
        return menuItemRepository.findAllActive().stream()
                .filter(item -> item.getName().toLowerCase().contains(keyword.toLowerCase()))
                .toList();
    }
}