package com.example.websiteyhct.config;

import jakarta.servlet.MultipartConfigElement;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.util.unit.DataSize;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.nio.file.Path;
import java.nio.file.Paths;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    private final Path viThuocUploadDir;
    public WebConfig(@Value("${YHCT_VI_THUOC_UPLOAD_DIR:uploads/vithuoc}") String uploadDir) {
        this.viThuocUploadDir = Paths.get(uploadDir).toAbsolutePath().normalize();
    }

    public Path getViThuocUploadDir() {
        return viThuocUploadDir;
    }

    @Bean
    MultipartConfigElement multipartConfig(
            @Value("${spring.servlet.multipart.max-file-size:5MB}") DataSize maxFileSize,
            @Value("${spring.servlet.multipart.max-request-size:6MB}") DataSize maxRequestSize) {
        return new MultipartConfigElement("", maxFileSize.toBytes(), maxRequestSize.toBytes(), 0);
    }

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        String uploadUri = viThuocUploadDir.toUri().toString();
        if (!uploadUri.endsWith("/")) {
            uploadUri += "/";
        }
        registry.addResourceHandler("/images/vithuoc/**")
                .addResourceLocations(uploadUri, "classpath:/static/images/vithuoc/")
                .setCachePeriod(0);
    }
}
