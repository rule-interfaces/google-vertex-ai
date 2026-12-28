import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FunctionDeclaration: Hashable, Sendable, JSON.Coded {
        public var behavior: Google.VertexAI.GoogleCloudAiplatformV1FunctionDeclaration.Behavior?
        public var description: String?
        @Named("interimResponse")
        public var interimResponse: Google.VertexAI.GoogleCloudAiplatformV1FunctionDeclaration.InterimResponse?
        public var name: String?
        public var parameters: Google.VertexAI.GoogleCloudAiplatformV1Schema?
        @Named("parametersJsonSchema")
        public var parametersJsonSchema: JSON?
        public var response: Google.VertexAI.GoogleCloudAiplatformV1Schema?
        @Named("responseJsonSchema")
        public var responseJsonSchema: JSON?

        @inline(never)
        public init(
            behavior: Google.VertexAI.GoogleCloudAiplatformV1FunctionDeclaration.Behavior? = nil,
            description: String? = nil,
            interimResponse: Google.VertexAI.GoogleCloudAiplatformV1FunctionDeclaration.InterimResponse? = nil,
            name: String? = nil,
            parameters: Google.VertexAI.GoogleCloudAiplatformV1Schema? = nil,
            parametersJsonSchema: JSON? = nil,
            response: Google.VertexAI.GoogleCloudAiplatformV1Schema? = nil,
            responseJsonSchema: JSON? = nil
        ) {
            self.behavior = behavior
            self.description = description
            self.interimResponse = interimResponse
            self.name = name
            self.parameters = parameters
            self.parametersJsonSchema = parametersJsonSchema
            self.response = response
            self.responseJsonSchema = responseJsonSchema
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionDeclaration.Behavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSPECIFIED": .unspecified
            case "BLOCKING": .blocking
            case "NON_BLOCKING": .nonBlocking
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "UNSPECIFIED"
        case .blocking: "BLOCKING"
        case .nonBlocking: "NON_BLOCKING"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionDeclaration.InterimResponse {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INTERIM_RESPONSE_UNSPECIFIED": .interimResponseUnspecified
            case "AUTO": .auto
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .interimResponseUnspecified: "INTERIM_RESPONSE_UNSPECIFIED"
        case .auto: "AUTO"
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionDeclaration {
    public enum Behavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case blocking
        case nonBlocking
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionDeclaration {
    public enum InterimResponse: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case interimResponseUnspecified
        case auto
        case enabled
        case disabled
        case other(String)
    }
}
