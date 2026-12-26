extension OCI.Distribution {

    @frozen public struct Reference: Equatable, Hashable {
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
            let bytes = text.utf8
            var end = bytes.endIndex
            var digest: OCI.Image.Digest?
            if let at = bytes.firstIndex(of: 64) {
                digest = OCI.Image.Digest(rawValue: String(text[bytes.index(after: at)...]))
                guard digest != nil else { throw .invalid(text) }
                end = at
            }
            var start = bytes.startIndex
            var registry: Registry?
            if let slash = bytes[start..<end].firstIndex(of: 47), Registry.isValid(bytes[start..<slash]) {
                registry = Registry(validated: String(text[start..<slash]))
                start = bytes.index(after: slash)
            }
            var tag: Tag?
            if let colon = bytes[start..<end].lastIndex(of: 58) {
                let tagStart = bytes.index(after: colon)
                guard Tag.isValid(bytes[tagStart..<end]) else { throw .invalid(text) }
                tag = Tag(validated: String(text[tagStart..<end]))
                end = colon
            }
            guard Repository.Name.isValid(bytes[start..<end]) else {
                throw .invalid(text)
            }
            self.init(
                registry: registry,
                name: Repository.Name(validated: String(text[start..<end])),
                tag: tag,
                digest: digest
            )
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
        var length = name.description.utf8.count
        if let registry { length += registry.description.utf8.count + 1 }
        if let tag { length += tag.description.utf8.count + 1 }
        if let digest { length += digest.description.utf8.count + 1 }
        var text = ""
        text.reserveCapacity(length)
        if let registry {
            text += registry.description
            text += "/"
        }
        text += name.description
        if let tag {
            text += ":"
            text += tag.description
        }
        if let digest {
            text += "@"
            text += digest.description
        }
        return text
    }
}
