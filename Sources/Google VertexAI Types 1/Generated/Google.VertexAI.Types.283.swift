import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Attribution: Hashable, Sendable, JSON.Coded {
        @Named("approximationError")
        public var approximationError: Google.ProtocolBuffers.Floating?
        @Named("baselineOutputValue")
        public var baselineOutputValue: Google.ProtocolBuffers.Floating?
        @Named("featureAttributions")
        public var featureAttributions: JSON?
        @Named("instanceOutputValue")
        public var instanceOutputValue: Google.ProtocolBuffers.Floating?
        @Named("outputDisplayName")
        public var outputDisplayName: String?
        @Named("outputIndex")
        public var outputIndex: [Int32]?
        @Named("outputName")
        public var outputName: String?

        public init(
            approximationError: Google.ProtocolBuffers.Floating? = nil,
            baselineOutputValue: Google.ProtocolBuffers.Floating? = nil,
            featureAttributions: JSON? = nil,
            instanceOutputValue: Google.ProtocolBuffers.Floating? = nil,
            outputDisplayName: String? = nil,
            outputIndex: [Int32]? = nil,
            outputName: String? = nil
        ) {
            self.approximationError = approximationError
            self.baselineOutputValue = baselineOutputValue
            self.featureAttributions = featureAttributions
            self.instanceOutputValue = instanceOutputValue
            self.outputDisplayName = outputDisplayName
            self.outputIndex = outputIndex
            self.outputName = outputName
        }
    }
}
