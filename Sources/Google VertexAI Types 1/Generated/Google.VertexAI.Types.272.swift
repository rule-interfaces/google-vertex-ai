import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1LustreMount: Hashable, Sendable, JSON.Coded {
        public var filesystem: String?
        @Named("instanceIp")
        public var instanceIp: String?
        @Named("mountPoint")
        public var mountPoint: String?
        @Named("volumeHandle")
        public var volumeHandle: String?

        public init(filesystem: String? = nil, instanceIp: String? = nil, mountPoint: String? = nil, volumeHandle: String? = nil) {
            self.filesystem = filesystem
            self.instanceIp = instanceIp
            self.mountPoint = mountPoint
            self.volumeHandle = volumeHandle
        }
    }
}
