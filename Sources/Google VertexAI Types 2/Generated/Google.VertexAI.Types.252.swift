import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1RaySpec: Hashable, Sendable, JSON.Coded {
        @Named("headNodeResourcePoolId")
        public var headNodeResourcePoolId: String?
        @Named("imageUri")
        public var imageUri: String?
        @Named("rayClusterAutoscalingSpec")
        public var rayClusterAutoscalingSpec: Google.VertexAI.GoogleCloudAiplatformV1RayClusterAutoscalingSpec?
        @Named("rayLogsSpec")
        public var rayLogsSpec: Google.VertexAI.GoogleCloudAiplatformV1RayLogsSpec?
        @Named("rayMetricSpec")
        public var rayMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1RayMetricSpec?
        @Named("resourcePoolImages")
        public var resourcePoolImages: [String: String]?

        public init(
            headNodeResourcePoolId: String? = nil,
            imageUri: String? = nil,
            rayClusterAutoscalingSpec: Google.VertexAI.GoogleCloudAiplatformV1RayClusterAutoscalingSpec? = nil,
            rayLogsSpec: Google.VertexAI.GoogleCloudAiplatformV1RayLogsSpec? = nil,
            rayMetricSpec: Google.VertexAI.GoogleCloudAiplatformV1RayMetricSpec? = nil,
            resourcePoolImages: [String: String]? = nil
        ) {
            self.headNodeResourcePoolId = headNodeResourcePoolId
            self.imageUri = imageUri
            self.rayClusterAutoscalingSpec = rayClusterAutoscalingSpec
            self.rayLogsSpec = rayLogsSpec
            self.rayMetricSpec = rayMetricSpec
            self.resourcePoolImages = resourcePoolImages
        }
    }
}
