import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerationConfigRoutingConfigManualRoutingMode: Hashable, Sendable, JSON.Coded {
        @Named("modelName")
        public var modelName: String?

        public init(modelName: String? = nil) {
            self.modelName = modelName
        }
    }
}
