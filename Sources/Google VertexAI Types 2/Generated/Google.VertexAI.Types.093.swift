import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Examples: Hashable, Sendable, JSON.Coded {
        @Named("exampleGcsSource")
        public var exampleGcsSource: Google.VertexAI.GoogleCloudAiplatformV1ExamplesExampleGcsSource?
        @Named("nearestNeighborSearchConfig")
        public var nearestNeighborSearchConfig: JSON?
        @Named("neighborCount")
        public var neighborCount: Int32?
        public var presets: Google.VertexAI.GoogleCloudAiplatformV1Presets?

        public init(
            exampleGcsSource: Google.VertexAI.GoogleCloudAiplatformV1ExamplesExampleGcsSource? = nil,
            nearestNeighborSearchConfig: JSON? = nil,
            neighborCount: Int32? = nil,
            presets: Google.VertexAI.GoogleCloudAiplatformV1Presets? = nil
        ) {
            self.exampleGcsSource = exampleGcsSource
            self.nearestNeighborSearchConfig = nearestNeighborSearchConfig
            self.neighborCount = neighborCount
            self.presets = presets
        }
    }
}
