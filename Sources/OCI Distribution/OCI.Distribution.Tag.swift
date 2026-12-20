extension OCI.Distribution {

    @frozen public struct Tag: Sendable, Equatable, Hashable, RawRepresentable {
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

extension OCI.Distribution.Tag {
    internal static func isValid(_ bytes: some Swift.Collection<UInt8>) -> Bool {
        guard let first = bytes.first, bytes.count <= 128, isWord(first) else { return false }
        return bytes.dropFirst().allSatisfy { isWord($0) || $0 == 46 || $0 == 45 }
    }

    private static func isWord(_ byte: UInt8) -> Bool {
        (97...122).contains(byte) || (65...90).contains(byte) || (48...57).contains(byte) || byte == 95
    }
}

extension OCI.Distribution.Tag: CustomStringConvertible {
    public var description: String { rawValue }
}
