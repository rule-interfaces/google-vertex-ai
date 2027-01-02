import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecBuildSpec: Hashable, Sendable, JSON.Coded {
        @Named("serviceAccount")
        public var serviceAccount: String?
        @Named("workerPool")
        public var workerPool: String?

        public init(serviceAccount: String? = nil, workerPool: String? = nil) {
            self.serviceAccount = serviceAccount
            self.workerPool = workerPool
        }
    }
}
