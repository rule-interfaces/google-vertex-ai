import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DedicatedResources: Hashable, Sendable, JSON.Coded {
        @Named("autoscalingMetricSpecs")
        public var autoscalingMetricSpecs: [Google.VertexAI.GoogleCloudAiplatformV1AutoscalingMetricSpec]?
        @Named("machineSpec")
        public var machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec?
        @Named("maxReplicaCount")
        public var maxReplicaCount: Int32?
        @Named("minReplicaCount")
        public var minReplicaCount: Int32?
        @Named("requiredReplicaCount")
        public var requiredReplicaCount: Int32?
        public var spot: Bool?

        public init(
            autoscalingMetricSpecs: [Google.VertexAI.GoogleCloudAiplatformV1AutoscalingMetricSpec]? = nil,
            machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec? = nil,
            maxReplicaCount: Int32? = nil,
            minReplicaCount: Int32? = nil,
            requiredReplicaCount: Int32? = nil,
            spot: Bool? = nil
        ) {
            self.autoscalingMetricSpecs = autoscalingMetricSpecs
            self.machineSpec = machineSpec
            self.maxReplicaCount = maxReplicaCount
            self.minReplicaCount = minReplicaCount
            self.requiredReplicaCount = requiredReplicaCount
            self.spot = spot
        }
    }
}
