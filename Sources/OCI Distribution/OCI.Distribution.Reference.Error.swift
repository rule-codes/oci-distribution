extension OCI.Distribution.Reference {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalid(String)
    }
}

extension OCI.Distribution.Reference.Error: Swift.Hashable {}
