import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ModalityTokenCount: Hashable, Sendable, JSON.Coded {
        public var modality: Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount.Modality?
        @Named("tokenCount")
        public var tokenCount: Int32?

        public init(modality: Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount.Modality? = nil, tokenCount: Int32? = nil) {
            self.modality = modality
            self.tokenCount = tokenCount
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount.Modality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MODALITY_UNSPECIFIED": .modalityUnspecified
            case "TEXT": .text
            case "IMAGE": .image
            case "VIDEO": .video
            case "AUDIO": .audio
            case "DOCUMENT": .document
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .modalityUnspecified: "MODALITY_UNSPECIFIED"
        case .text: "TEXT"
        case .image: "IMAGE"
        case .video: "VIDEO"
        case .audio: "AUDIO"
        case .document: "DOCUMENT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount {
    public enum Modality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case modalityUnspecified
        case text
        case image
        case video
        case audio
        case document
        case other(String)
    }
}
