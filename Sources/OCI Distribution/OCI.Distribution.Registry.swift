extension OCI.Distribution {

    @frozen public struct Registry: Sendable, Equatable, Hashable, RawRepresentable {
        public let rawValue: String

        public init(_ text: some StringProtocol) throws(Error) {
            let text = String(text)
            guard Self.isValid(text.utf8) else {
                throw .invalid(text)
            }
            self.rawValue = text
        }

        internal init(validated text: String) {
            self.rawValue = text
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

extension OCI.Distribution.Registry {
    internal static func isValid(_ bytes: some Swift.Collection<UInt8>) -> Bool {
        guard !bytes.isEmpty else { return false }
        var hasSeparator = false
        for byte in bytes {
            switch byte {
            case 97...122, 65...90, 48...57, 45, 91, 93: break
            case 46, 58: hasSeparator = true
            default: return false
            }
        }
        return hasSeparator || bytes.elementsEqual("localhost".utf8)
    }
}

extension OCI.Distribution.Registry: CustomStringConvertible {
    public var description: String { rawValue }
}
