class Product {
  final int id;
  final String nome;
  final double preco;
  final String categoria;
  final String imagem;
  final int userId;
  final String? userName;

  Product({
    required this.id,
    required this.nome,
    required this.preco,
    required this.categoria,
    required this.imagem,
    required this.userId,
    this.userName,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      nome: json['nome'] ?? '',
      preco: double.tryParse(json['preco'].toString()) ?? 0.0,
      categoria: json['categoria'] ?? '',
      imagem: json['imagem'] ?? '',
      userId: json['user_id'] ?? 0,
      userName: json['user_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'preco': preco,
      'categoria': categoria,
      'imagem': imagem,
      'user_id': userId,
    };
  }
}
