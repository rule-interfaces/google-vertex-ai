import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExportModelRequestOutputConfig: Hashable, Sendable, JSON.Coded {
        @Named("artifactDestination")
        public var artifactDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination?
        @Named("exportFormatId")
        public var exportFormatId: String?
        @Named("imageDestination")
        public var imageDestination: Google.VertexAI.GoogleCloudAiplatformV1ContainerRegistryDestination?

        public init(
            artifactDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
            exportFormatId: String? = nil,
            imageDestination: Google.VertexAI.GoogleCloudAiplatformV1ContainerRegistryDestination? = nil
        ) {
            self.artifactDestination = artifactDestination
            self.exportFormatId = exportFormatId
            self.imageDestination = imageDestination
        }
    }
}
