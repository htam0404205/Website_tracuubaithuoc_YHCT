package com.example.websiteyhct;

import com.example.websiteyhct.service.TraCuuService;
import com.example.websiteyhct.repository.BaiThuocRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.condition.EnabledIfEnvironmentVariable;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.server.LocalServerPort;
import org.springframework.test.context.DynamicPropertyRegistry;
import org.springframework.test.context.DynamicPropertySource;

import java.net.CookieManager;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.nio.charset.StandardCharsets;
import java.util.UUID;
import java.util.regex.Pattern;

import static org.assertj.core.api.Assertions.assertThat;

@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
class WebsiteYhctApplicationTests {

	private static final String TEST_PASSWORD = UUID.randomUUID().toString();

	@DynamicPropertySource
	static void taiKhoanKiemThu(DynamicPropertyRegistry properties) {
		properties.add("YHCT_ADMIN_USERNAME", () -> "test-admin");
		properties.add("YHCT_ADMIN_PASSWORD", () -> TEST_PASSWORD);
		properties.add("YHCT_EDITOR_USERNAME", () -> "test-editor");
		properties.add("YHCT_EDITOR_PASSWORD", () -> TEST_PASSWORD);
	}

	@Test
	void editorCoTheBienTapVaKhongTheXacNhanLienKet() throws Exception {
		String base = "http://localhost:" + port;
		URI login = URI.create(base + "/admin/login");
		try (HttpClient client = HttpClient.newBuilder().cookieHandler(new CookieManager()).build()) {
			var loginPage = client.send(HttpRequest.newBuilder(login).GET().build(), HttpResponse.BodyHandlers.ofString());
			var loggedIn = client.send(HttpRequest.newBuilder(login)
					.header("Content-Type", "application/x-www-form-urlencoded")
					.POST(HttpRequest.BodyPublishers.ofString(
							"username=test-editor&password=" + TEST_PASSWORD + "&_csrf=" + csrf(loginPage.body())))
					.build(), HttpResponse.BodyHandlers.discarding());
			assertThat(loggedIn.headers().firstValue("Location")).hasValueSatisfying(url -> assertThat(url).endsWith("/admin"));
			var form = client.send(HttpRequest.newBuilder(URI.create(base + "/admin/bai-thuoc/new")).GET().build(),
					HttpResponse.BodyHandlers.ofString());
			assertThat(form.statusCode()).isEqualTo(200);
			for (String path : new String[]{"/admin/lien-ket/0", "/admin/bai-thuoc/0/thanh-phan/0/sua",
					"/admin/bai-thuoc/0/thanh-phan/0/delete", "/admin/bai-thuoc/0/delete", "/admin/vi-thuoc/0/delete"}) {
				var response = client.send(HttpRequest.newBuilder(URI.create(base + path))
						.header("Content-Type", "application/x-www-form-urlencoded")
						.POST(HttpRequest.BodyPublishers.ofString("_csrf=" + csrf(form.body()))).build(),
						HttpResponse.BodyHandlers.discarding());
				assertThat(response.statusCode()).as(path).isEqualTo(403);
			}
		}
	}

	@Autowired
	private TraCuuService traCuuService;

	@Autowired
	private BaiThuocRepository baiThuocRepo;

	@LocalServerPort
	private int port;

	@Test
	void danhMucViThuocLocTruocKhiPhanTrang() throws Exception {
		var danhMuc = traCuuService.timViThuoc("", 0);
		String boPhanDung = traCuuService.danhSachBoPhanDung().stream()
				.filter(bp -> !traCuuService.timViThuoc("", "", bp, "ten-tang", 0, 10).isEmpty())
				.findFirst().orElseThrow();
		var ketQua = traCuuService.timViThuoc("", "", boPhanDung, "ten-tang", 0, 10);
		assertThat(ketQua.getTotalElements()).isPositive().isLessThan(danhMuc.getTotalElements());
		assertThat(ketQua).allMatch(v -> boPhanDung.equals(v.boPhanDung()));

		String query = URLEncoder.encode(boPhanDung, StandardCharsets.UTF_8);
		URI url = URI.create("http://localhost:" + port + "/vi-thuoc?boPhanDung=" + query);
		try (HttpClient client = HttpClient.newHttpClient()) {
			var response = client.send(HttpRequest.newBuilder(url).GET().build(),
					HttpResponse.BodyHandlers.ofString());
			assertThat(response.statusCode()).isEqualTo(200);
			assertThat(response.body()).contains(ketQua.getContent().getFirst().tenViThuoc());
		}
	}

	@Test
	void adminDangNhapVaTuChoiTepKhongPhaiAnh() throws Exception {
		String base = "http://localhost:" + port;
		URI login = URI.create(base + "/admin/login");
		try (HttpClient client = HttpClient.newBuilder().cookieHandler(new CookieManager()).build()) {
			var loginPage = client.send(HttpRequest.newBuilder(login).GET().build(), HttpResponse.BodyHandlers.ofString());
			var loggedIn = client.send(HttpRequest.newBuilder(login)
					.header("Content-Type", "application/x-www-form-urlencoded")
					.POST(HttpRequest.BodyPublishers.ofString(
							"username=test-admin&password=" + TEST_PASSWORD + "&_csrf=" + csrf(loginPage.body())))
					.build(), HttpResponse.BodyHandlers.discarding());
			assertThat(loggedIn.headers().firstValue("Location")).hasValueSatisfying(url -> assertThat(url).endsWith("/admin"));

			URI newHerb = URI.create(base + "/admin/vi-thuoc/new");
			var form = client.send(HttpRequest.newBuilder(newHerb).GET().build(), HttpResponse.BodyHandlers.ofString());
			assertThat(form.statusCode()).isEqualTo(200);
			String multipart = "--yhct-test\r\nContent-Disposition: form-data; name=\"_csrf\"\r\n\r\n"
					+ csrf(form.body()) + "\r\n--yhct-test\r\nContent-Disposition: form-data; "
					+ "name=\"hinhAnhFile\"; filename=\"invalid.jpg\"\r\nContent-Type: image/jpeg\r\n\r\n"
					+ "invalid image\r\n--yhct-test--\r\n";
			var response = client.send(HttpRequest.newBuilder(URI.create(base + "/admin/vi-thuoc"))
					.header("Content-Type", "multipart/form-data; boundary=yhct-test")
					.POST(HttpRequest.BodyPublishers.ofString(multipart)).build(), HttpResponse.BodyHandlers.discarding());
			assertThat(response.statusCode()).isEqualTo(302);
			assertThat(response.headers().firstValue("Location")).hasValueSatisfying(url -> assertThat(url).endsWith("/admin/vi-thuoc/new"));
		}
	}

	@Test
	@EnabledIfEnvironmentVariable(named = "YHCT_VERIFY_BOOK_PILOT", matches = "true")
	void traCuuToaSachKhiChuaCoTheLamSang() throws Exception {
		var toa = baiThuocRepo.findAll().stream()
				.filter(b -> b.getMaBaiThuoc().equals("SACH-NVH-HS-007"))
				.findFirst().orElseThrow();
		assertThat(toa.getTheLamSang()).isNull();
		try (HttpClient client = HttpClient.newHttpClient()) {
			String base = "http://localhost:" + port;
			var home = client.send(HttpRequest.newBuilder(URI.create(base + "/")).GET().build(),
					HttpResponse.BodyHandlers.ofString());
			assertThat(home.statusCode()).isEqualTo(200);
			assertThat(home.body()).contains("Suyễn kéo đàm");
			var detail = client.send(HttpRequest.newBuilder(URI.create(base + "/bai-thuoc/" + toa.getId()))
					.GET().build(), HttpResponse.BodyHandlers.ofString());
			assertThat(detail.statusCode()).isEqualTo(200);
			assertThat(detail.body()).contains("Suyễn kéo đàm", "Toa thuốc Đông y cổ truyền Việt Nam", "17");
		}
	}

	private String csrf(String html) {
		var token = Pattern.compile("name=\"_csrf\" value=\"([^\"]+)\"").matcher(html);
		assertThat(token.find()).isTrue();
		return token.group(1);
	}
}
