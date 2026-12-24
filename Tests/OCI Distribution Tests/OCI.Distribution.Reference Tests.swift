import Testing

@testable import OCI_Distribution

enum `OCI.Distribution.Reference Tests` {}

extension `OCI.Distribution.Reference Tests` {
    @Suite
    struct Test {
        static let digest = "sha256:6c3c624b58dbbcd3c0dd82b4c53f04194d1247c6eebdaab7c610cf7d66709b3b"

        @Test(arguments: [
            "ubuntu", "library/ubuntu:22.04", "ghcr.io/org/app:v1", "localhost/app",
            "localhost:5000/app:latest", "registry.example.com:443/a/b/c@\(digest)",
            "ghcr.io/org/app:v1@\(digest)", "org/app",
        ])
        func `a reference round-trips`(_ value: String) throws {
            #expect(try OCI.Distribution.Reference(value).description == value)
        }

        @Test
        func `the parts are read`() throws {
            let reference = try OCI.Distribution.Reference("localhost:5000/org/app:v1@\(Self.digest)")
            #expect(reference.registry?.rawValue == "localhost:5000")
            #expect(reference.name.rawValue == "org/app")
            #expect(reference.tag?.rawValue == "v1")
            #expect(reference.digest?.rawValue == Self.digest)
        }

        @Test
        func `a first component without a dot or colon is part of the name`() throws {
            let reference = try OCI.Distribution.Reference("org/app")
            #expect(reference.registry == nil)
            #expect(reference.name.rawValue == "org/app")
        }

        @Test(arguments: ["", "Ubuntu", "app:", "app:.x", "app@sha256:abc", "ghcr.io/", "a//b", "ghcr.io/App", "ghcr.io/a_.b:v1"])
        func `an invalid reference is rejected`(_ value: String) {
            #expect(throws: OCI.Distribution.Reference.Error.self) { try OCI.Distribution.Reference(value) }
        }

        @Test
        func `a raw value is read as a reference or refused`() throws {
            #expect(OCI.Distribution.Reference(rawValue: "org/app:v1") == (try OCI.Distribution.Reference("org/app:v1")))
            #expect(OCI.Distribution.Reference(rawValue: "Org/app") == nil)
        }
    }
}
