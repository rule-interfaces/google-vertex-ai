public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReadTensorboardSizeResponse: Hashable, Sendable, JSON.Coded {
        @Named("storageSizeByte")
        public var storageSizeByte: Coder::Coder.Text<Int64>?

        public init(storageSizeByte: Coder::Coder.Text<Int64>? = nil) {
            self.storageSizeByte = storageSizeByte
        }
    }
}
