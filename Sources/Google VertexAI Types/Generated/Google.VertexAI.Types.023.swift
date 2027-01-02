import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1UnmanagedContainerModel: Hashable, Sendable, JSON.Coded {
        @Named("artifactUri")
        public var artifactUri: String?
        @Named("containerSpec")
        public var containerSpec: Google.VertexAI.GoogleCloudAiplatformV1ModelContainerSpec?
        @Named("predictSchemata")
        public var predictSchemata: Google.VertexAI.GoogleCloudAiplatformV1PredictSchemata?

        @inline(never)
        public init(
            artifactUri: String? = nil,
            containerSpec: Google.VertexAI.GoogleCloudAiplatformV1ModelContainerSpec? = nil,
            predictSchemata: Google.VertexAI.GoogleCloudAiplatformV1PredictSchemata? = nil
        ) {
            self.artifactUri = artifactUri
            self.containerSpec = containerSpec
            self.predictSchemata = predictSchemata
        }
    }
}
