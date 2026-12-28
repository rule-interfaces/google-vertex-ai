import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1JiraSource: Hashable, Sendable, JSON.Coded {
        @Named("jiraQueries")
        public var jiraQueries: [Google.VertexAI.GoogleCloudAiplatformV1JiraSourceJiraQueries]?

        public init(jiraQueries: [Google.VertexAI.GoogleCloudAiplatformV1JiraSourceJiraQueries]? = nil) {
            self.jiraQueries = jiraQueries
        }
    }
}
