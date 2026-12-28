import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaseline: Hashable, Sendable, JSON.Coded {
        public var bigquery: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination?
        public var gcs: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination?
        @Named("predictionFormat")
        public var predictionFormat: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaseline.PredictionFormat?

        public init(
            bigquery: Google.VertexAI.GoogleCloudAiplatformV1BigQueryDestination? = nil,
            gcs: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
            predictionFormat: Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaseline.PredictionFormat? = nil
        ) {
            self.bigquery = bigquery
            self.gcs = gcs
            self.predictionFormat = predictionFormat
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaseline.PredictionFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PREDICTION_FORMAT_UNSPECIFIED": .predictionFormatUnspecified
            case "JSONL": .jsonl
            case "BIGQUERY": .bigquery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .predictionFormatUnspecified: "PREDICTION_FORMAT_UNSPECIFIED"
        case .jsonl: "JSONL"
        case .bigquery: "BIGQUERY"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaseline {
    public enum PredictionFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case predictionFormatUnspecified
        case jsonl
        case bigquery
        case other(String)
    }
}
