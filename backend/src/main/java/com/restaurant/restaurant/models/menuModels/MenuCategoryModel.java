    package com.restaurant.restaurant.models.menuModels;

    import java.util.Date;
    import java.util.List;

    import com.restaurant.restaurant.models.userModels.RestaurantModel;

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
    @NoArgsConstructor
    @AllArgsConstructor
    @Table(name = "menu_categories")
    @Entity
    public class MenuCategoryModel {
        @Id
        @GeneratedValue(strategy = GenerationType.IDENTITY)
        private Long id;
        private String name;
        private String description;
        private Date createdAt;
        @ManyToOne
        private RestaurantModel restaurant;
        @OneToMany(mappedBy = "menuCategory")
        private List<MenuItemModel> menuItems;
    }
