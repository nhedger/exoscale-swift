public extension Exoscale {
    /// A resource that another resource refers to, such as an instance's template.
    ///
    /// The type parameter names the kind of resource and doesn't change what is stored.
    struct Reference<Resource>: Hashable, Codable, Sendable {
        /// The resource's identifier, when the API includes it.
        public let id: String?
        /// The resource's name, when the API includes it.
        public let name: String?

        /// Creates a reference, for example for previews and tests.
        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension [String: String?] {
    /// Adds a label filter as the API expects it in a query: one `labels[key]=value` parameter
    /// per label.
    func filtering(labels: [String: String]?) -> Self {
        let parameters = (labels ?? [:]).map { key, value -> (String, String?) in ("labels[\(key)]", value) }
        return merging(parameters) { $1 }
    }
}
