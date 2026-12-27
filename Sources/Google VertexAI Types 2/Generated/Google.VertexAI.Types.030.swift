import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExportDataConfig: Hashable, Sendable, JSON.Coded {
        @Named("annotationSchemaUri")
        public var annotationSchemaUri: String?
        @Named("annotationsFilter")
        public var annotationsFilter: String?
        @Named("exportUse")
        public var exportUse: Google.VertexAI.GoogleCloudAiplatformV1ExportDataConfig.ExportUse?
        @Named("filterSplit")
        public var filterSplit: Google.VertexAI.GoogleCloudAiplatformV1ExportFilterSplit?
        @Named("fractionSplit")
        public var fractionSplit: Google.VertexAI.GoogleCloudAiplatformV1ExportFractionSplit?
        @Named("gcsDestination")
        public var gcsDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination?
        @Named("savedQueryId")
        public var savedQueryId: String?

        public init(
            annotationSchemaUri: String? = nil,
            annotationsFilter: String? = nil,
            exportUse: Google.VertexAI.GoogleCloudAiplatformV1ExportDataConfig.ExportUse? = nil,
            filterSplit: Google.VertexAI.GoogleCloudAiplatformV1ExportFilterSplit? = nil,
            fractionSplit: Google.VertexAI.GoogleCloudAiplatformV1ExportFractionSplit? = nil,
            gcsDestination: Google.VertexAI.GoogleCloudAiplatformV1GcsDestination? = nil,
            savedQueryId: String? = nil
        ) {
            self.annotationSchemaUri = annotationSchemaUri
            self.annotationsFilter = annotationsFilter
            self.exportUse = exportUse
            self.filterSplit = filterSplit
            self.fractionSplit = fractionSplit
            self.gcsDestination = gcsDestination
            self.savedQueryId = savedQueryId
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExportDataConfig.ExportUse {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXPORT_USE_UNSPECIFIED": .exportUseUnspecified
            case "CUSTOM_CODE_TRAINING": .customCodeTraining
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exportUseUnspecified: "EXPORT_USE_UNSPECIFIED"
        case .customCodeTraining: "CUSTOM_CODE_TRAINING"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExportDataConfig {
    public enum ExportUse: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exportUseUnspecified
        case customCodeTraining
        case other(String)
    }
}
