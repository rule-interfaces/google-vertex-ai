import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AuthConfig: Hashable, Sendable, JSON.Coded {
        @Named("apiKeyConfig")
        public var apiKeyConfig: Google.VertexAI.GoogleCloudAiplatformV1AuthConfigApiKeyConfig?
        @Named("authType")
        public var authType: Google.VertexAI.GoogleCloudAiplatformV1AuthConfig.AuthType?
        @Named("googleServiceAccountConfig")
        public var googleServiceAccountConfig: Google.VertexAI.GoogleCloudAiplatformV1AuthConfigGoogleServiceAccountConfig?
        @Named("httpBasicAuthConfig")
        public var httpBasicAuthConfig: Google.VertexAI.GoogleCloudAiplatformV1AuthConfigHttpBasicAuthConfig?
        @Named("oauthConfig")
        public var oauthConfig: Google.VertexAI.GoogleCloudAiplatformV1AuthConfigOauthConfig?
        @Named("oidcConfig")
        public var oidcConfig: Google.VertexAI.GoogleCloudAiplatformV1AuthConfigOidcConfig?

        public init(
            apiKeyConfig: Google.VertexAI.GoogleCloudAiplatformV1AuthConfigApiKeyConfig? = nil,
            authType: Google.VertexAI.GoogleCloudAiplatformV1AuthConfig.AuthType? = nil,
            googleServiceAccountConfig: Google.VertexAI.GoogleCloudAiplatformV1AuthConfigGoogleServiceAccountConfig? = nil,
            httpBasicAuthConfig: Google.VertexAI.GoogleCloudAiplatformV1AuthConfigHttpBasicAuthConfig? = nil,
            oauthConfig: Google.VertexAI.GoogleCloudAiplatformV1AuthConfigOauthConfig? = nil,
            oidcConfig: Google.VertexAI.GoogleCloudAiplatformV1AuthConfigOidcConfig? = nil
        ) {
            self.apiKeyConfig = apiKeyConfig
            self.authType = authType
            self.googleServiceAccountConfig = googleServiceAccountConfig
            self.httpBasicAuthConfig = httpBasicAuthConfig
            self.oauthConfig = oauthConfig
            self.oidcConfig = oidcConfig
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AuthConfig.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTH_TYPE_UNSPECIFIED": .authTypeUnspecified
            case "NO_AUTH": .noAuth
            case "API_KEY_AUTH": .apiKeyAuth
            case "HTTP_BASIC_AUTH": .httpBasicAuth
            case "GOOGLE_SERVICE_ACCOUNT_AUTH": .googleServiceAccountAuth
            case "OAUTH": .oauth
            case "OIDC_AUTH": .oidcAuth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authTypeUnspecified: "AUTH_TYPE_UNSPECIFIED"
        case .noAuth: "NO_AUTH"
        case .apiKeyAuth: "API_KEY_AUTH"
        case .httpBasicAuth: "HTTP_BASIC_AUTH"
        case .googleServiceAccountAuth: "GOOGLE_SERVICE_ACCOUNT_AUTH"
        case .oauth: "OAUTH"
        case .oidcAuth: "OIDC_AUTH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1AuthConfig {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authTypeUnspecified
        case noAuth
        case apiKeyAuth
        case httpBasicAuth
        case googleServiceAccountAuth
        case oauth
        case oidcAuth
        case other(String)
    }
}
