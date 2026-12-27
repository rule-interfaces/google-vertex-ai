import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SearchEntryPoint: Hashable, Sendable, JSON.Coded {
        @Named("renderedContent")
        public var renderedContent: String?
        @Named("sdkBlob")
        public var sdkBlob: IETF.RFC.`4648`.Base64.Bytes?

        public init(renderedContent: String? = nil, sdkBlob: IETF.RFC.`4648`.Base64.Bytes? = nil) {
            self.renderedContent = renderedContent
            self.sdkBlob = sdkBlob
        }
    }
}
