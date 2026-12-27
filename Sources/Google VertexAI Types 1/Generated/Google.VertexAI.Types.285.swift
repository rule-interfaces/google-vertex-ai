import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Attribution: Hashable, Sendable, JSON.Coded {
        @Named("approximationError")
        public var approximationError: Double?
        @Named("baselineOutputValue")
        public var baselineOutputValue: Double?
        @Named("featureAttributions")
        public var featureAttributions: JSON?
        @Named("instanceOutputValue")
        public var instanceOutputValue: Double?
        @Named("outputDisplayName")
        public var outputDisplayName: String?
        @Named("outputIndex")
        public var outputIndex: [Int32]?
        @Named("outputName")
        public var outputName: String?

        public init(
            approximationError: Double? = nil,
            baselineOutputValue: Double? = nil,
            featureAttributions: JSON? = nil,
            instanceOutputValue: Double? = nil,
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
