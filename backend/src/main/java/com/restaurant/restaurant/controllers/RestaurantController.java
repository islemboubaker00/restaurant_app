package com.restaurant.restaurant.controllers;


import com.restaurant.restaurant.dtos.request.restaurant.CreateRestaurantRequest;
import com.restaurant.restaurant.dtos.request.restaurant.UpdateRestaurantRequest;
import com.restaurant.restaurant.dtos.response.restaurant.RestaurantResponse;
import com.restaurant.restaurant.services.RestaurantService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/restaurant")
@RequiredArgsConstructor
public class RestaurantController {
    private final RestaurantService restaurantService;

    @PostMapping
    public ResponseEntity<RestaurantResponse>
    createRestaurant(@Valid @RequestBody CreateRestaurantRequest createRestaurantRequest){
        return ResponseEntity.ok(restaurantService.createRestaurant(createRestaurantRequest));
    }
    @GetMapping("/{id}")
    public ResponseEntity<RestaurantResponse>
    getRestaurant(@PathVariable Long id){
        return ResponseEntity.ok(restaurantService.getRestaurantById(id));
    }

    @PutMapping("/{id}")
    public ResponseEntity<RestaurantResponse> updateRestaurant(
            @PathVariable Long id,
            @Valid @RequestBody UpdateRestaurantRequest updateRestaurantRequest
    ){
        return ResponseEntity.ok(restaurantService
                .updateRestaurant(id, updateRestaurantRequest));
    }

    @GetMapping
    public ResponseEntity<List<RestaurantResponse>>getAllRestaurants(){
        return ResponseEntity.ok(
                restaurantService.getAllRestaurants()
        );
    }
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteRestaurant(@PathVariable Long id){
        restaurantService.deleteRestaurant(id);
        return ResponseEntity.noContent().build();
    }
}
