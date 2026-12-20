extension OCI.Distribution.Repository {

    @frozen public struct Name: Sendable, Equatable, Hashable, RawRepresentable {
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

extension OCI.Distribution.Repository.Name {
    private static func isAlphanumeric(_ byte: UInt8) -> Bool {
        (97...122).contains(byte) || (48...57).contains(byte)
    }

    internal static func isValid(_ bytes: some Swift.Collection<UInt8>) -> Bool {
        var index = bytes.startIndex
        while true {
            let start = index
            while index < bytes.endIndex, isAlphanumeric(bytes[index]) { index = bytes.index(after: index) }
            guard index > start else { return false }
            guard index < bytes.endIndex else { return true }
            if bytes[index] == 47 {
                index = bytes.index(after: index)
                continue
            }
            let separatorStart = index
            while index < bytes.endIndex, !isAlphanumeric(bytes[index]), bytes[index] != 47 {
                index = bytes.index(after: index)
            }
            let separator = bytes[separatorStart..<index]
            let length = separator.count
            let first = bytes[separatorStart]
            let valid =
                (first == 46 && length == 1) || (first == 95 && length <= 2)
                || (first == 45 && separator.allSatisfy { $0 == 45 })
            guard valid else { return false }
        }
    }
}

extension OCI.Distribution.Repository.Name: CustomStringConvertible {
    public var description: String { rawValue }
}
