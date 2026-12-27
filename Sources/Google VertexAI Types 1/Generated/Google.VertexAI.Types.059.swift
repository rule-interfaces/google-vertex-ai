import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModelExportFormat: Hashable, Sendable, JSON.Coded {
        @Named("exportableContents")
        public var exportableContents: [Google.VertexAI.GoogleCloudAiplatformV1ModelExportFormat.ExportableContents]?
        public var id: String?

        public init(exportableContents: [Google.VertexAI.GoogleCloudAiplatformV1ModelExportFormat.ExportableContents]? = nil, id: String? = nil) {
            self.exportableContents = exportableContents
            self.id = id
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModelExportFormat.ExportableContents {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXPORTABLE_CONTENT_UNSPECIFIED": .exportableContentUnspecified
            case "ARTIFACT": .artifact
            case "IMAGE": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exportableContentUnspecified: "EXPORTABLE_CONTENT_UNSPECIFIED"
        case .artifact: "ARTIFACT"
        case .image: "IMAGE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModelExportFormat {
    public enum ExportableContents: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exportableContentUnspecified
        case artifact
        case image
        case other(String)
    }
}
