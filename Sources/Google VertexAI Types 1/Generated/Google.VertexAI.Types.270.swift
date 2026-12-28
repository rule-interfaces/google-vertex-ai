import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExplanationMetadataOutputMetadata: Hashable, Sendable, JSON.Coded {
        @Named("displayNameMappingKey")
        public var displayNameMappingKey: String?
        @Named("indexDisplayNameMapping")
        public var indexDisplayNameMapping: JSON?
        @Named("outputTensorName")
        public var outputTensorName: String?

        public init(displayNameMappingKey: String? = nil, indexDisplayNameMapping: JSON? = nil, outputTensorName: String? = nil) {
            self.displayNameMappingKey = displayNameMappingKey
            self.indexDisplayNameMapping = indexDisplayNameMapping
            self.outputTensorName = outputTensorName
        }
    }
}
