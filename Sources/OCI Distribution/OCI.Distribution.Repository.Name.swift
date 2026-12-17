extension OCI.Distribution.Repository {

    @frozen public struct Name: Sendable, Equatable, Hashable, RawRepresentable {
        public let rawValue: String

        public init(_ text: some StringProtocol) throws(Error) {
            let text = String(text)
            for component in text.split(separator: "/", omittingEmptySubsequences: false) {
                guard Self.isComponent(Array(component.utf8)) else {
                    throw .invalid(text)
                }
            }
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

    private static func isComponent(_ bytes: [UInt8]) -> Bool {
        var index = 0
        while true {
            let start = index
            while index < bytes.count, isAlphanumeric(bytes[index]) { index += 1 }
            guard index > start else { return false }
            guard index < bytes.count else { return true }
            let separatorStart = index
            while index < bytes.count, !isAlphanumeric(bytes[index]) { index += 1 }
            let separator = bytes[separatorStart..<index]
            let valid =
                separator.elementsEqual([46]) || separator.elementsEqual([95])
                || separator.elementsEqual([95, 95]) || separator.allSatisfy { $0 == 45 }
            guard valid else { return false }
        }
    }
}

extension OCI.Distribution.Repository.Name: CustomStringConvertible {
    public var description: String { rawValue }
}
