import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../network/dio_client.dart';

part 'dio_provider.g.dart';

/// Provides configured Dio instance
///
/// This is a singleton provider (keepAlive: true) because:
/// - We want ONE Dio instance for the entire app
/// - Dio maintains internal connection pooling
/// - Creating multiple instances wastes resources
///
/// The @Riverpod annotation with keepAlive: true ensures this
/// provider never gets disposed, even when no widgets are listening.
@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final dioClient = DioClient();
  return dioClient.instance;
}
