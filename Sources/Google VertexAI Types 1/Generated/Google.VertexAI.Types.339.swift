public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReadTensorboardUsageResponsePerUserUsageData: Hashable, Sendable, JSON.Coded {
        public var username: String?
        @Named("viewCount")
        public var viewCount: Coder::Coder.Text<Int64>?

        public init(username: String? = nil, viewCount: Coder::Coder.Text<Int64>? = nil) {
            self.username = username
            self.viewCount = viewCount
        }
    }
}
