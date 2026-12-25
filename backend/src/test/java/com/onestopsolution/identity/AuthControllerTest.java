package com.onestopsolution.identity;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.Mockito.mock;

import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.server.ResponseStatusException;

class AuthControllerTest {

    @Test
    void devLoginIsNotFoundWhenDisabled() {
        AuthController controller = new AuthController(mock(JdbcTemplate.class), false);
        ResponseStatusException ex = assertThrows(ResponseStatusException.class, controller::devLogin);
        assertEquals(HttpStatus.NOT_FOUND, ex.getStatusCode());
    }
}
