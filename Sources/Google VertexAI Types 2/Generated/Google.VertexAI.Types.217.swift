public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExplanationMetadataOverride: Hashable, Sendable, JSON.Coded {
        public var inputs: [String: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataOverrideInputMetadataOverride]?

        public init(inputs: [String: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataOverrideInputMetadataOverride]? = nil) {
            self.inputs = inputs
        }
    }
}
