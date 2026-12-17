import Testing

@testable import OCI_Distribution

enum `OCI.Distribution.Repository.Name Tests` {}

extension `OCI.Distribution.Repository.Name Tests` {
    @Suite
    struct Test {
        @Test(arguments: ["library/ubuntu", "a", "a.b", "a_b", "a__b", "a---b", "my-org/my.app/sub_dir"])
        func `a valid name round-trips`(_ value: String) throws {
            #expect(try OCI.Distribution.Repository.Name(value).description == value)
        }

        @Test(arguments: ["", "A", "a/", "/a", "a//b", "a___b", "a._b", ".a", "a-", "a b"])
        func `an invalid name is rejected`(_ value: String) {
            #expect(throws: OCI.Distribution.Repository.Name.Error.self) {
                try OCI.Distribution.Repository.Name(value)
            }
        }
    }
}
