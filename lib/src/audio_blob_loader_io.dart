import 'dart:typed_data';

Future<Uint8List> loadBlobUrlBytes(String blobUrl) {
  throw UnsupportedError('Blob URLs are only supported on web.');
}

void revokeBlobUrl(String blobUrl) {}
