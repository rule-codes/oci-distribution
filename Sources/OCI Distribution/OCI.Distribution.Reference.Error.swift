extension OCI.Distribution.Reference {
    @frozen public enum Error: Swift::Error, Sendable, Equatable {
        case invalid(String)
    }
}
