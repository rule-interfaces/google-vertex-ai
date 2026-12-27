import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BatchReadFeatureValuesRequestPassThroughField: Hashable, Sendable, JSON.Coded {
        @Named("fieldName")
        public var fieldName: String?

        public init(fieldName: String? = nil) {
            self.fieldName = fieldName
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1AutomaticResources: Hashable, Sendable, JSON.Coded {
        @Named("maxReplicaCount")
        public var maxReplicaCount: Int32?
        @Named("minReplicaCount")
        public var minReplicaCount: Int32?

        public init(maxReplicaCount: Int32? = nil, minReplicaCount: Int32? = nil) {
            self.maxReplicaCount = maxReplicaCount
            self.minReplicaCount = minReplicaCount
        }
    }
}
