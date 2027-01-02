import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GoogleDriveSource: Hashable, Sendable, JSON.Coded {
        @Named("resourceIds")
        public var resourceIds: [Google.VertexAI.GoogleCloudAiplatformV1GoogleDriveSourceResourceId]?

        public init(resourceIds: [Google.VertexAI.GoogleCloudAiplatformV1GoogleDriveSourceResourceId]? = nil) {
            self.resourceIds = resourceIds
        }
    }
}
