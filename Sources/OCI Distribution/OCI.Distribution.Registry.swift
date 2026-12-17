extension OCI.Distribution {

    @frozen public struct Registry: Sendable, Equatable, Hashable, RawRepresentable {
        public let rawValue: String

        public init(_ text: some StringProtocol) throws(Error) {
            let text = String(text)
            guard
                text.contains(".") || text.contains(":") || text == "localhost",
                !text.isEmpty,
                text.utf8.allSatisfy({ byte in
                    (97...122).contains(byte) || (65...90).contains(byte) || (48...57).contains(byte)
                        || [46, 45, 58, 91, 93].contains(byte)
                })
            else {
                throw .invalid(text)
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

extension OCI.Distribution.Registry: CustomStringConvertible {
    public var description: String { rawValue }
}
