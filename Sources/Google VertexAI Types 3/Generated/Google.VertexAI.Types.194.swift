public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1WorkerPoolSpec: Hashable, Sendable, JSON.Coded {
        @Named("containerSpec")
        public var containerSpec: Google.VertexAI.GoogleCloudAiplatformV1ContainerSpec?
        @Named("diskSpec")
        public var diskSpec: Google.VertexAI.GoogleCloudAiplatformV1DiskSpec?
        @Named("lustreMounts")
        public var lustreMounts: [Google.VertexAI.GoogleCloudAiplatformV1LustreMount]?
        @Named("machineSpec")
        public var machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec?
        @Named("nfsMounts")
        public var nfsMounts: [Google.VertexAI.GoogleCloudAiplatformV1NfsMount]?
        @Named("pythonPackageSpec")
        public var pythonPackageSpec: Google.VertexAI.GoogleCloudAiplatformV1PythonPackageSpec?
        @Named("replicaCount")
        public var replicaCount: Coder::Coder.Text<Int64>?

        public init(
            containerSpec: Google.VertexAI.GoogleCloudAiplatformV1ContainerSpec? = nil,
            diskSpec: Google.VertexAI.GoogleCloudAiplatformV1DiskSpec? = nil,
            lustreMounts: [Google.VertexAI.GoogleCloudAiplatformV1LustreMount]? = nil,
            machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec? = nil,
            nfsMounts: [Google.VertexAI.GoogleCloudAiplatformV1NfsMount]? = nil,
            pythonPackageSpec: Google.VertexAI.GoogleCloudAiplatformV1PythonPackageSpec? = nil,
            replicaCount: Coder::Coder.Text<Int64>? = nil
        ) {
            self.containerSpec = containerSpec
            self.diskSpec = diskSpec
            self.lustreMounts = lustreMounts
            self.machineSpec = machineSpec
            self.nfsMounts = nfsMounts
            self.pythonPackageSpec = pythonPackageSpec
            self.replicaCount = replicaCount
        }
    }
}
