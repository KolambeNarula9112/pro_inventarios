import 'package:equatable/equatable.dart';

class MediaUpload extends Equatable {
  final String id;
  final String url;

  const MediaUpload({required this.id, required this.url});
  @override
  List<Object?> get props => [id];
}
