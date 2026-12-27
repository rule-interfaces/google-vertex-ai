public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Tenant: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: Google.VertexAI.GoogleCloudAiplatformV1Tenant.TypeValue?

        public init(id: String? = nil, type: Google.VertexAI.GoogleCloudAiplatformV1Tenant.TypeValue? = nil) {
            self.id = id
            self.type = type
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Tenant.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "WORKSPACE_CUSTOMER": .workspaceCustomer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .workspaceCustomer: "WORKSPACE_CUSTOMER"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Tenant {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case workspaceCustomer
        case other(String)
    }
}
