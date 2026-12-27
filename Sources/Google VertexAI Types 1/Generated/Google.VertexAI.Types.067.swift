import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ShieldedVmConfig: Hashable, Sendable, JSON.Coded {
        @Named("enableSecureBoot")
        public var enableSecureBoot: Bool?

        public init(enableSecureBoot: Bool? = nil) {
            self.enableSecureBoot = enableSecureBoot
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1OnlineEvaluatorStateDetails: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}
