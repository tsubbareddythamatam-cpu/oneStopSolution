package com.onestopsolution.config;

import java.sql.Timestamp;
import java.time.Instant;
import java.util.List;
import java.util.UUID;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.oauth2.core.oidc.user.OidcUser;
import org.springframework.security.oauth2.client.oidc.userinfo.OidcUserService;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.CorsConfigurationSource;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;

@Configuration
public class SecurityConfig {
    @Bean
    SecurityFilterChain securityFilterChain(
        HttpSecurity http, JdbcTemplate jdbc,
        @Value("${app.frontend-url:http://localhost:5173}") String frontendUrl) throws Exception {
        return http
            .csrf(csrf -> csrf.disable())
            .cors(Customizer.withDefaults())
            .authorizeHttpRequests(auth -> auth
                .requestMatchers("/api/v1/openapi/**", "/swagger-ui/**", "/actuator/health").permitAll()
                .requestMatchers("/api/v1/**").permitAll()
                .anyRequest().permitAll())
            .oauth2Login(oauth -> oauth
                .defaultSuccessUrl(frontendUrl + "/login?oauth=success", true)
                .failureUrl(frontendUrl + "/login?oauth=error")
                .userInfoEndpoint(userInfo -> userInfo.oidcUserService(request -> {
                    OidcUser user = new OidcUserService().loadUser(request);
                    if (!Boolean.TRUE.equals(user.getEmailVerified())) {
                        throw new IllegalStateException("Google account email must be verified");
                    }
                    var emails = jdbc.query("SELECT id FROM users WHERE email=?",
                        (rs, row) -> rs.getObject("id", UUID.class), user.getEmail());
                    if (emails.isEmpty()) {
                        jdbc.update("""
                            INSERT INTO users(id,email,phone,password_hash,status,created_at)
                            VALUES (?,?,NULL,NULL,'ACTIVE',?)
                            """, UUID.randomUUID(), user.getEmail(), Timestamp.from(Instant.now()));
                    }
                    return user;
                })))
            .build();
    }

    @Bean
    CorsConfigurationSource corsConfigurationSource() {
        var config = new CorsConfiguration();
        config.setAllowedOrigins(List.of("http://localhost:5173", "https://onestopsolution.pages.dev", "https://onestopsolutionindia.dpdns.org"));
        config.setAllowedMethods(List.of("GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"));
        config.setAllowedHeaders(List.of("*"));
        var source = new UrlBasedCorsConfigurationSource();
        source.registerCorsConfiguration("/**", config);
        return source;
    }
}
