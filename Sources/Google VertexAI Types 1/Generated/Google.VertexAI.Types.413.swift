import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AuthConfigApiKeyConfig: Hashable, Sendable, JSON.Coded {
        @Named("apiKeySecret")
        public var apiKeySecret: String?
        @Named("apiKeyString")
        public var apiKeyString: String?
        @Named("httpElementLocation")
        public var httpElementLocation: Google.VertexAI.GoogleCloudAiplatformV1AuthConfigApiKeyConfig.HttpElementLocation?
        public var name: String?

        public init(
            apiKeySecret: String? = nil,
            apiKeyString: String? = nil,
            httpElementLocation: Google.VertexAI.GoogleCloudAiplatformV1AuthConfigApiKeyConfig.HttpElementLocation? = nil,
            name: String? = nil
        ) {
            self.apiKeySecret = apiKeySecret
            self.apiKeyString = apiKeyString
            self.httpElementLocation = httpElementLocation
            self.name = name
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AuthConfigApiKeyConfig.HttpElementLocation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HTTP_IN_UNSPECIFIED": .httpInUnspecified
            case "HTTP_IN_QUERY": .httpInQuery
            case "HTTP_IN_HEADER": .httpInHeader
            case "HTTP_IN_PATH": .httpInPath
            case "HTTP_IN_BODY": .httpInBody
            case "HTTP_IN_COOKIE": .httpInCookie
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .httpInUnspecified: "HTTP_IN_UNSPECIFIED"
        case .httpInQuery: "HTTP_IN_QUERY"
        case .httpInHeader: "HTTP_IN_HEADER"
        case .httpInPath: "HTTP_IN_PATH"
        case .httpInBody: "HTTP_IN_BODY"
        case .httpInCookie: "HTTP_IN_COOKIE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AuthConfigApiKeyConfig {
    public enum HttpElementLocation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case httpInUnspecified
        case httpInQuery
        case httpInHeader
        case httpInPath
        case httpInBody
        case httpInCookie
        case other(String)
    }
}
