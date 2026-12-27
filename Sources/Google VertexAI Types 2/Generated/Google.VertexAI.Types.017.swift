import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleIamV1TestIamPermissionsResponse: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]?

        public init(permissions: [String]? = nil) {
            self.permissions = permissions
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BatchDedicatedResources: Hashable, Sendable, JSON.Coded {
        @Named("machineSpec")
        public var machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec?
        @Named("maxReplicaCount")
        public var maxReplicaCount: Int32?
        @Named("startingReplicaCount")
        public var startingReplicaCount: Int32?

        public init(machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec? = nil, maxReplicaCount: Int32? = nil, startingReplicaCount: Int32? = nil) {
            self.machineSpec = machineSpec
            self.maxReplicaCount = maxReplicaCount
            self.startingReplicaCount = startingReplicaCount
        }
    }
}
