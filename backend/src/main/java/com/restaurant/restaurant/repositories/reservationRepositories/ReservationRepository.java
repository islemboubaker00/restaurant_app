package com.restaurant.restaurant.repositories.reservationRepositories;
import java.time.LocalDateTime;
import com.restaurant.restaurant.models.reservationModels.ReservationModel;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ReservationRepository extends JpaRepository<ReservationModel, Long> {
    List<ReservationModel> findByUserId(Long userId);

    List<ReservationModel> findByRestaurantUserId(Long userId);

    List<ReservationModel> findByUserIdAndReservationDateAfter(
            Long userId,
            LocalDateTime date
    );

    List<ReservationModel> findByRestaurantUserIdAndReservationDateAfter(
            Long userId,
            LocalDateTime date
    );
}
