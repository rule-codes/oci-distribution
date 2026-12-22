extension OCI.Distribution.Repository.Name {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalid(String)
    }
}

extension OCI.Distribution.Repository.Name.Error: Swift.Hashable {}
