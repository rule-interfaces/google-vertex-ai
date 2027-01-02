import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluatedAnnotation: Hashable, Sendable, JSON.Coded {
        @Named("dataItemPayload")
        public var dataItemPayload: JSON?
        @Named("errorAnalysisAnnotations")
        public var errorAnalysisAnnotations: [Google.VertexAI.GoogleCloudAiplatformV1ErrorAnalysisAnnotation]?
        @Named("evaluatedDataItemViewId")
        public var evaluatedDataItemViewId: String?
        public var explanations: [Google.VertexAI.GoogleCloudAiplatformV1EvaluatedAnnotationExplanation]?
        @Named("groundTruths")
        public var groundTruths: [JSON]?
        public var predictions: [JSON]?
        public var type: Google.VertexAI.GoogleCloudAiplatformV1EvaluatedAnnotation.TypeValue?

        public init(
            dataItemPayload: JSON? = nil,
            errorAnalysisAnnotations: [Google.VertexAI.GoogleCloudAiplatformV1ErrorAnalysisAnnotation]? = nil,
            evaluatedDataItemViewId: String? = nil,
            explanations: [Google.VertexAI.GoogleCloudAiplatformV1EvaluatedAnnotationExplanation]? = nil,
            groundTruths: [JSON]? = nil,
            predictions: [JSON]? = nil,
            type: Google.VertexAI.GoogleCloudAiplatformV1EvaluatedAnnotation.TypeValue? = nil
        ) {
            self.dataItemPayload = dataItemPayload
            self.errorAnalysisAnnotations = errorAnalysisAnnotations
            self.evaluatedDataItemViewId = evaluatedDataItemViewId
            self.explanations = explanations
            self.groundTruths = groundTruths
            self.predictions = predictions
            self.type = type
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1EvaluatedAnnotation.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EVALUATED_ANNOTATION_TYPE_UNSPECIFIED": .evaluatedAnnotationTypeUnspecified
            case "TRUE_POSITIVE": .truePositive
            case "FALSE_POSITIVE": .falsePositive
            case "FALSE_NEGATIVE": .falseNegative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .evaluatedAnnotationTypeUnspecified: "EVALUATED_ANNOTATION_TYPE_UNSPECIFIED"
        case .truePositive: "TRUE_POSITIVE"
        case .falsePositive: "FALSE_POSITIVE"
        case .falseNegative: "FALSE_NEGATIVE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1EvaluatedAnnotation {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case evaluatedAnnotationTypeUnspecified
        case truePositive
        case falsePositive
        case falseNegative
        case other(String)
    }
}
