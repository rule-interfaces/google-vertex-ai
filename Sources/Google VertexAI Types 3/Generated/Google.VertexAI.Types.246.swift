import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PointwiseMetricInstance: Hashable, Sendable, JSON.Coded {
        @Named("contentMapInstance")
        public var contentMapInstance: Google.VertexAI.GoogleCloudAiplatformV1ContentMap?
        @Named("jsonInstance")
        public var jsonInstance: String?

        public init(contentMapInstance: Google.VertexAI.GoogleCloudAiplatformV1ContentMap? = nil, jsonInstance: String? = nil) {
            self.contentMapInstance = contentMapInstance
            self.jsonInstance = jsonInstance
        }
    }
}
