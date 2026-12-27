import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExamplesOverride: Hashable, Sendable, JSON.Coded {
        @Named("crowdingCount")
        public var crowdingCount: Int32?
        @Named("dataFormat")
        public var dataFormat: Google.VertexAI.GoogleCloudAiplatformV1ExamplesOverride.DataFormat?
        @Named("neighborCount")
        public var neighborCount: Int32?
        public var restrictions: [Google.VertexAI.GoogleCloudAiplatformV1ExamplesRestrictionsNamespace]?
        @Named("returnEmbeddings")
        public var returnEmbeddings: Bool?

        public init(
            crowdingCount: Int32? = nil,
            dataFormat: Google.VertexAI.GoogleCloudAiplatformV1ExamplesOverride.DataFormat? = nil,
            neighborCount: Int32? = nil,
            restrictions: [Google.VertexAI.GoogleCloudAiplatformV1ExamplesRestrictionsNamespace]? = nil,
            returnEmbeddings: Bool? = nil
        ) {
            self.crowdingCount = crowdingCount
            self.dataFormat = dataFormat
            self.neighborCount = neighborCount
            self.restrictions = restrictions
            self.returnEmbeddings = returnEmbeddings
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExamplesOverride.DataFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_FORMAT_UNSPECIFIED": .dataFormatUnspecified
            case "INSTANCES": .instances
            case "EMBEDDINGS": .embeddings
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataFormatUnspecified: "DATA_FORMAT_UNSPECIFIED"
        case .instances: "INSTANCES"
        case .embeddings: "EMBEDDINGS"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExamplesOverride {
    public enum DataFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataFormatUnspecified
        case instances
        case embeddings
        case other(String)
    }
}
