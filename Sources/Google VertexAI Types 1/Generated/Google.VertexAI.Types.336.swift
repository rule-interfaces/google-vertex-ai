import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineSpecSourceCodeSpecInlineSource: Hashable, Sendable, JSON.Coded {
        @Named("sourceArchive")
        public var sourceArchive: IETF.RFC.`4648`.Base64.Bytes?

        public init(sourceArchive: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.sourceArchive = sourceArchive
        }
    }
}
