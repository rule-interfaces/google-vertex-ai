public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1PreferenceOptimizationHyperParameters: Hashable, Sendable, JSON.Coded {
        @Named("adapterSize")
        public var adapterSize: Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationHyperParameters.AdapterSize?
        public var beta: Double?
        @Named("epochCount")
        public var epochCount: Coder::Coder.Text<Int64>?
        @Named("learningRateMultiplier")
        public var learningRateMultiplier: Double?

        public init(
            adapterSize: Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationHyperParameters.AdapterSize? = nil,
            beta: Double? = nil,
            epochCount: Coder::Coder.Text<Int64>? = nil,
            learningRateMultiplier: Double? = nil
        ) {
            self.adapterSize = adapterSize
            self.beta = beta
            self.epochCount = epochCount
            self.learningRateMultiplier = learningRateMultiplier
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationHyperParameters.AdapterSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ADAPTER_SIZE_UNSPECIFIED": .adapterSizeUnspecified
            case "ADAPTER_SIZE_ONE": .adapterSizeOne
            case "ADAPTER_SIZE_TWO": .adapterSizeTwo
            case "ADAPTER_SIZE_FOUR": .adapterSizeFour
            case "ADAPTER_SIZE_EIGHT": .adapterSizeEight
            case "ADAPTER_SIZE_SIXTEEN": .adapterSizeSixteen
            case "ADAPTER_SIZE_THIRTY_TWO": .adapterSizeThirtyTwo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adapterSizeUnspecified: "ADAPTER_SIZE_UNSPECIFIED"
        case .adapterSizeOne: "ADAPTER_SIZE_ONE"
        case .adapterSizeTwo: "ADAPTER_SIZE_TWO"
        case .adapterSizeFour: "ADAPTER_SIZE_FOUR"
        case .adapterSizeEight: "ADAPTER_SIZE_EIGHT"
        case .adapterSizeSixteen: "ADAPTER_SIZE_SIXTEEN"
        case .adapterSizeThirtyTwo: "ADAPTER_SIZE_THIRTY_TWO"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1PreferenceOptimizationHyperParameters {
    public enum AdapterSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adapterSizeUnspecified
        case adapterSizeOne
        case adapterSizeTwo
        case adapterSizeFour
        case adapterSizeEight
        case adapterSizeSixteen
        case adapterSizeThirtyTwo
        case other(String)
    }
}
