public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigTtlConfig: Hashable, Sendable, JSON.Coded {
        @Named("defaultTtl")
        public var defaultTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("granularTtlConfig")
        public var granularTtlConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigTtlConfigGranularTtlConfig?
        @Named("memoryRevisionDefaultTtl")
        public var memoryRevisionDefaultTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
            defaultTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            granularTtlConfig: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigTtlConfigGranularTtlConfig? = nil,
            memoryRevisionDefaultTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
        ) {
            self.defaultTtl = defaultTtl
            self.granularTtlConfig = granularTtlConfig
            self.memoryRevisionDefaultTtl = memoryRevisionDefaultTtl
        }
    }
}
