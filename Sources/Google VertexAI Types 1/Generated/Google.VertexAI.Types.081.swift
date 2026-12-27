import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PreTunedModel: Hashable, Sendable, JSON.Coded {
        @Named("baseModel")
        public var baseModel: String?
        @Named("checkpointId")
        public var checkpointId: String?
        @Named("tunedModelName")
        public var tunedModelName: String?

        public init(baseModel: String? = nil, checkpointId: String? = nil, tunedModelName: String? = nil) {
            self.baseModel = baseModel
            self.checkpointId = checkpointId
            self.tunedModelName = tunedModelName
        }
    }
}
