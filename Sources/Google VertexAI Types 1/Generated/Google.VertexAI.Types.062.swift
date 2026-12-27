public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PersistentDiskSpec: Hashable, Sendable, JSON.Coded {
        @Named("diskSizeGb")
        public var diskSizeGb: Coder::Coder.Text<Int64>?
        @Named("diskType")
        public var diskType: String?

        public init(diskSizeGb: Coder::Coder.Text<Int64>? = nil, diskType: String? = nil) {
            self.diskSizeGb = diskSizeGb
            self.diskType = diskType
        }
    }
}
