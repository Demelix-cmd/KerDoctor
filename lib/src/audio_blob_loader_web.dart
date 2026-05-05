import 'dart:html' as html;
import 'dart:typed_data';

Future<Uint8List> loadBlobUrlBytes(String blobUrl) async {
  final request = await html.HttpRequest.request(
    blobUrl,
    responseType: 'arraybuffer',
  );
  final buffer = request.response as ByteBuffer?;
  if (buffer == null) {
    throw Exception('Impossible de charger le fichier audio.');
  }
  return Uint8List.view(buffer);
}

void revokeBlobUrl(String blobUrl) {
  html.Url.revokeObjectUrl(blobUrl);
}
