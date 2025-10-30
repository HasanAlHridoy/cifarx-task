part of '../api_client.export.dart';

enum TokenType { authToken, bearerToken, stripe }

class PublicApiOptions {
  Options get options => Options(
    headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
  );
}

class ProtectedApiOptions {
  ProtectedApiOptions({required this.cacheService, this.tokenType});

  final CacheService cacheService;
  final TokenType? tokenType;

  Future<Options> get options async {
    final bearerToken = await cacheService.bearerToken;
    final authToken = await cacheService.authToken;
    // final residenceToken = await cacheService.residenceToken;

    return Options(
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        if (tokenType == TokenType.bearerToken)
          'Authorization': 'Bearer $bearerToken',
        //'Authorization': 'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI2ODgyOWY4ZDc2NTkwZDZkMTA4OTE1ZTMiLCJyb2xlIjoiYWRtaW4iLCJpYXQiOjE3NTU1MTY0MjgsImV4cCI6MTc1ODEwODQyOH0.GHShQ0fMh8gUgIRzTBxJyck0JWzPuOPA1xya6v_1Cms',
        if (tokenType == TokenType.authToken) 'token': authToken,
        // if (tokenType == TokenType.stripe) 'Authorization': 'Bearer ${Env.stripeSecretKey}',
      },
    );
  }
}
