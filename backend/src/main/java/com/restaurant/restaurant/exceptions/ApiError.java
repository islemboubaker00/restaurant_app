package com.restaurant.restaurant.exceptions;

public class ApiError extends RuntimeException {
    public ApiError(String message) {
        super(message);
    }
    
}