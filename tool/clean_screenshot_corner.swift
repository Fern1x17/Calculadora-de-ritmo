// Al ejecutar la app con `flutter test` aparece un punto negro de 1 pt en la
// esquina superior izquierda de la pantalla (no sale en la app normal). Este
// script lo tapa con el color de la barra de estado junto a él.
// Uso: swift tool/clean_screenshot_corner.swift <captura.png>...
import CoreGraphics
import Foundation
import ImageIO
import UniformTypeIdentifiers

for path in CommandLine.arguments.dropFirst() {
    let url = URL(fileURLWithPath: path) as CFURL
    guard let src = CGImageSourceCreateWithURL(url, nil),
          let img = CGImageSourceCreateImageAtIndex(src, 0, nil) else { fatalError("no se pudo leer \(path)") }
    let w = img.width, h = img.height
    var px = [UInt8](repeating: 0, count: w * h * 4)
    let ctx = CGContext(data: &px, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4,
                        space: CGColorSpace(name: CGColorSpace.sRGB)!,
                        bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!
    ctx.draw(img, in: CGRect(x: 0, y: 0, width: w, height: h))

    let size = 6  // 1 pt = 3 px a @3x; margen para el antialiasing
    let ref = (size * w + size) * 4
    for y in 0..<size {
        for x in 0..<size {
            let i = (y * w + x) * 4
            px[i] = px[ref]; px[i + 1] = px[ref + 1]; px[i + 2] = px[ref + 2]
        }
    }

    let out = CGContext(data: &px, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4,
                        space: CGColorSpace(name: CGColorSpace.sRGB)!,
                        bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue)!.makeImage()!
    let dest = CGImageDestinationCreateWithURL(url, UTType.png.identifier as CFString, 1, nil)!
    CGImageDestinationAddImage(dest, out, nil)
    guard CGImageDestinationFinalize(dest) else { fatalError("no se pudo escribir \(path)") }
}
