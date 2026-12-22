extension OCI.Distribution.Tag {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalid(String)
    }
}

extension OCI.Distribution.Tag.Error: Swift.Hashable {}
