import 'package:dio/dio.dart';

/// Lớp ProductModel để ánh xạ dữ liệu JSON
/// (Lớp này không thay đổi so với phiên bản http)
class ProductModel {
  final int id;
  final String title;
  final double price;
  final String description;
  final String image;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.image,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      image: json['image'],
    );
  }
}

/// Hàm để gọi API và lấy danh sách sản phẩm bằng DIO
///
/// Trả về một List<ProductModel> nếu thành công.
/// Ném ra một Exception nếu yêu cầu thất bại.
Future<List<ProductModel>> fetchProducts() async {
  // Khởi tạo một đối tượng Dio
  final dio = Dio();

  try {
    // Thực hiện yêu cầu GET
    final response = await dio.get('https://fakestoreapi.com/products');

    // Dio tự động kiểm tra statusCode trong khoảng 2xx,
    // nếu không sẽ ném ra DioException.
    if (response.statusCode == 200) {
      // Dữ liệu trả về nằm trong response.data
      // Dio tự động giải mã JSON nếu content-type là application/json
      List<dynamic> productJson = response.data;
      return productJson.map((json) => ProductModel.fromJson(json)).toList();
    } else {
      // Trường hợp này ít khi xảy ra với Dio nếu không có cấu hình đặc biệt,
      // nhưng để đây cho chắc chắn.
      throw Exception('Server trả về mã trạng thái: ${response.statusCode}');
    }
  } on DioException catch (e) {
    // Bắt và xử lý các lỗi liên quan đến Dio (mất mạng, timeout, lỗi server...)
    // Bạn có thể log lỗi chi tiết hơn ở đây nếu cần.
    // Ví dụ: print(e.message);
    throw Exception('Không thể tải dữ liệu sản phẩm: ${e.message}');
  } catch (e) {
    // Bắt các lỗi khác không lường trước được
    throw Exception('Đã có lỗi không mong muốn xảy ra: $e');
  }
}