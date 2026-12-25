package com.onestopsolution.identity;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import java.sql.Timestamp;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.Map;
import java.util.UUID;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/v1/auth")
public class AuthController {
    private final JdbcTemplate jdbc;
    private final boolean devLoginEnabled;
    private final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    public AuthController(JdbcTemplate jdbc,
                          @Value("${app.dev-login.enabled:false}") boolean devLoginEnabled) {
        this.jdbc = jdbc;
        this.devLoginEnabled = devLoginEnabled;
    }

    public record Registration(@Email @NotBlank String email, @NotBlank @Size(min=8,max=72) String password,
                               @Pattern(regexp="^[+]?[0-9]{10,15}$") String phone) {}
    public record Login(@Email @NotBlank String email, @NotBlank String password) {}
    public record PhoneRequest(@Pattern(regexp="^[+]?[0-9]{10,15}$") String phone) {}
    public record PhoneVerify(@Pattern(regexp="^[+]?[0-9]{10,15}$") String phone,
                              @Pattern(regexp="^[0-9]{6}$") String otp) {}
    public record AuthResponse(UUID userId, String accessToken, String loginMethod, Instant expiresAt) {}

    @PostMapping("/register")
    @ResponseStatus(HttpStatus.CREATED)
    public AuthResponse register(@jakarta.validation.Valid @RequestBody Registration request) {
        if (jdbc.queryForObject("SELECT COUNT(*) FROM users WHERE email=?", Integer.class, request.email()) > 0)
            throw new ResponseStatusException(HttpStatus.CONFLICT, "Email is already registered");
        var userId = UUID.randomUUID();
        jdbc.update("""
            INSERT INTO users(id,email,phone,password_hash,status,created_at)
            VALUES (?,?,?,?,?,?)
            """, userId, request.email(), request.phone(),
            passwordEncoder.encode(request.password()), "ACTIVE", Timestamp.from(Instant.now()));
        return createSession(userId, "PASSWORD");
    }

    @PostMapping("/dev-login")
    public AuthResponse devLogin(){
        // Testing only: stays off unless APP_DEV_LOGIN_ENABLED=true is set on the server.
        // Turn it off before real patients use the site.
        if (!devLoginEnabled) throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        var id=UUID.randomUUID();jdbc.update("INSERT INTO users(id,email,phone,password_hash,status,created_at) VALUES (?,?,?,?,?,?)",id,"dev-"+id+"@dev.local",null,null,"ACTIVE",Timestamp.from(Instant.now()));return createSession(id,"DEV");}
    @PostMapping("/login")
    public AuthResponse login(@jakarta.validation.Valid @RequestBody Login request) {
        var users = jdbc.query("""
            SELECT id,password_hash,status FROM users WHERE email=?
            """, (rs, row) -> Map.of(
                "id", rs.getObject("id", UUID.class),
                "password", rs.getString("password_hash"),
                "status", rs.getString("status")), request.email());
        if (users.isEmpty() || !passwordEncoder.matches(request.password(), (String) users.getFirst().get("password")))
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Invalid email or password");
        return createSession((UUID) users.getFirst().get("id"), "PASSWORD");
    }

    @PostMapping("/otp/request")
    @ResponseStatus(HttpStatus.ACCEPTED)
    public Map<String, Object> requestOtp(@jakarta.validation.Valid @RequestBody PhoneRequest request) {
        var otp = String.valueOf(100000 + new java.security.SecureRandom().nextInt(900000));
        var id = UUID.randomUUID();
        jdbc.update("""
            INSERT INTO phone_otps(id,phone,otp_hash,expires_at,attempts,verified,created_at)
            VALUES (?,?,?,?,0,false,?)
            """, id, request.phone(), passwordEncoder.encode(otp),
            Timestamp.from(Instant.now().plus(5, ChronoUnit.MINUTES)),
            Timestamp.from(Instant.now()));
        // SMS providers must deliver this value; never expose it in production responses.
        return Map.of("message", "OTP sent", "expiresInSeconds", 300);
    }

    @PostMapping("/otp/verify")
    public AuthResponse verifyOtp(@jakarta.validation.Valid @RequestBody PhoneVerify request) {
        var rows = jdbc.query("""
            SELECT id,otp_hash,expires_at,attempts FROM phone_otps
            WHERE phone=? AND verified=false ORDER BY created_at DESC LIMIT 1
            """, (rs, row) -> Map.of(
                "id", rs.getObject("id", UUID.class),
                "hash", rs.getString("otp_hash"),
                "expires", rs.getTimestamp("expires_at").toInstant(),
                "attempts", rs.getInt("attempts")), request.phone());
        if (rows.isEmpty()) throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "No active OTP");
        var row = rows.getFirst();
        if (((Instant) row.get("expires")).isBefore(Instant.now()))
            throw new ResponseStatusException(HttpStatus.GONE, "OTP expired");
        if (!passwordEncoder.matches(request.otp(), (String) row.get("hash")))
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Invalid OTP");
        jdbc.update("UPDATE phone_otps SET verified=true WHERE id=?", row.get("id"));
        var userRows = jdbc.query("SELECT id FROM users WHERE phone=?", (rs, i) -> rs.getObject("id", UUID.class), request.phone());
        UUID userId;
        if (userRows.isEmpty()) {
            userId = UUID.randomUUID();
            jdbc.update("INSERT INTO users(id,email,phone,password_hash,status,created_at) VALUES (?,?,?,?,?,?)",
                userId, "phone-" + UUID.randomUUID() + "@phone.local", request.phone(), null, "ACTIVE",
                Timestamp.from(Instant.now()));
        } else {
            userId = userRows.getFirst();
        }
        return createSession(userId, "PHONE_OTP");
    }

    private AuthResponse createSession(UUID userId, String loginMethod) {
        var expiresAt = Instant.now().plus(30, ChronoUnit.MINUTES);
        var token = UUID.randomUUID().toString();
        jdbc.update("""
            INSERT INTO auth_sessions(id,user_id,login_method,expires_at,created_at)
            VALUES (?,?,?,?,?)
            """, UUID.randomUUID(), userId, loginMethod, Timestamp.from(expiresAt), Timestamp.from(Instant.now()));
        return new AuthResponse(userId, token, loginMethod, expiresAt);
    }
}
