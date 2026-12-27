import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GroundingMetadataSourceFlaggingUri: Hashable, Sendable, JSON.Coded {
        @Named("flagContentUri")
        public var flagContentUri: String?
        @Named("sourceId")
        public var sourceId: String?

        public init(flagContentUri: String? = nil, sourceId: String? = nil) {
            self.flagContentUri = flagContentUri
            self.sourceId = sourceId
        }
    }
}
