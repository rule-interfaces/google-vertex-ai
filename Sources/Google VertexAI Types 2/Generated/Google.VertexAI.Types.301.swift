import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExternalApi: Hashable, Sendable, JSON.Coded {
        @Named("apiAuth")
        public var apiAuth: Google.VertexAI.GoogleCloudAiplatformV1ApiAuth?
        @Named("apiSpec")
        public var apiSpec: Google.VertexAI.GoogleCloudAiplatformV1ExternalApi.ApiSpec?
        @Named("authConfig")
        public var authConfig: Google.VertexAI.GoogleCloudAiplatformV1AuthConfig?
        @Named("elasticSearchParams")
        public var elasticSearchParams: Google.VertexAI.GoogleCloudAiplatformV1ExternalApiElasticSearchParams?
        public var endpoint: String?
        @Named("simpleSearchParams")
        public var simpleSearchParams: JSON?

        public init(
            apiAuth: Google.VertexAI.GoogleCloudAiplatformV1ApiAuth? = nil,
            apiSpec: Google.VertexAI.GoogleCloudAiplatformV1ExternalApi.ApiSpec? = nil,
            authConfig: Google.VertexAI.GoogleCloudAiplatformV1AuthConfig? = nil,
            elasticSearchParams: Google.VertexAI.GoogleCloudAiplatformV1ExternalApiElasticSearchParams? = nil,
            endpoint: String? = nil,
            simpleSearchParams: JSON? = nil
        ) {
            self.apiAuth = apiAuth
            self.apiSpec = apiSpec
            self.authConfig = authConfig
            self.elasticSearchParams = elasticSearchParams
            self.endpoint = endpoint
            self.simpleSearchParams = simpleSearchParams
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExternalApi.ApiSpec {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "API_SPEC_UNSPECIFIED": .apiSpecUnspecified
            case "SIMPLE_SEARCH": .simpleSearch
            case "ELASTIC_SEARCH": .elasticSearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiSpecUnspecified: "API_SPEC_UNSPECIFIED"
        case .simpleSearch: "SIMPLE_SEARCH"
        case .elasticSearch: "ELASTIC_SEARCH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExternalApi {
    public enum ApiSpec: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiSpecUnspecified
        case simpleSearch
        case elasticSearch
        case other(String)
    }
}
