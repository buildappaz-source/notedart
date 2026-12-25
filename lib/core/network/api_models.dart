/// Auto-generated Dart models inferred from REST API Response JSON examples.
/// Edit response examples in api/endpoints.json or the REST API panel to update.

class InventoryDto {
  final int? id;
  final String? title;
  final bool? completed;
  final int? userId;

  const InventoryDto({this.id, this.title, this.completed, this.userId});

  factory InventoryDto.fromJson(Map<String, dynamic> json) {
    return InventoryDto(
      id: json['id'] as int?,
      title: json['title'] as String?,
      completed: json['completed'] as bool?,
      userId: json['userId'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'completed': completed,
        'userId': userId,
      };
}

class DeleteResponse {
  final bool? deleted;
  final int? id;

  const DeleteResponse({this.deleted, this.id});

  factory DeleteResponse.fromJson(Map<String, dynamic> json) {
    return DeleteResponse(
      deleted: json['deleted'] as bool?,
      id: json['id'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'deleted': deleted,
        'id': id,
      };
}
