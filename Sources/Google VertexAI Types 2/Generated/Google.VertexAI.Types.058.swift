import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureOnlineStoreBigtable: Hashable, Sendable, JSON.Coded {
        @Named("autoScaling")
        public var autoScaling: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtableAutoScaling?
        @Named("bigtableMetadata")
        public var bigtableMetadata: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtableBigtableMetadata?
        @Named("enableDirectBigtableAccess")
        public var enableDirectBigtableAccess: Bool?
        public var zone: String?

        public init(
            autoScaling: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtableAutoScaling? = nil,
            bigtableMetadata: Google.VertexAI.GoogleCloudAiplatformV1FeatureOnlineStoreBigtableBigtableMetadata? = nil,
            enableDirectBigtableAccess: Bool? = nil,
            zone: String? = nil
        ) {
            self.autoScaling = autoScaling
            self.bigtableMetadata = bigtableMetadata
            self.enableDirectBigtableAccess = enableDirectBigtableAccess
            self.zone = zone
        }
    }
}
