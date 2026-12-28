import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1StudySpecParameterSpec: Hashable, Sendable, JSON.Coded {
        @Named("categoricalValueSpec")
        public var categoricalValueSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecCategoricalValueSpec?
        @Named("conditionalParameterSpecs")
        public var conditionalParameterSpecs: [Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpec]?
        @Named("discreteValueSpec")
        public var discreteValueSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecDiscreteValueSpec?
        @Named("doubleValueSpec")
        public var doubleValueSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecDoubleValueSpec?
        @Named("integerValueSpec")
        public var integerValueSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecIntegerValueSpec?
        @Named("parameterId")
        public var parameterId: String?
        @Named("scaleType")
        public var scaleType: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpec.ScaleType?

        public init(
            categoricalValueSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecCategoricalValueSpec? = nil,
            conditionalParameterSpecs: [Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecConditionalParameterSpec]? = nil,
            discreteValueSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecDiscreteValueSpec? = nil,
            doubleValueSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecDoubleValueSpec? = nil,
            integerValueSpec: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpecIntegerValueSpec? = nil,
            parameterId: String? = nil,
            scaleType: Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpec.ScaleType? = nil
        ) {
            self.categoricalValueSpec = categoricalValueSpec
            self.conditionalParameterSpecs = conditionalParameterSpecs
            self.discreteValueSpec = discreteValueSpec
            self.doubleValueSpec = doubleValueSpec
            self.integerValueSpec = integerValueSpec
            self.parameterId = parameterId
            self.scaleType = scaleType
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpec.ScaleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SCALE_TYPE_UNSPECIFIED": .scaleTypeUnspecified
            case "UNIT_LINEAR_SCALE": .unitLinearScale
            case "UNIT_LOG_SCALE": .unitLogScale
            case "UNIT_REVERSE_LOG_SCALE": .unitReverseLogScale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scaleTypeUnspecified: "SCALE_TYPE_UNSPECIFIED"
        case .unitLinearScale: "UNIT_LINEAR_SCALE"
        case .unitLogScale: "UNIT_LOG_SCALE"
        case .unitReverseLogScale: "UNIT_REVERSE_LOG_SCALE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1StudySpecParameterSpec {
    public enum ScaleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scaleTypeUnspecified
        case unitLinearScale
        case unitLogScale
        case unitReverseLogScale
        case other(String)
    }
}
