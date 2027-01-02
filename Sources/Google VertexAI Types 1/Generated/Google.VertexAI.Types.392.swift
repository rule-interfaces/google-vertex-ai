public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ReasoningEngineContextSpecMemoryBankConfigTtlConfigGranularTtlConfig: Hashable, Sendable, JSON.Coded {
        @Named("createTtl")
        public var createTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("generateCreatedTtl")
        public var generateCreatedTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("generateUpdatedTtl")
        public var generateUpdatedTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
            createTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            generateCreatedTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            generateUpdatedTtl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
        ) {
            self.createTtl = createTtl
            self.generateCreatedTtl = generateCreatedTtl
            self.generateUpdatedTtl = generateUpdatedTtl
        }
    }
}
