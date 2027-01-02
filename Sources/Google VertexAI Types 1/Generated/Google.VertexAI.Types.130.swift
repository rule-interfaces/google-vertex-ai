import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureOnlineStoreBigtableBigtableMetadata: Hashable, Sendable, JSON.Coded {
        @Named("instanceId")
        public var instanceId: String?
        @Named("tableId")
        public var tableId: String?
        @Named("tenantProjectId")
        public var tenantProjectId: String?

        public init(instanceId: String? = nil, tableId: String? = nil, tenantProjectId: String? = nil) {
            self.instanceId = instanceId
            self.tableId = tableId
            self.tenantProjectId = tenantProjectId
        }
    }
}
