import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Part: Hashable, Sendable, JSON.Coded {
        @Named("audioMetadata")
        public var audioMetadata: Google.VertexAI.GoogleCloudAiplatformV1AudioMetadata?
        @Named("audioTranscription")
        public var audioTranscription: Google.VertexAI.GoogleCloudAiplatformV1AudioTranscription?
        @Named("codeExecutionResult")
        public var codeExecutionResult: Google.VertexAI.GoogleCloudAiplatformV1CodeExecutionResult?
        @Named("documentMetadata")
        public var documentMetadata: Google.VertexAI.GoogleCloudAiplatformV1DocumentMediaMetadata?
        @Named("executableCode")
        public var executableCode: Google.VertexAI.GoogleCloudAiplatformV1ExecutableCode?
        @Named("fileData")
        public var fileData: Google.VertexAI.GoogleCloudAiplatformV1FileData?
        @Named("functionCall")
        public var functionCall: Google.VertexAI.GoogleCloudAiplatformV1FunctionCall?
        @Named("functionResponse")
        public var functionResponse: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponse?
        @Named("imageMetadata")
        public var imageMetadata: Google.VertexAI.GoogleCloudAiplatformV1ImageMetadata?
        @Named("inlineData")
        public var inlineData: Google.VertexAI.GoogleCloudAiplatformV1Blob?
        @Named("mediaProcessing")
        public var mediaProcessing: Google.VertexAI.GoogleCloudAiplatformV1Part.MediaProcessing?
        @Named("mediaResolution")
        public var mediaResolution: Google.VertexAI.GoogleCloudAiplatformV1PartMediaResolution?
        @Named("speechMetadata")
        public var speechMetadata: Google.VertexAI.GoogleCloudAiplatformV1SpeechMetadata?
        @Named("spreadsheetMetadata")
        public var spreadsheetMetadata: Google.VertexAI.GoogleCloudAiplatformV1SpreadsheetMetadata?
        public var text: String?
        public var thought: Bool?
        @Named("thoughtSignature")
        public var thoughtSignature: IETF.RFC.`4648`.Base64.Bytes?
        @Named("toolCall")
        public var toolCall: Google.VertexAI.GoogleCloudAiplatformV1PartToolCall?
        @Named("toolResponse")
        public var toolResponse: Google.VertexAI.GoogleCloudAiplatformV1PartToolResponse?
        @Named("videoMetadata")
        public var videoMetadata: Google.VertexAI.GoogleCloudAiplatformV1VideoMetadata?

        @inline(never)
        public init(
            audioMetadata: Google.VertexAI.GoogleCloudAiplatformV1AudioMetadata? = nil,
            audioTranscription: Google.VertexAI.GoogleCloudAiplatformV1AudioTranscription? = nil,
            codeExecutionResult: Google.VertexAI.GoogleCloudAiplatformV1CodeExecutionResult? = nil,
            documentMetadata: Google.VertexAI.GoogleCloudAiplatformV1DocumentMediaMetadata? = nil,
            executableCode: Google.VertexAI.GoogleCloudAiplatformV1ExecutableCode? = nil,
            fileData: Google.VertexAI.GoogleCloudAiplatformV1FileData? = nil,
            functionCall: Google.VertexAI.GoogleCloudAiplatformV1FunctionCall? = nil,
            functionResponse: Google.VertexAI.GoogleCloudAiplatformV1FunctionResponse? = nil,
            imageMetadata: Google.VertexAI.GoogleCloudAiplatformV1ImageMetadata? = nil,
            inlineData: Google.VertexAI.GoogleCloudAiplatformV1Blob? = nil,
            mediaProcessing: Google.VertexAI.GoogleCloudAiplatformV1Part.MediaProcessing? = nil,
            mediaResolution: Google.VertexAI.GoogleCloudAiplatformV1PartMediaResolution? = nil,
            speechMetadata: Google.VertexAI.GoogleCloudAiplatformV1SpeechMetadata? = nil,
            spreadsheetMetadata: Google.VertexAI.GoogleCloudAiplatformV1SpreadsheetMetadata? = nil,
            text: String? = nil,
            thought: Bool? = nil,
            thoughtSignature: IETF.RFC.`4648`.Base64.Bytes? = nil,
            toolCall: Google.VertexAI.GoogleCloudAiplatformV1PartToolCall? = nil,
            toolResponse: Google.VertexAI.GoogleCloudAiplatformV1PartToolResponse? = nil,
            videoMetadata: Google.VertexAI.GoogleCloudAiplatformV1VideoMetadata? = nil
        ) {
            self.audioMetadata = audioMetadata
            self.audioTranscription = audioTranscription
            self.codeExecutionResult = codeExecutionResult
            self.documentMetadata = documentMetadata
            self.executableCode = executableCode
            self.fileData = fileData
            self.functionCall = functionCall
            self.functionResponse = functionResponse
            self.imageMetadata = imageMetadata
            self.inlineData = inlineData
            self.mediaProcessing = mediaProcessing
            self.mediaResolution = mediaResolution
            self.speechMetadata = speechMetadata
            self.spreadsheetMetadata = spreadsheetMetadata
            self.text = text
            self.thought = thought
            self.thoughtSignature = thoughtSignature
            self.toolCall = toolCall
            self.toolResponse = toolResponse
            self.videoMetadata = videoMetadata
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Part.MediaProcessing {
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

extension Google.VertexAI.GoogleCloudAiplatformV1Part {
    public enum MediaProcessing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mediaProcessingUnspecified
        case `static`
        case agentic
        case other(String)
    }
}
