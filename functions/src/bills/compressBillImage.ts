import {onObjectFinalized, StorageEvent} from "firebase-functions/v2/storage";
import {getStorage} from "firebase-admin/storage";
import {logger} from "firebase-functions";
import sharp from "sharp";
import * as path from "path";
import * as os from "os";
import * as fs from "fs";

const TARGET_BYTES = 300 * 1024; // 300kb ceiling
const MAX_WIDTH = 1600;
const MIN_WIDTH = 800;
const MIN_QUALITY = 30;

interface CompressResult {
  buffer: Buffer;
  finalQuality: number;
  finalWidth: number;
}

export const compressBillImage = onObjectFinalized(
  {
    region: "us-central1",
    memory: "512MiB",
    timeoutSeconds: 60,
  },
  async (event: StorageEvent) => {
    const filePath = event.data.name;
    const contentType = event.data.contentType;
    const customMetadata = event.data.metadata || {};

    if (!contentType?.startsWith("image/")) return;
    if (customMetadata.compressed === "true") return;

    const bucket = getStorage().bucket(event.data.bucket);
    const fileName = path.basename(filePath);
    const tempLocalFile = path.join(os.tmpdir(), fileName);
    const originalSize = Number(event.data.size);

    await bucket.file(filePath).download({destination: tempLocalFile});

    const {buffer, finalQuality, finalWidth} =
     await compressToTarget(tempLocalFile);

    if (buffer.length > TARGET_BYTES) {
      logger.warn("Bill image hit compression floor above target size", {
        filePath,
        originalSizeKB: Math.round(originalSize / 1024),
        finalSizeKB: Math.round(buffer.length / 1024),
        targetKB: TARGET_BYTES / 1024,
        finalQuality,
        finalWidth,
      });
    } else {
      logger.info("Bill image compressed", {
        filePath,
        originalSizeKB: Math.round(originalSize / 1024),
        finalSizeKB: Math.round(buffer.length / 1024),
        finalQuality,
        finalWidth,
      });
    }

    await bucket.file(filePath).save(buffer, {
      metadata: {
        contentType: "image/jpeg",
        metadata: {compressed: "true"},
      },
    });

    fs.unlinkSync(tempLocalFile);
  }
);

/**
 * Compresses an image to fit within TARGET_BYTES by progressively
 * lowering JPEG quality, then reducing width if needed.
 * @param {string} inputPath - Local filesystem path to the source image.
 * @return {Promise<CompressResult>} The compressed buffer and final
 * quality/width used.
 */
async function compressToTarget(inputPath: string): Promise<CompressResult> {
  let width = MAX_WIDTH;
  let quality = 75;

  let buffer = await sharp(inputPath)
    .resize({width, withoutEnlargement: true})
    .jpeg({quality})
    .toBuffer();

  while (buffer.length > TARGET_BYTES && quality > MIN_QUALITY) {
    quality -= 10;
    buffer = await sharp(inputPath)
      .resize({width, withoutEnlargement: true})
      .jpeg({quality})
      .toBuffer();
  }

  while (buffer.length > TARGET_BYTES && width > MIN_WIDTH) {
    width -= 200;
    quality = 60;
    buffer = await sharp(inputPath)
      .resize({width, withoutEnlargement: true})
      .jpeg({quality})
      .toBuffer();
  }

  return {buffer, finalQuality: quality, finalWidth: width};
}
