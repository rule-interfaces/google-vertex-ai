import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookExecutionJobCustomEnvironmentSpec: Hashable, Sendable, JSON.Coded {
        @Named("machineSpec")
        public var machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec?
        @Named("networkSpec")
        public var networkSpec: Google.VertexAI.GoogleCloudAiplatformV1NetworkSpec?
        @Named("persistentDiskSpec")
        public var persistentDiskSpec: Google.VertexAI.GoogleCloudAiplatformV1PersistentDiskSpec?
        @Named("shieldedInstanceConfig")
        public var shieldedInstanceConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobCustomEnvironmentSpecShieldedInstanceConfig?

        public init(
            machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec? = nil,
            networkSpec: Google.VertexAI.GoogleCloudAiplatformV1NetworkSpec? = nil,
            persistentDiskSpec: Google.VertexAI.GoogleCloudAiplatformV1PersistentDiskSpec? = nil,
            shieldedInstanceConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookExecutionJobCustomEnvironmentSpecShieldedInstanceConfig? = nil
        ) {
            self.machineSpec = machineSpec
            self.networkSpec = networkSpec
            self.persistentDiskSpec = persistentDiskSpec
            self.shieldedInstanceConfig = shieldedInstanceConfig
        }
    }
}
