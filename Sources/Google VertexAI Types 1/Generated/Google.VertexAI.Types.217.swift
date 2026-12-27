import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RubricBasedInstructionFollowingInstance: Hashable, Sendable, JSON.Coded {
        @Named("jsonInstance")
        public var jsonInstance: String?

        public init(jsonInstance: String? = nil) {
            self.jsonInstance = jsonInstance
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SafetyInstance: Hashable, Sendable, JSON.Coded {
        public var prediction: String?

        public init(prediction: String? = nil) {
            self.prediction = prediction
        }
    }
}
