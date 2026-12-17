package com.example.websiteyhct.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpMethod;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.core.userdetails.User;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.provisioning.InMemoryUserDetailsManager;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
public class SecurityConfig {

    @Bean

    SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .authorizeHttpRequests(auth -> auth
                .requestMatchers("/admin/login", "/css/**", "/js/**", "/img/**", "/images/**", "/error").permitAll()
                .requestMatchers(HttpMethod.POST, "/admin/de-xuat/{id}", "/admin/lien-ket/{id}",
                        "/admin/bai-thuoc/{id}/cong-thuc",
                        "/admin/bai-thuoc/{id}/thanh-phan/{tpId}/sua",
                        "/admin/bai-thuoc/{id}/thanh-phan/{tpId}/delete",
                        "/admin/bai-thuoc/{id}/delete", "/admin/vi-thuoc/{id}/delete").hasRole("ADMIN")
                .requestMatchers(HttpMethod.POST, "/admin/bai-thuoc/{bai}/thanh-phan/{id}/de-xuat").hasRole("EDITOR")
                .requestMatchers("/admin/**").hasAnyRole("ADMIN", "EDITOR")
                .anyRequest().permitAll()
            )
            .formLogin(form -> form
                .loginPage("/admin/login")
                .loginProcessingUrl("/admin/login")
                .defaultSuccessUrl("/admin", true)
                .failureUrl("/admin/login?error=true")
                .permitAll()
            )
            .logout(logout -> logout
                .logoutUrl("/admin/logout")
                .logoutSuccessUrl("/admin/login?logout=true")
                .permitAll()
            );
        return http.build();
    }

    @Bean
    PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Bean
    UserDetailsService userDetailsService(
            @Value("${YHCT_ADMIN_USERNAME:admin}") String username,
            @Value("${YHCT_ADMIN_PASSWORD_HASH:}") String passwordHash,
            @Value("${YHCT_ADMIN_PASSWORD:123456}") String password,
            @Value("${YHCT_EDITOR_USERNAME:editor}") String editorUsername,
            @Value("${YHCT_EDITOR_PASSWORD:}") String editorPassword,
            PasswordEncoder encoder) {
        var users = new InMemoryUserDetailsManager();
        if (!editorPassword.isBlank()) {
            if (editorUsername.isBlank() || editorUsername.equalsIgnoreCase(username)) {
                throw new IllegalArgumentException("YHCT_EDITOR_USERNAME must differ from the admin username");
            }
            users.createUser(User.withUsername(editorUsername)
                    .password(encoder.encode(editorPassword)).roles("EDITOR").build());
        }
        if (passwordHash.isBlank() && password.isBlank()) {
            return users;
        }
        if (!password.isBlank()) {
            passwordHash = encoder.encode(password);
        } else if (!passwordHash.matches("\\$2[aby]\\$\\d{2}\\$[./A-Za-z0-9]{53}")) {
            throw new IllegalArgumentException("YHCT_ADMIN_PASSWORD_HASH must be a BCrypt hash");
        }
        users.createUser(User.withUsername(username).password(passwordHash).roles("ADMIN").build());
        return users;
    }
}
