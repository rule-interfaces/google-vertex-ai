import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1TensorboardTensor: Hashable, Sendable, JSON.Coded {
        public var value: IETF.RFC.`4648`.Base64.Bytes?
        @Named("versionNumber")
        public var versionNumber: Int32?

        public init(value: IETF.RFC.`4648`.Base64.Bytes? = nil, versionNumber: Int32? = nil) {
            self.value = value
            self.versionNumber = versionNumber
        }
    }
}
