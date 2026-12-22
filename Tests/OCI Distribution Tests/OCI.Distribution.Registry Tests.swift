import Testing

@testable import OCI_Distribution

enum `OCI.Distribution.Registry Tests` {}

extension `OCI.Distribution.Registry Tests` {
    @Suite
    struct Test {
        @Test(arguments: ["localhost", "ghcr.io", "localhost:5000", "[::1]:5000"])
        func `a valid registry round-trips`(_ value: String) throws {
            #expect(try OCI.Distribution.Registry(value).description == value)
            #expect(OCI.Distribution.Registry(rawValue: value)?.rawValue == value)
        }

        @Test(arguments: ["", "org", "a_b.io", "ghcr.io/org"])
        func `an invalid registry is rejected`(_ value: String) {
            #expect(throws: OCI.Distribution.Registry.Error.self) { try OCI.Distribution.Registry(value) }
            #expect(OCI.Distribution.Registry(rawValue: value) == nil)
        }
    }
}
