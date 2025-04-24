class ApiUrl {
  const ApiUrl._();

  static const _baseUrl = 'https://api.learnova.info/api/v1';
  static const loginUrl = '$_baseUrl/auth/login';
  static const userUrl = '$_baseUrl/user/profile';
  static const refreshUrl = '$_baseUrl/auth/refresh-token';

  static const videoUrl = 'https://api.pexels.com/videos/search?query=education&orientation=portrait&per_page=100';
  static const apiKey = 'EbXkEAHOq4f0aSSWNOb44qtd3nzdVuaN27oxe8w2XMW8WndGSzdy1htY';
}