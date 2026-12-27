import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReadFeatureValuesResponseEntityView: Hashable, Sendable, JSON.Coded {
        public var data: [Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponseEntityViewData]?
        @Named("entityId")
        public var entityId: String?

        public init(data: [Google.VertexAI.GoogleCloudAiplatformV1ReadFeatureValuesResponseEntityViewData]? = nil, entityId: String? = nil) {
            self.data = data
            self.entityId = entityId
        }
    }
}
