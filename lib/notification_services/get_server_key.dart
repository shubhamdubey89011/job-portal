import 'package:googleapis_auth/auth_io.dart';

class GetServerKey {
  Future<String> getServerKeyToken() async {
    final scopes = [
      'https://www.googleapis.com/auth/userinfo.email',
      'https://www.googleapis.com/auth/firebase.database',
      'https://www.googleapis.com/auth/firebase.messaging',
    ];

    final client = await clientViaServiceAccount(
      ServiceAccountCredentials.fromJson({
        "type": "service_account",
        "project_id": "job-portal-a7342",
        "private_key_id": "e84d1c6fe3e767fa40d36a53f105ae59a7a500c8",
        "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCgJyvpCaQ9zDKD\nSj1Kq7Q54IhoNSSOL5rQ9ysSyc1+fIeSNeFONZU6RgP2DwthnU/cG6qEGcr487rN\nfDTW9/twVIETpvoEBpMCD43EAuOkcXxjh6VTjgws4OUK+Ccdelmzjw4gSeRGUf9Y\n+obCEkfLBbMCUvS1z7Q/r3zeSSereEwsmcYXBuQtM7vauyPHR/0FTyFXNCuLwxuC\nizadtTMQm7i3WKRlcj9iaA+CAEOgRkW+DFa7rbBneiNXZWO93z39prdJ8dzG9Zb8\n9AwE5qeI1f30DXEF19Cj6XI/tPZmKGcr6DIfos3ydJvs+tR8TVf55s+1nExztH0o\neCp+3JuPAgMBAAECggEAS7w6d6mnkdHO0Wd6NKWeRQB5gU4gS10XyVoZdHkaRIZ/\nVhVExsdwGm6h0OqsZy0NZvluWaoY4kHgROxH0KDUtvo/UBvWf7DcNE1GrTrwjANe\n33J2LF0wRMjVh6pyVO5XHSK5e2t2GAsOxfUzZPNgIBJB5Qd10cS3aKaEVloh+GPa\n93E+7XG6nT5ERzR4L3uSeVsNGS6ZlCT7C1m41QX9iyHCkON5bVEfSrRJf+Zvmh4d\nl1w6azsUuKrJbPBf123Y4RG3t1AXzSIhP+uQ/IeEEk31OBAob9J+eyAX3Y26TX7T\n4d/+9McoV+oKms23KwGm8iHeTjVvyram1td7O/jaAQKBgQDb+n64bzst4LSbpvG8\naP1YMtpNxWPK7EwweFJlBuALg8dW6M7yoDaKifCv+ntDpGWJ28WuB7HelgU7vvW3\n9+Z+LzkOXGUM1Y4WYSiBHeou2WcQKsXr4w+QQjphpn0A4TmGFhyCKBFdwyo2ARTt\nMvQ0t6jYXxLkG5FJkDcmMX1HvwKBgQC6YMphlwFvmZtDk6o345z3Hnh5RGbjcRZQ\nRi9EtrGU1vqYofLxd28lWdMPRZIWlEfjwH5I9JDmZ5kZnxh4TCLoIASEgitIf6l3\nE23U2MZHklc1oh1bG6/yjqGPOvCogfM6r5n8tuPMtONKQmVsswF/WF9mWrwsvMrn\nW3kJbZYgMQKBgEkkhkQPAA9mGsdygAhUpIBSEFIxotfTMBYhu8vJuG87tulH6Z+0\n882mxffNgnTgUb6/63/NITBQk5blDNDJxcMJMqB6ykK1M1Rvo8ciyj4fnWw7vKmN\nSxx9WOolMIU9XiIecgY5CmUxwnRIccvY2Gg69RJUsnRUUj+yixPQ+sYDAoGBALLm\nE30nUIaKAEIWbK5m+hUul193q/cnZs64/8hKQRzoWfTGhwcGqJZGqVQgaIDp5jOU\nYuOudaPjz06LqxZVpq//g7aZp+hYOheFe8hyJ6ktrC5cJSd95R7DkAqG/dgRnKI5\nSmsMNo8ZFo8COo7jKE3PSwtZjwS2V2FKKV1GZnMRAoGAM48Hi7LwdgYYeR36Jk8Q\nggXN0y2wRjikGll10vbYKKAd5oTPROcrEjV+WjKZ2AjIHfMD3wV51vcBqEbwf/8D\n6oKv5bbJZrjomUhbU18tva/1vFafc49v/YX7Fqe+Hfc10n3gWsdccINCGD1k9RaI\nrydRhm/zR0R0iwD7wk+vfTQ=\n-----END PRIVATE KEY-----\n",
        "client_email": "firebase-adminsdk-fbsvc@job-portal-a7342.iam.gserviceaccount.com",
        "client_id": "100761015639528543437",
        "auth_uri": "https://accounts.google.com/o/oauth2/auth",
        "token_uri": "https://oauth2.googleapis.com/token",
        "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
        "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-fbsvc%40job-portal-a7342.iam.gserviceaccount.com",
        "universe_domain": "googleapis.com"
      }
      ),
      scopes,
    );
    final accessServerKey = client.credentials.accessToken.data;
    return accessServerKey;
  }
}
