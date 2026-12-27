import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExplanationMetadataOverrideInputMetadataOverride: Hashable, Sendable, JSON.Coded {
        @Named("inputBaselines")
        public var inputBaselines: [JSON]?

        public init(inputBaselines: [JSON]? = nil) {
            self.inputBaselines = inputBaselines
        }
    }
}
