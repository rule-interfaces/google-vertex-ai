public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ResourcePool: Hashable, Sendable, JSON.Coded {
        @Named("autoscalingSpec")
        public var autoscalingSpec: Google.VertexAI.GoogleCloudAiplatformV1ResourcePoolAutoscalingSpec?
        @Named("diskSpec")
        public var diskSpec: Google.VertexAI.GoogleCloudAiplatformV1DiskSpec?
        public var id: String?
        @Named("machineSpec")
        public var machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec?
        @Named("replicaCount")
        public var replicaCount: Coder::Coder.Text<Int64>?
        @Named("usedReplicaCount")
        public var usedReplicaCount: Coder::Coder.Text<Int64>?

        public init(
            autoscalingSpec: Google.VertexAI.GoogleCloudAiplatformV1ResourcePoolAutoscalingSpec? = nil,
            diskSpec: Google.VertexAI.GoogleCloudAiplatformV1DiskSpec? = nil,
            id: String? = nil,
            machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec? = nil,
            replicaCount: Coder::Coder.Text<Int64>? = nil,
            usedReplicaCount: Coder::Coder.Text<Int64>? = nil
        ) {
            self.autoscalingSpec = autoscalingSpec
            self.diskSpec = diskSpec
            self.id = id
            self.machineSpec = machineSpec
            self.replicaCount = replicaCount
            self.usedReplicaCount = usedReplicaCount
        }
    }
}
