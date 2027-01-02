import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NearestNeighborsNeighbor: Hashable, Sendable, JSON.Coded {
        public var distance: Google.ProtocolBuffers.Floating?
        @Named("entityId")
        public var entityId: String?
        @Named("entityKeyValues")
        public var entityKeyValues: Google.VertexAI.GoogleCloudAiplatformV1FetchFeatureValuesResponse?

        public init(distance: Google.ProtocolBuffers.Floating? = nil, entityId: String? = nil, entityKeyValues: Google.VertexAI.GoogleCloudAiplatformV1FetchFeatureValuesResponse? = nil) {
            self.distance = distance
            self.entityId = entityId
            self.entityKeyValues = entityKeyValues
        }
    }
}
