import Testing

@testable import OCI_Distribution

enum `OCI.Distribution.Tag Tests` {}

extension `OCI.Distribution.Tag Tests` {
    @Suite
    struct Test {
        @Test(arguments: ["latest", "v1.0.0", "_x", "A-b.c_d", String(repeating: "a", count: 128)])
        func `a valid tag round-trips`(_ value: String) throws {
            #expect(try OCI.Distribution.Tag(value).description == value)
        }

        @Test(arguments: ["", ".a", "-a", "a:b", "a/b", String(repeating: "a", count: 129)])
        func `an invalid tag is rejected`(_ value: String) {
            #expect(throws: OCI.Distribution.Tag.Error.self) { try OCI.Distribution.Tag(value) }
        }

        @Test
        func `a raw value is read as a tag or refused`() {
            #expect(OCI.Distribution.Tag(rawValue: "v1.0.0")?.rawValue == "v1.0.0")
            #expect(OCI.Distribution.Tag(rawValue: ".a") == nil)
        }
    }
}
