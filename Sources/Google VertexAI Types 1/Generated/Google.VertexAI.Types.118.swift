public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1BigQueryRequestSetSamplingConfig: Hashable, Sendable, JSON.Coded {
        @Named("samplingCount")
        public var samplingCount: Int32?
        @Named("samplingDuration")
        public var samplingDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("samplingMethod")
        public var samplingMethod: Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSetSamplingConfig.SamplingMethod?

        public init(
            samplingCount: Int32? = nil,
            samplingDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            samplingMethod: Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSetSamplingConfig.SamplingMethod? = nil
        ) {
            self.samplingCount = samplingCount
            self.samplingDuration = samplingDuration
            self.samplingMethod = samplingMethod
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSetSamplingConfig.SamplingMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SAMPLING_METHOD_UNSPECIFIED": .samplingMethodUnspecified
            case "RANDOM": .random
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .samplingMethodUnspecified: "SAMPLING_METHOD_UNSPECIFIED"
        case .random: "RANDOM"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1BigQueryRequestSetSamplingConfig {
    public enum SamplingMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case samplingMethodUnspecified
        case random
        case other(String)
    }
}
