import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExplanationMetadataInputMetadata: Hashable, Sendable, JSON.Coded {
        @Named("denseShapeTensorName")
        public var denseShapeTensorName: String?
        @Named("encodedBaselines")
        public var encodedBaselines: [JSON]?
        @Named("encodedTensorName")
        public var encodedTensorName: String?
        public var encoding: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadata.Encoding?
        @Named("featureValueDomain")
        public var featureValueDomain: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataFeatureValueDomain?
        @Named("groupName")
        public var groupName: String?
        @Named("indexFeatureMapping")
        public var indexFeatureMapping: [String]?
        @Named("indicesTensorName")
        public var indicesTensorName: String?
        @Named("inputBaselines")
        public var inputBaselines: [JSON]?
        @Named("inputTensorName")
        public var inputTensorName: String?
        public var modality: String?
        public var visualization: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization?

        public init(
            denseShapeTensorName: String? = nil,
            encodedBaselines: [JSON]? = nil,
            encodedTensorName: String? = nil,
            encoding: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadata.Encoding? = nil,
            featureValueDomain: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataFeatureValueDomain? = nil,
            groupName: String? = nil,
            indexFeatureMapping: [String]? = nil,
            indicesTensorName: String? = nil,
            inputBaselines: [JSON]? = nil,
            inputTensorName: String? = nil,
            modality: String? = nil,
            visualization: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization? = nil
        ) {
            self.denseShapeTensorName = denseShapeTensorName
            self.encodedBaselines = encodedBaselines
            self.encodedTensorName = encodedTensorName
            self.encoding = encoding
            self.featureValueDomain = featureValueDomain
            self.groupName = groupName
            self.indexFeatureMapping = indexFeatureMapping
            self.indicesTensorName = indicesTensorName
            self.inputBaselines = inputBaselines
            self.inputTensorName = inputTensorName
            self.modality = modality
            self.visualization = visualization
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadata.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENCODING_UNSPECIFIED": .encodingUnspecified
            case "IDENTITY": .identity
            case "BAG_OF_FEATURES": .bagOfFeatures
            case "BAG_OF_FEATURES_SPARSE": .bagOfFeaturesSparse
            case "INDICATOR": .indicator
            case "COMBINED_EMBEDDING": .combinedEmbedding
            case "CONCAT_EMBEDDING": .concatEmbedding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encodingUnspecified: "ENCODING_UNSPECIFIED"
        case .identity: "IDENTITY"
        case .bagOfFeatures: "BAG_OF_FEATURES"
        case .bagOfFeaturesSparse: "BAG_OF_FEATURES_SPARSE"
        case .indicator: "INDICATOR"
        case .combinedEmbedding: "COMBINED_EMBEDDING"
        case .concatEmbedding: "CONCAT_EMBEDDING"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadata {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encodingUnspecified
        case identity
        case bagOfFeatures
        case bagOfFeaturesSparse
        case indicator
        case combinedEmbedding
        case concatEmbedding
        case other(String)
    }
}
