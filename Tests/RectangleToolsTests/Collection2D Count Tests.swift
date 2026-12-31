import Testing
import RectangleTools



struct Collection2DCountTests {
    @Test
    func countUsesBothMagnitudesBeforeMultiplyingAsInt() {
        let size = Int8Size(width: .min, height: -3)
        let rect = Int8Rect(x: 100, y: -10, width: .min, height: 3)

        #expect(size.count == 384)
        #expect(rect.count == 384)
        #expect(UInt8Size(width: 20, height: 20).count == 400)
    }


    @Test
    func countThroughCollection() {
        func count<C: Collection>(_ grid: C) -> Int { grid.count }

        let size = UInt16Size(width: .max, height: 32_768)
        let rect = IntRect(x: -3, y: 5, width: .max, height: 1)

        #expect(count(size) == 2_147_450_880)
        #expect(count(rect) == Int.max)
    }


    @Test
    func countAgreesWithIterationForZeroDimensions() {
        let size = IntSize(width: 0, height: -3)
        let rect = UIntRect(x: 10, y: 7, width: 3, height: 0)

        #expect(size.count == size.reduce(0) { n, _ in n + 1 })
        #expect(rect.count == rect.reduce(0) { n, _ in n + 1 })
        #expect(UIntSize(width: 0, height: 0).count == 0)
    }
}
