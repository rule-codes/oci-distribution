extension OCI.Distribution {

    @frozen public struct Reference: Sendable, Equatable, Hashable {
        public let registry: Registry?
        public let name: Repository.Name
        public let tag: Tag?
        public let digest: OCI.Image.Digest?

        public init(
            registry: Registry? = nil,
            name: Repository.Name,
            tag: Tag? = nil,
            digest: OCI.Image.Digest? = nil
        ) {
            self.registry = registry
            self.name = name
            self.tag = tag
            self.digest = digest
        }

        public init(_ text: some StringProtocol) throws(Error) {
            let text = String(text)
            var rest = Substring(text)
            var digest: OCI.Image.Digest?
            if let at = rest.firstIndex(of: "@") {
                digest = OCI.Image.Digest(rawValue: String(rest[rest.index(after: at)...]))
                guard digest != nil else { throw .invalid(text) }
                rest = rest[..<at]
            }
            var registry: Registry?
            if let slash = rest.firstIndex(of: "/"), let host = Registry(rawValue: String(rest[..<slash])) {
                registry = host
                rest = rest[rest.index(after: slash)...]
            }
            var tag: Tag?
            if let colon = rest.lastIndex(of: ":") {
                tag = Tag(rawValue: String(rest[rest.index(after: colon)...]))
                guard tag != nil else { throw .invalid(text) }
                rest = rest[..<colon]
            }
            guard let name = Repository.Name(rawValue: String(rest)) else {
                throw .invalid(text)
            }
            self.init(registry: registry, name: name, tag: tag, digest: digest)
        }

        public init?(rawValue: String) {
            do throws(Error) {
                try self.init(rawValue)
            } catch {
                return nil
            }
        }
    }
}

extension OCI.Distribution.Reference: CustomStringConvertible {
    public var description: String {
        var text = registry.map { "\($0)/" } ?? ""
        text += "\(name)"
        if let tag { text += ":\(tag)" }
        if let digest { text += "@\(digest)" }
        return text
    }
}
