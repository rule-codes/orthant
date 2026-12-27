import Foundation
import Orthant
import Testing

enum `Orthant decoding Tests` {}

extension `Orthant decoding Tests` {
    @Suite struct `Decoding preserves the orthant dimension` {
        @Test func `Every three dimensional orthant round trips`() throws {
            for orthant in try Orthant<3>.allCases {
                let data = try JSONEncoder().encode(orthant)
                #expect(try JSONDecoder().decode(Orthant<3>.self, from: data) == orthant)
            }
        }

        @Test func `An orthant encodes as its directions from axis 0, without its dimension`() throws {
            let orthant = Orthant<3> { $0 == 0 ? .negative : .positive }
            let encoded = try JSONEncoder().encode(orthant)
            #expect(encoded == (try JSONEncoder().encode([Direction.negative, .positive, .positive])))
            #expect(try JSONDecoder().decode([Direction].self, from: encoded) == [.negative, .positive, .positive])
        }

        @Test func `Decoding rejects fewer directions than the dimension`() throws {
            let data = try JSONEncoder().encode([Direction.positive])
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(Orthant<2>.self, from: data)
            }
        }

        @Test func `Decoding rejects more directions than the dimension`() throws {
            let data = try JSONEncoder().encode([Direction.positive, .negative, .positive])
            let error = #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(Orthant<2>.self, from: data)
            }
            guard case .dataCorrupted = error else {
                Issue.record("Expected corrupted data, got \(String(describing: error))")
                return
            }
        }

        @Test func `Zero dimensions decode only an empty sequence`() throws {
            let empty = Orthant<0>(repeating: .positive)
            let data = try JSONEncoder().encode(empty)
            #expect(try JSONDecoder().decode(Orthant<0>.self, from: data) == empty)
            #expect(throws: DecodingError.self) {
                try JSONDecoder().decode(
                    Orthant<0>.self,
                    from: JSONEncoder().encode([Direction.positive])
                )
            }
        }

        @Test func `A negative dimension decodes from nothing`() {
            func decode<let N: Int>(_: [N of Direction].Type) throws -> Orthant<N> {
                try JSONDecoder().decode(Orthant<N>.self, from: Data("[]".utf8))
            }
            #expect(throws: DecodingError.self) { _ = try decode([-1 of Direction].self) }
        }

        @Test func `Zero dimensions contain one self opposite orthant`() throws {
            let empty = Orthant<0>(repeating: .positive)
            #expect(try Orthant<0>.count == 1)
            #expect(try empty.ordinal == 0)
            #expect(try Array(Orthant<0>.allCases) == [empty])
            #expect(empty.opposite == empty)
        }
    }
}
