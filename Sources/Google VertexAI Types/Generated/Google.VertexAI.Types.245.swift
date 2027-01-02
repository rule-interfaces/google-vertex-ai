import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationInstanceMapInstance: Hashable, Sendable, JSON.Coded {
        @Named("mapInstance")
        public var mapInstance: [String: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceData]?

        public init(mapInstance: [String: Google.VertexAI.GoogleCloudAiplatformV1EvaluationInstanceInstanceData]? = nil) {
            self.mapInstance = mapInstance
        }
    }
}
