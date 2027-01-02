import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ImportEvaluationSetRequestImportSchemaConfig: Hashable, Sendable, JSON.Coded {
        @Named("dataFormat")
        public var dataFormat: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestImportSchemaConfig.DataFormat?
        @Named("dataFormatVersion")
        public var dataFormatVersion: String?

        public init(dataFormat: Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestImportSchemaConfig.DataFormat? = nil, dataFormatVersion: String? = nil) {
            self.dataFormat = dataFormat
            self.dataFormatVersion = dataFormatVersion
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestImportSchemaConfig.DataFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATA_FORMAT_UNSPECIFIED": .dataFormatUnspecified
            case "OTEL_PROTO": .otelProto
            case "OTEL_JSON": .otelJson
            case "JSONL": .jsonl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataFormatUnspecified: "DATA_FORMAT_UNSPECIFIED"
        case .otelProto: "OTEL_PROTO"
        case .otelJson: "OTEL_JSON"
        case .jsonl: "JSONL"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImportEvaluationSetRequestImportSchemaConfig {
    public enum DataFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataFormatUnspecified
        case otelProto
        case otelJson
        case jsonl
        case other(String)
    }
}
