import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FeatureViewIndexConfig: Hashable, Sendable, JSON.Coded {
        @Named("bruteForceConfig")
        public var bruteForceConfig: JSON?
        @Named("crowdingColumn")
        public var crowdingColumn: String?
        @Named("distanceMeasureType")
        public var distanceMeasureType: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfig.DistanceMeasureType?
        @Named("embeddingColumn")
        public var embeddingColumn: String?
        @Named("embeddingDimension")
        public var embeddingDimension: Int32?
        @Named("filterColumns")
        public var filterColumns: [String]?
        @Named("treeAhConfig")
        public var treeAhConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfigTreeAHConfig?

        public init(
            bruteForceConfig: JSON? = nil,
            crowdingColumn: String? = nil,
            distanceMeasureType: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfig.DistanceMeasureType? = nil,
            embeddingColumn: String? = nil,
            embeddingDimension: Int32? = nil,
            filterColumns: [String]? = nil,
            treeAhConfig: Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfigTreeAHConfig? = nil
        ) {
            self.bruteForceConfig = bruteForceConfig
            self.crowdingColumn = crowdingColumn
            self.distanceMeasureType = distanceMeasureType
            self.embeddingColumn = embeddingColumn
            self.embeddingDimension = embeddingDimension
            self.filterColumns = filterColumns
            self.treeAhConfig = treeAhConfig
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfig.DistanceMeasureType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISTANCE_MEASURE_TYPE_UNSPECIFIED": .distanceMeasureTypeUnspecified
            case "SQUARED_L2_DISTANCE": .squaredL2Distance
            case "COSINE_DISTANCE": .cosineDistance
            case "DOT_PRODUCT_DISTANCE": .dotProductDistance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .distanceMeasureTypeUnspecified: "DISTANCE_MEASURE_TYPE_UNSPECIFIED"
        case .squaredL2Distance: "SQUARED_L2_DISTANCE"
        case .cosineDistance: "COSINE_DISTANCE"
        case .dotProductDistance: "DOT_PRODUCT_DISTANCE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FeatureViewIndexConfig {
    public enum DistanceMeasureType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case distanceMeasureTypeUnspecified
        case squaredL2Distance
        case cosineDistance
        case dotProductDistance
        case other(String)
    }
}
