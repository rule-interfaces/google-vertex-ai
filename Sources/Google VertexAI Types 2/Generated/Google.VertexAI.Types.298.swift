public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1VideoResponseFormat: Hashable, Sendable, JSON.Coded {
        @Named("aspectRatio")
        public var aspectRatio: Google.VertexAI.GoogleCloudAiplatformV1VideoResponseFormat.AspectRatio?
        public var delivery: Google.VertexAI.GoogleCloudAiplatformV1VideoResponseFormat.Delivery?
        public var duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("gcsUri")
        public var gcsUri: String?
        public var resolution: String?

        public init(
            aspectRatio: Google.VertexAI.GoogleCloudAiplatformV1VideoResponseFormat.AspectRatio? = nil,
            delivery: Google.VertexAI.GoogleCloudAiplatformV1VideoResponseFormat.Delivery? = nil,
            duration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            gcsUri: String? = nil,
            resolution: String? = nil
        ) {
            self.aspectRatio = aspectRatio
            self.delivery = delivery
            self.duration = duration
            self.gcsUri = gcsUri
            self.resolution = resolution
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1VideoResponseFormat.AspectRatio {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASPECT_RATIO_UNSPECIFIED": .aspectRatioUnspecified
            case "ASPECT_RATIO_SIXTEEN_BY_NINE": .aspectRatioSixteenByNine
            case "ASPECT_RATIO_NINE_BY_SIXTEEN": .aspectRatioNineBySixteen
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aspectRatioUnspecified: "ASPECT_RATIO_UNSPECIFIED"
        case .aspectRatioSixteenByNine: "ASPECT_RATIO_SIXTEEN_BY_NINE"
        case .aspectRatioNineBySixteen: "ASPECT_RATIO_NINE_BY_SIXTEEN"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1VideoResponseFormat.Delivery {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELIVERY_UNSPECIFIED": .deliveryUnspecified
            case "INLINE": .inline
            case "URI": .uri
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deliveryUnspecified: "DELIVERY_UNSPECIFIED"
        case .inline: "INLINE"
        case .uri: "URI"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1VideoResponseFormat {
    public enum AspectRatio: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aspectRatioUnspecified
        case aspectRatioSixteenByNine
        case aspectRatioNineBySixteen
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1VideoResponseFormat {
    public enum Delivery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deliveryUnspecified
        case inline
        case uri
        case other(String)
    }
}
