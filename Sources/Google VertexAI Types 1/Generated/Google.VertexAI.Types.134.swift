import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1IdMatcher: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeaturestoreOnlineServingConfigScaling: Hashable, Sendable, JSON.Coded {
        @Named("cpuUtilizationTarget")
        public var cpuUtilizationTarget: Int32?
        @Named("maxNodeCount")
        public var maxNodeCount: Int32?
        @Named("minNodeCount")
        public var minNodeCount: Int32?

        public init(cpuUtilizationTarget: Int32? = nil, maxNodeCount: Int32? = nil, minNodeCount: Int32? = nil) {
            self.cpuUtilizationTarget = cpuUtilizationTarget
            self.maxNodeCount = maxNodeCount
            self.minNodeCount = minNodeCount
        }
    }
}
