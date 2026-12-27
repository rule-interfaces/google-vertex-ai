import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PscAutomatedEndpoints: Hashable, Sendable, JSON.Coded {
        @Named("matchAddress")
        public var matchAddress: String?
        public var network: String?
        @Named("projectId")
        public var projectId: String?

        public init(matchAddress: String? = nil, network: String? = nil, projectId: String? = nil) {
            self.matchAddress = matchAddress
            self.network = network
            self.projectId = projectId
        }
    }
}
