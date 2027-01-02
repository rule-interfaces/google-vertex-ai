import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PredictRequestResponseLoggingConfig: Hashable, Sendable, JSON.Coded {
        @Named("bigqueryDestination")
        public var bigqueryDestination: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination?
        public var enabled: Bool?
        @Named("samplingRate")
        public var samplingRate: Google.ProtocolBuffers.Floating?

        public init(bigqueryDestination: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination? = nil, enabled: Bool? = nil, samplingRate: Google.ProtocolBuffers.Floating? = nil) {
            self.bigqueryDestination = bigqueryDestination
            self.enabled = enabled
            self.samplingRate = samplingRate
        }
    }
}
