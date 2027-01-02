import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SamplingStrategyRandomSampleConfig: Hashable, Sendable, JSON.Coded {
        @Named("sampleRate")
        public var sampleRate: Google.ProtocolBuffers.Floating?

        public init(sampleRate: Google.ProtocolBuffers.Floating? = nil) {
            self.sampleRate = sampleRate
        }
    }
}

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelMonitoringAlertConfigEmailAlertConfig: Hashable, Sendable, JSON.Coded {
        @Named("userEmails")
        public var userEmails: [String]?

        public init(userEmails: [String]? = nil) {
            self.userEmails = userEmails
        }
    }
}
