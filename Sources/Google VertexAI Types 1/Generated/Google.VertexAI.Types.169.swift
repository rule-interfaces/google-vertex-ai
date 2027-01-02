import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1DiskSpec: Hashable, Sendable, JSON.Coded {
        @Named("bootDiskSizeGb")
        public var bootDiskSizeGb: Int32?
        @Named("bootDiskType")
        public var bootDiskType: String?

        public init(bootDiskSizeGb: Int32? = nil, bootDiskType: String? = nil) {
            self.bootDiskSizeGb = bootDiskSizeGb
            self.bootDiskType = bootDiskType
        }
    }
}
