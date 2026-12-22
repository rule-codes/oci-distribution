extension OCI.Distribution.Registry {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalid(String)
    }
}

extension OCI.Distribution.Registry.Error: Swift.Hashable {}
