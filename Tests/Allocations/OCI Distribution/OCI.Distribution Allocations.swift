#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OCI_Distribution
    import Testing

    extension Allocations {
        @Testing::Test
        func `a reference and its parts allocate at most their text`() throws {
            let registry = try OCI.Distribution.Registry("registry.example.com")
            let name = try OCI.Distribution.Repository.Name("library/nginx")
            let tag = try OCI.Distribution.Tag("1.27.3-alpine")
            let reference = OCI.Distribution.Reference(registry: registry, name: name, tag: tag)

            Self.record("OCI.Distribution.Reference.init(registry:name:tag:digest:)", expected: 0) {
                Benchmark.consume(OCI.Distribution.Reference(registry: registry, name: name, tag: tag))
            }
            Self.record("OCI.Distribution.Reference.description", expected: 1) {
                Benchmark.consume(reference.description)
            }
            Self.record("OCI.Distribution.Registry.description", expected: 0) {
                Benchmark.consume(registry.description)
            }
            Self.record("OCI.Distribution.Repository.Name.description", expected: 0) {
                Benchmark.consume(name.description)
            }
            Self.record("OCI.Distribution.Tag.description", expected: 0) {
                Benchmark.consume(tag.description)
            }
        }
    }
#endif
