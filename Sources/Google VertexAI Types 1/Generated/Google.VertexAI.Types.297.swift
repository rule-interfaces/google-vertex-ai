public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureValueMetadata: Hashable, Sendable, JSON.Coded {
        @Named("generateTime")
        public var generateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(generateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.generateTime = generateTime
        }
    }
}
