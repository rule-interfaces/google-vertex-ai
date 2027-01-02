import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization: Hashable, Sendable, JSON.Coded {
        @Named("clipPercentLowerbound")
        public var clipPercentLowerbound: Google.ProtocolBuffers.Floating?
        @Named("clipPercentUpperbound")
        public var clipPercentUpperbound: Google.ProtocolBuffers.Floating?
        @Named("colorMap")
        public var colorMap: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.ColorMap?
        @Named("overlayType")
        public var overlayType: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.OverlayType?
        public var polarity: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.Polarity?
        public var type: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.TypeValue?

        public init(
            clipPercentLowerbound: Google.ProtocolBuffers.Floating? = nil,
            clipPercentUpperbound: Google.ProtocolBuffers.Floating? = nil,
            colorMap: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.ColorMap? = nil,
            overlayType: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.OverlayType? = nil,
            polarity: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.Polarity? = nil,
            type: Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.TypeValue? = nil
        ) {
            self.clipPercentLowerbound = clipPercentLowerbound
            self.clipPercentUpperbound = clipPercentUpperbound
            self.colorMap = colorMap
            self.overlayType = overlayType
            self.polarity = polarity
            self.type = type
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.ColorMap {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COLOR_MAP_UNSPECIFIED": .colorMapUnspecified
            case "PINK_GREEN": .pinkGreen
            case "VIRIDIS": .viridis
            case "RED": .red
            case "GREEN": .green
            case "RED_GREEN": .redGreen
            case "PINK_WHITE_GREEN": .pinkWhiteGreen
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .colorMapUnspecified: "COLOR_MAP_UNSPECIFIED"
        case .pinkGreen: "PINK_GREEN"
        case .viridis: "VIRIDIS"
        case .red: "RED"
        case .green: "GREEN"
        case .redGreen: "RED_GREEN"
        case .pinkWhiteGreen: "PINK_WHITE_GREEN"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.OverlayType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OVERLAY_TYPE_UNSPECIFIED": .overlayTypeUnspecified
            case "NONE": .none
            case "ORIGINAL": .original
            case "GRAYSCALE": .grayscale
            case "MASK_BLACK": .maskBlack
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .overlayTypeUnspecified: "OVERLAY_TYPE_UNSPECIFIED"
        case .none: "NONE"
        case .original: "ORIGINAL"
        case .grayscale: "GRAYSCALE"
        case .maskBlack: "MASK_BLACK"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.Polarity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POLARITY_UNSPECIFIED": .polarityUnspecified
            case "POSITIVE": .positive
            case "NEGATIVE": .negative
            case "BOTH": .both
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .polarityUnspecified: "POLARITY_UNSPECIFIED"
        case .positive: "POSITIVE"
        case .negative: "NEGATIVE"
        case .both: "BOTH"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "PIXELS": .pixels
            case "OUTLINES": .outlines
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .pixels: "PIXELS"
        case .outlines: "OUTLINES"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization {
    public enum ColorMap: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case colorMapUnspecified
        case pinkGreen
        case viridis
        case red
        case green
        case redGreen
        case pinkWhiteGreen
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization {
    public enum OverlayType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case overlayTypeUnspecified
        case none
        case original
        case grayscale
        case maskBlack
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization {
    public enum Polarity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case polarityUnspecified
        case positive
        case negative
        case both
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ExplanationMetadataInputMetadataVisualization {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case pixels
        case outlines
        case other(String)
    }
}
