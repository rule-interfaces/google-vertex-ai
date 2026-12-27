import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExamplesExampleGcsSource: Hashable, Sendable, JSON.Coded {
        @Named("dataFormat")
        public var dataFormat: Google.VertexAI.GoogleCloudAiplatformV1ExamplesExampleGcsSource.DataFormat?
        @Named("gcsSource")
        public var gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource?

        public init(dataFormat: Google.VertexAI.GoogleCloudAiplatformV1ExamplesExampleGcsSource.DataFormat? = nil, gcsSource: Google.VertexAI.GoogleCloudAiplatformV1GcsSource? = nil) {
            self.dataFormat = dataFormat
            self.gcsSource = gcsSource
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExamplesExampleGcsSource.DataFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_FORMAT_UNSPECIFIED": .dataFormatUnspecified
            case "JSONL": .jsonl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataFormatUnspecified: "DATA_FORMAT_UNSPECIFIED"
        case .jsonl: "JSONL"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExamplesExampleGcsSource {
    public enum DataFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataFormatUnspecified
        case jsonl
        case other(String)
    }
}
