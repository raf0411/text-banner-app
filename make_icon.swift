import AppKit

let size = 1024
let out = CommandLine.arguments[1]

func hex(_ r: Int, _ g: Int, _ b: Int) -> CGColor {
    CGColor(srgbRed: CGFloat(r) / 255, green: CGFloat(g) / 255, blue: CGFloat(b) / 255, alpha: 1)
}

let background = hex(0x23, 0x20, 0x38) // Color.background
let yellow1    = hex(0xF7, 0xE4, 0x76) // Color.yellow1
let black      = hex(0, 0, 0)

let ctx = CGContext(
    data: nil, width: size, height: size, bitsPerComponent: 8, bytesPerRow: 0,
    space: CGColorSpace(name: CGColorSpace.sRGB)!,
    bitmapInfo: CGImageAlphaInfo.noneSkipLast.rawValue // no alpha (App Store requirement)
)!

// Flip to top-left origin so the pixel grid reads naturally
ctx.translateBy(x: 0, y: CGFloat(size))
ctx.scaleBy(x: 1, y: -1)

// Background
ctx.setFillColor(background)
ctx.fill(CGRect(x: 0, y: 0, width: size, height: size))

// Banner card: yellow fill + thick black stroke (same style as the app's buttons)
let banner = CGRect(x: 152, y: 292, width: 720, height: 440)
let path = CGPath(roundedRect: banner, cornerWidth: 72, cornerHeight: 72, transform: nil)
ctx.addPath(path)
ctx.setFillColor(yellow1)
ctx.fillPath()
ctx.addPath(path)
ctx.setStrokeColor(black)
ctx.setLineWidth(32)
ctx.strokePath()

// Pixel "A" + text cursor (VT323-like retro pixels)
let glyph = [
    ".###.....",
    "#...#....",
    "#...#....",
    "#####....",
    "#...#....",
    "#...#....",
    "#...#.###",
]
let px: CGFloat = 40
let cols = CGFloat(glyph[0].count), rows = CGFloat(glyph.count)
let originX = banner.midX - cols * px / 2
let originY = banner.midY - rows * px / 2

ctx.setFillColor(black)
for (r, line) in glyph.enumerated() {
    for (c, ch) in line.enumerated() where ch == "#" {
        ctx.fill(CGRect(x: originX + CGFloat(c) * px, y: originY + CGFloat(r) * px, width: px, height: px))
    }
}

let image = ctx.makeImage()!
let rep = NSBitmapImageRep(cgImage: image)
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: out))
print("Wrote \(out)")
