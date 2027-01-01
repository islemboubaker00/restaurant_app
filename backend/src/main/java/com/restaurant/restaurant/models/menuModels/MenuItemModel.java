package com.restaurant.restaurant.models.menuModels;

import java.math.BigDecimal;
import java.util.Date;
import java.util.List;

import com.restaurant.restaurant.models.orderModels.OrderItemModel;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Entity
@Table(name = "menu_items")
@NoArgsConstructor
@AllArgsConstructor
public class MenuItemModel {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String name;
    private String description;
    private BigDecimal price;
    private String imageUrl;
    private boolean isAvailable;
    private Date createdAt;
    private Date updatedAt;
    @ManyToOne
    private MenuCategoryModel menuCategory;
    @OneToMany(mappedBy = "menuItem")
    private List<OrderItemModel> orderItems;

}
