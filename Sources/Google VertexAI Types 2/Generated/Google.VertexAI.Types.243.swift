import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ErrorAnalysisAnnotation: Hashable, Sendable, JSON.Coded {
        @Named("attributedItems")
        public var attributedItems: [Google.VertexAI.GoogleCloudAiplatformV1ErrorAnalysisAnnotationAttributedItem]?
        @Named("outlierScore")
        public var outlierScore: Google.ProtocolBuffers.Floating?
        @Named("outlierThreshold")
        public var outlierThreshold: Google.ProtocolBuffers.Floating?
        @Named("queryType")
        public var queryType: Google.VertexAI.GoogleCloudAiplatformV1ErrorAnalysisAnnotation.QueryType?

        public init(
            attributedItems: [Google.VertexAI.GoogleCloudAiplatformV1ErrorAnalysisAnnotationAttributedItem]? = nil,
            outlierScore: Google.ProtocolBuffers.Floating? = nil,
            outlierThreshold: Google.ProtocolBuffers.Floating? = nil,
            queryType: Google.VertexAI.GoogleCloudAiplatformV1ErrorAnalysisAnnotation.QueryType? = nil
        ) {
            self.attributedItems = attributedItems
            self.outlierScore = outlierScore
            self.outlierThreshold = outlierThreshold
            self.queryType = queryType
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ErrorAnalysisAnnotation.QueryType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUERY_TYPE_UNSPECIFIED": .queryTypeUnspecified
            case "ALL_SIMILAR": .allSimilar
            case "SAME_CLASS_SIMILAR": .sameClassSimilar
            case "SAME_CLASS_DISSIMILAR": .sameClassDissimilar
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queryTypeUnspecified: "QUERY_TYPE_UNSPECIFIED"
        case .allSimilar: "ALL_SIMILAR"
        case .sameClassSimilar: "SAME_CLASS_SIMILAR"
        case .sameClassDissimilar: "SAME_CLASS_DISSIMILAR"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ErrorAnalysisAnnotation {
    public enum QueryType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queryTypeUnspecified
        case allSimilar
        case sameClassSimilar
        case sameClassDissimilar
        case other(String)
    }
}
