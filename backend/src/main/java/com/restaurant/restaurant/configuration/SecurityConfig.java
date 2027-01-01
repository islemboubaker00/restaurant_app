package com.restaurant.restaurant.configuration;


import com.restaurant.restaurant.security.JwtAuthenticationFilter;
import com.restaurant.restaurant.security.handlers.CustomAccessDeniedHandler;
import com.restaurant.restaurant.security.handlers.CustomAuthenticationEntryPoint;
import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;


@Configuration
@RequiredArgsConstructor
public class SecurityConfig {
    private final CustomAccessDeniedHandler accessDeniedHandler;
    private final CustomAuthenticationEntryPoint authenticationEntryPoint;
    private final JwtAuthenticationFilter jwtAuthenticationFilter;
    @Bean
    public AuthenticationManager authenticationManager(
            AuthenticationConfiguration configuration
    ) throws Exception {
        return configuration.getAuthenticationManager();
    }
    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
    @Bean
    public SecurityFilterChain securityFilterChain(HttpSecurity http)
            throws Exception {

        http
                .csrf(csrf -> csrf.disable())

                .sessionManagement(session -> session
                        .sessionCreationPolicy(SessionCreationPolicy.STATELESS)
                )

                .exceptionHandling(exception -> exception
                        .authenticationEntryPoint(authenticationEntryPoint)
                        .accessDeniedHandler(accessDeniedHandler)
                )

                .authorizeHttpRequests(auth -> auth


                        // AUTH


                        .requestMatchers(
                                "/auth/login",
                                "/auth/register"
                        ).permitAll()



                        // ERRORS


                        .requestMatchers(
                                "/error"
                        ).permitAll()



                        // RESTAURANTS

                        // request
                        .requestMatchers(
                                HttpMethod.POST,
                                "/restaurant-requests"
                        ).hasRole("CUSTOMER")

                        .requestMatchers(
                                HttpMethod.GET,
                                "/restaurant-requests"
                        ).hasRole("ADMIN")

                        .requestMatchers(
                                HttpMethod.PATCH,
                                "/restaurant-requests/**"
                        ).hasRole("ADMIN")

                        .requestMatchers(
                                HttpMethod.GET,
                                "/restaurant",
                                "/restaurant/**"
                        ).permitAll()

                        .requestMatchers(
                                HttpMethod.POST,
                                "/restaurant/**"
                        ).hasAnyRole("RESTAURANT", "ADMIN")

                        .requestMatchers(
                                HttpMethod.PUT,
                                "/restaurant/**"
                        ).hasAnyRole("RESTAURANT", "ADMIN")

                        .requestMatchers(
                                HttpMethod.DELETE,
                                "/restaurant/**"
                        ).hasAnyRole("RESTAURANT", "ADMIN")



                        // MENU


                        .requestMatchers(
                                HttpMethod.GET,
                                "/menu/**"
                        ).permitAll()

                        .requestMatchers(
                                HttpMethod.POST,
                                "/menu/**"
                        ).hasAnyRole("RESTAURANT", "ADMIN")

                        .requestMatchers(
                                HttpMethod.PUT,
                                "/menu/**"
                        ).hasAnyRole("RESTAURANT", "ADMIN")

                        .requestMatchers(
                                HttpMethod.DELETE,
                                "/menu/**"
                        ).hasAnyRole("RESTAURANT", "ADMIN")



                        // RESERVATIONS


                        .requestMatchers(
                                HttpMethod.POST,
                                "/reservation/**"
                        ).hasRole("CUSTOMER")

                        .requestMatchers(
                                HttpMethod.GET,
                                "/reservation/**"
                        ).authenticated()

                        .requestMatchers(
                                HttpMethod.PUT,
                                "/reservation/**"
                        ).hasRole("CUSTOMER")

                        .requestMatchers(
                                HttpMethod.PATCH,
                                "/reservation/**"
                        ).hasAnyRole("RESTAURANT", "ADMIN")

                        .requestMatchers(
                                HttpMethod.DELETE,
                                "/reservation/**"
                        ).hasAnyRole("CUSTOMER", "ADMIN")



                        // ORDERS


                        .requestMatchers(
                                HttpMethod.POST,
                                "/order/**"
                        ).hasRole("CUSTOMER")

                        .requestMatchers(
                                HttpMethod.GET,
                                "/order/**"
                        ).authenticated()

                        .requestMatchers(
                                HttpMethod.PUT,
                                "/order/**"
                        ).hasRole("CUSTOMER")

                        .requestMatchers(
                                HttpMethod.DELETE,
                                "/order/**"
                        ).hasAnyRole("CUSTOMER", "ADMIN")



                        // CONVERSATIONS


                        .requestMatchers(
                                "/conversations/**"
                        ).authenticated()



                        // USERS
                        // The full user list has emails and phone numbers: admin only
                        .requestMatchers(
                                HttpMethod.GET,
                                "/users"
                        ).hasRole("ADMIN")


                        .requestMatchers(
                                HttpMethod.DELETE,
                                "/users/**"
                        ).hasRole("ADMIN")

                        .requestMatchers(
                                HttpMethod.GET,
                                "/users/me/dashboard"
                        ).hasAnyRole("CUSTOMER", "RESTAURANT")

                        .requestMatchers(
                                HttpMethod.GET,
                                "/users/me"
                        ).authenticated()

                        .requestMatchers(
                                HttpMethod.PUT,
                                "/users/me"
                        ).authenticated()

                        .anyRequest().authenticated()

                ).addFilterBefore(
                        jwtAuthenticationFilter,
                        UsernamePasswordAuthenticationFilter.class
                );

        return http.build();
    }
}