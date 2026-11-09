import Foundation

public extension Exoscale {
    /// A template SKS node pools of a Kubernetes version can be created from.
    struct SKSTemplate: Hashable, Codable, Sendable {
        /// The template's identifier.
        public let id: String
        /// The template's name.
        public let name: String?
        /// The kind of nodes the template is for.
        public let variant: SKSNodepool.TemplateVariant?
        /// When the template was registered.
        public let createdAt: Date?

        /// Creates a template, for example for previews and tests.
        public init(
            id: String,
            name: String? = nil,
            variant: SKSNodepool.TemplateVariant? = nil,
            createdAt: Date? = nil
        ) {
            self.id = id
            self.name = name
            self.variant = variant
            self.createdAt = createdAt
        }

        enum CodingKeys: String, CodingKey {
            case id, name, variant
            case createdAt = "created-at"
        }
    }
}
