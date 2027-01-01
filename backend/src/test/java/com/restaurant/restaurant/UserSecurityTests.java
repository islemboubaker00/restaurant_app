package com.restaurant.restaurant;

import com.restaurant.restaurant.enums.Role;
import com.restaurant.restaurant.models.userModels.UserModel;
import com.restaurant.restaurant.repositories.UserRepository;
import com.restaurant.restaurant.security.CostumUserDetails;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.webmvc.test.autoconfigure.AutoConfigureMockMvc;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.transaction.annotation.Transactional;

import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.user;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

// @Transactional: everything saved here is removed again after each test
@SpringBootTest
@AutoConfigureMockMvc
@Transactional
class UserSecurityTests {

    @Autowired
    private MockMvc mockMvc;
    @Autowired
    private UserRepository userRepository;

    private UserModel customer;
    private UserModel admin;

    @BeforeEach
    void setUp() {
        customer = saveUser("security-test-customer", Role.CUSTOMER);
        admin = saveUser("security-test-admin", Role.ADMIN);
    }

    @Test
    void onlyAdminCanListUsers() throws Exception {
        mockMvc.perform(get("/users"))
                .andExpect(status().isUnauthorized());
        mockMvc.perform(get("/users").with(user(new CostumUserDetails(customer))))
                .andExpect(status().isForbidden());
        mockMvc.perform(get("/users").with(user(new CostumUserDetails(admin))))
                .andExpect(status().isOk());
    }

    @Test
    void userCannotTakeTheEmailOfAnotherUser() throws Exception {
        updateEmail(admin.getEmail(), 409);
    }

    @Test
    void userCanKeepOrChangeTheirEmail() throws Exception {
        updateEmail(customer.getEmail(), 200);
        updateEmail("security-test-new@example.com", 200);
    }

    private void updateEmail(String email, int expectedStatus) throws Exception {
        mockMvc.perform(put("/users/me")
                        .with(user(new CostumUserDetails(customer)))
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("""
                                {
                                    "username": "security-test-customer",
                                    "email": "%s",
                                    "password": "long-enough",
                                    "phoneNumber": "12345678"
                                }
                                """.formatted(email)))
                .andExpect(status().is(expectedStatus));
    }

    private UserModel saveUser(String name, Role role) {
        UserModel user = new UserModel();
        user.setUserName(name);
        user.setEmail(name + "@example.com");
        user.setPassword("not-used");
        user.setRole(role);
        return userRepository.saveAndFlush(user);
    }
}
