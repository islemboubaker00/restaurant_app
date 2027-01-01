package com.restaurant.restaurant.repositories;
import org.springframework.data.jpa.repository.JpaRepository;

import com.restaurant.restaurant.models.userModels.UserModel;

public interface UserRepository extends JpaRepository<UserModel, Long> {
    java.util.Optional<UserModel> findByEmail(String email);
    boolean existsByEmail(String email);
}
