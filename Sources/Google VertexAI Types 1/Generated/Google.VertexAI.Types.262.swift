import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ImageResponseFormat: Hashable, Sendable, JSON.Coded {
        @Named("aspectRatio")
        public var aspectRatio: Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.AspectRatio?
        public var delivery: Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.Delivery?
        @Named("imageSize")
        public var imageSize: Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.ImageSize?
        @Named("mimeType")
        public var mimeType: Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.MimeType?

        public init(
            aspectRatio: Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.AspectRatio? = nil,
            delivery: Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.Delivery? = nil,
            imageSize: Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.ImageSize? = nil,
            mimeType: Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.MimeType? = nil
        ) {
            self.aspectRatio = aspectRatio
            self.delivery = delivery
            self.imageSize = imageSize
            self.mimeType = mimeType
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.AspectRatio {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASPECT_RATIO_UNSPECIFIED": .aspectRatioUnspecified
            case "ASPECT_RATIO_ONE_BY_ONE": .aspectRatioOneByOne
            case "ASPECT_RATIO_TWO_BY_THREE": .aspectRatioTwoByThree
            case "ASPECT_RATIO_THREE_BY_TWO": .aspectRatioThreeByTwo
            case "ASPECT_RATIO_THREE_BY_FOUR": .aspectRatioThreeByFour
            case "ASPECT_RATIO_FOUR_BY_THREE": .aspectRatioFourByThree
            case "ASPECT_RATIO_FOUR_BY_FIVE": .aspectRatioFourByFive
            case "ASPECT_RATIO_FIVE_BY_FOUR": .aspectRatioFiveByFour
            case "ASPECT_RATIO_NINE_BY_SIXTEEN": .aspectRatioNineBySixteen
            case "ASPECT_RATIO_SIXTEEN_BY_NINE": .aspectRatioSixteenByNine
            case "ASPECT_RATIO_TWENTY_ONE_BY_NINE": .aspectRatioTwentyOneByNine
            case "ASPECT_RATIO_ONE_BY_EIGHT": .aspectRatioOneByEight
            case "ASPECT_RATIO_EIGHT_BY_ONE": .aspectRatioEightByOne
            case "ASPECT_RATIO_ONE_BY_FOUR": .aspectRatioOneByFour
            case "ASPECT_RATIO_FOUR_BY_ONE": .aspectRatioFourByOne
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aspectRatioUnspecified: "ASPECT_RATIO_UNSPECIFIED"
        case .aspectRatioOneByOne: "ASPECT_RATIO_ONE_BY_ONE"
        case .aspectRatioTwoByThree: "ASPECT_RATIO_TWO_BY_THREE"
        case .aspectRatioThreeByTwo: "ASPECT_RATIO_THREE_BY_TWO"
        case .aspectRatioThreeByFour: "ASPECT_RATIO_THREE_BY_FOUR"
        case .aspectRatioFourByThree: "ASPECT_RATIO_FOUR_BY_THREE"
        case .aspectRatioFourByFive: "ASPECT_RATIO_FOUR_BY_FIVE"
        case .aspectRatioFiveByFour: "ASPECT_RATIO_FIVE_BY_FOUR"
        case .aspectRatioNineBySixteen: "ASPECT_RATIO_NINE_BY_SIXTEEN"
        case .aspectRatioSixteenByNine: "ASPECT_RATIO_SIXTEEN_BY_NINE"
        case .aspectRatioTwentyOneByNine: "ASPECT_RATIO_TWENTY_ONE_BY_NINE"
        case .aspectRatioOneByEight: "ASPECT_RATIO_ONE_BY_EIGHT"
        case .aspectRatioEightByOne: "ASPECT_RATIO_EIGHT_BY_ONE"
        case .aspectRatioOneByFour: "ASPECT_RATIO_ONE_BY_FOUR"
        case .aspectRatioFourByOne: "ASPECT_RATIO_FOUR_BY_ONE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.Delivery {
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

extension Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.ImageSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IMAGE_SIZE_UNSPECIFIED": .imageSizeUnspecified
            case "IMAGE_SIZE_FIVE_TWELVE": .imageSizeFiveTwelve
            case "IMAGE_SIZE_ONE_K": .imageSizeOneK
            case "IMAGE_SIZE_TWO_K": .imageSizeTwoK
            case "IMAGE_SIZE_FOUR_K": .imageSizeFourK
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imageSizeUnspecified: "IMAGE_SIZE_UNSPECIFIED"
        case .imageSizeFiveTwelve: "IMAGE_SIZE_FIVE_TWELVE"
        case .imageSizeOneK: "IMAGE_SIZE_ONE_K"
        case .imageSizeTwoK: "IMAGE_SIZE_TWO_K"
        case .imageSizeFourK: "IMAGE_SIZE_FOUR_K"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MIME_TYPE_UNSPECIFIED": .mimeTypeUnspecified
            case "IMAGE_JPEG": .imageJpeg
            case "IMAGE_PNG": .imagePng
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mimeTypeUnspecified: "MIME_TYPE_UNSPECIFIED"
        case .imageJpeg: "IMAGE_JPEG"
        case .imagePng: "IMAGE_PNG"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat {
    public enum AspectRatio: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aspectRatioUnspecified
        case aspectRatioOneByOne
        case aspectRatioTwoByThree
        case aspectRatioThreeByTwo
        case aspectRatioThreeByFour
        case aspectRatioFourByThree
        case aspectRatioFourByFive
        case aspectRatioFiveByFour
        case aspectRatioNineBySixteen
        case aspectRatioSixteenByNine
        case aspectRatioTwentyOneByNine
        case aspectRatioOneByEight
        case aspectRatioEightByOne
        case aspectRatioOneByFour
        case aspectRatioFourByOne
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat {
    public enum Delivery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deliveryUnspecified
        case inline
        case uri
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat {
    public enum ImageSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imageSizeUnspecified
        case imageSizeFiveTwelve
        case imageSizeOneK
        case imageSizeTwoK
        case imageSizeFourK
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageResponseFormat {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mimeTypeUnspecified
        case imageJpeg
        case imagePng
        case other(String)
    }
}
