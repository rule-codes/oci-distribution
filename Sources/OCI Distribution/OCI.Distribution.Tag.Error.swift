extension OCI.Distribution.Tag {
    @frozen public enum Error: Swift::Error, Sendable, Equatable {
        case invalid(String)
    }
}
