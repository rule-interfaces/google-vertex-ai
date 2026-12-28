import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1FunctionResponsePart: Hashable, Sendable, JSON.Coded {
        @Named("audioMetadata")
        public var audioMetadata: Google.VertexAI.GoogleCloudAiplatformV1AudioMetadata?
        @Named("documentMetadata")
        public var documentMetadata: Google.VertexAI.GoogleCloudAiplatformV1DocumentMediaMetadata?
        @Named("fileData")
        public var fileData: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseFileData?
        @Named("inlineData")
        public var inlineData: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseBlob?
        @Named("mediaProcessing")
        public var mediaProcessing: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponsePart.MediaProcessing?
        @Named("mediaResolution")
        public var mediaResolution: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseMediaResolution?
        @Named("spreadsheetMetadata")
        public var spreadsheetMetadata: Google.VertexAI.GoogleCloudAiplatformV1SpreadsheetMetadata?
        @Named("videoMetadata")
        public var videoMetadata: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseVideoMetadata?

        public init(
            audioMetadata: Google.VertexAI.GoogleCloudAiplatformV1AudioMetadata? = nil,
            documentMetadata: Google.VertexAI.GoogleCloudAiplatformV1DocumentMediaMetadata? = nil,
            fileData: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseFileData? = nil,
            inlineData: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseBlob? = nil,
            mediaProcessing: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponsePart.MediaProcessing? = nil,
            mediaResolution: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseMediaResolution? = nil,
            spreadsheetMetadata: Google.VertexAI.GoogleCloudAiplatformV1SpreadsheetMetadata? = nil,
            videoMetadata: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponseVideoMetadata? = nil
        ) {
            self.audioMetadata = audioMetadata
            self.documentMetadata = documentMetadata
            self.fileData = fileData
            self.inlineData = inlineData
            self.mediaProcessing = mediaProcessing
            self.mediaResolution = mediaResolution
            self.spreadsheetMetadata = spreadsheetMetadata
            self.videoMetadata = videoMetadata
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionResponsePart.MediaProcessing {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MEDIA_PROCESSING_UNSPECIFIED": .mediaProcessingUnspecified
            case "STATIC": .`static`
            case "AGENTIC": .agentic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mediaProcessingUnspecified: "MEDIA_PROCESSING_UNSPECIFIED"
        case .`static`: "STATIC"
        case .agentic: "AGENTIC"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1FunctionResponsePart {
    public enum MediaProcessing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mediaProcessingUnspecified
        case `static`
        case agentic
        case other(String)
    }
}
