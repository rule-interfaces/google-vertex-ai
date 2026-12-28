import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExplanationMetadata: Hashable, Sendable, JSON.Coded {
        @Named("featureAttributionsSchemaUri")
        public var featureAttributionsSchemaUri: String?
        public var inputs: [String: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadata]?
        @Named("latentSpaceSource")
        public var latentSpaceSource: String?
        public var outputs: [String: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataOutputMetadata]?

        public init(
            featureAttributionsSchemaUri: String? = nil,
            inputs: [String: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadata]? = nil,
            latentSpaceSource: String? = nil,
            outputs: [String: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataOutputMetadata]? = nil
        ) {
            self.featureAttributionsSchemaUri = featureAttributionsSchemaUri
            self.inputs = inputs
            self.latentSpaceSource = latentSpaceSource
            self.outputs = outputs
        }
    }
}
