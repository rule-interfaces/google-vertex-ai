public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReadIndexDatapointsResponse: Hashable, Sendable, JSON.Coded {
        public var datapoints: [Google.VertexAI.GoogleCloudAiplatformV1IndexDatapoint]?

        public init(datapoints: [Google.VertexAI.GoogleCloudAiplatformV1IndexDatapoint]? = nil) {
            self.datapoints = datapoints
        }
    }
}
