import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1JiraSourceJiraQueries: Hashable, Sendable, JSON.Coded {
        @Named("apiKeyConfig")
        public var apiKeyConfig: Google.VertexAI.GoogleCloudAiplatformV1ApiAuthApiKeyConfig?
        @Named("customQueries")
        public var customQueries: [String]?
        public var email: String?
        public var projects: [String]?
        @Named("serverUri")
        public var serverUri: String?

        public init(
            apiKeyConfig: Google.VertexAI.GoogleCloudAiplatformV1ApiAuthApiKeyConfig? = nil,
            customQueries: [String]? = nil,
            email: String? = nil,
            projects: [String]? = nil,
            serverUri: String? = nil
        ) {
            self.apiKeyConfig = apiKeyConfig
            self.customQueries = customQueries
            self.email = email
            self.projects = projects
            self.serverUri = serverUri
        }
    }
}
