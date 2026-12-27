public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1SafetySetting: Hashable, Sendable, JSON.Coded {
        public var category: Google.VertexAI.GoogleCloudAiplatformV1SafetySetting.Category?
        public var method: Google.VertexAI.GoogleCloudAiplatformV1SafetySetting.Method?
        public var threshold: Google.VertexAI.GoogleCloudAiplatformV1SafetySetting.Threshold?

        public init(
            category: Google.VertexAI.GoogleCloudAiplatformV1SafetySetting.Category? = nil,
            method: Google.VertexAI.GoogleCloudAiplatformV1SafetySetting.Method? = nil,
            threshold: Google.VertexAI.GoogleCloudAiplatformV1SafetySetting.Threshold? = nil
        ) {
            self.category = category
            self.method = method
            self.threshold = threshold
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetySetting.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HARM_CATEGORY_UNSPECIFIED": .harmCategoryUnspecified
            case "HARM_CATEGORY_HATE_SPEECH": .harmCategoryHateSpeech
            case "HARM_CATEGORY_DANGEROUS_CONTENT": .harmCategoryDangerousContent
            case "HARM_CATEGORY_HARASSMENT": .harmCategoryHarassment
            case "HARM_CATEGORY_SEXUALLY_EXPLICIT": .harmCategorySexuallyExplicit
            case "HARM_CATEGORY_CIVIC_INTEGRITY": .harmCategoryCivicIntegrity
            case "HARM_CATEGORY_IMAGE_HATE": .harmCategoryImageHate
            case "HARM_CATEGORY_IMAGE_DANGEROUS_CONTENT": .harmCategoryImageDangerousContent
            case "HARM_CATEGORY_IMAGE_HARASSMENT": .harmCategoryImageHarassment
            case "HARM_CATEGORY_IMAGE_SEXUALLY_EXPLICIT": .harmCategoryImageSexuallyExplicit
            case "HARM_CATEGORY_JAILBREAK": .harmCategoryJailbreak
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .harmCategoryUnspecified: "HARM_CATEGORY_UNSPECIFIED"
        case .harmCategoryHateSpeech: "HARM_CATEGORY_HATE_SPEECH"
        case .harmCategoryDangerousContent: "HARM_CATEGORY_DANGEROUS_CONTENT"
        case .harmCategoryHarassment: "HARM_CATEGORY_HARASSMENT"
        case .harmCategorySexuallyExplicit: "HARM_CATEGORY_SEXUALLY_EXPLICIT"
        case .harmCategoryCivicIntegrity: "HARM_CATEGORY_CIVIC_INTEGRITY"
        case .harmCategoryImageHate: "HARM_CATEGORY_IMAGE_HATE"
        case .harmCategoryImageDangerousContent: "HARM_CATEGORY_IMAGE_DANGEROUS_CONTENT"
        case .harmCategoryImageHarassment: "HARM_CATEGORY_IMAGE_HARASSMENT"
        case .harmCategoryImageSexuallyExplicit: "HARM_CATEGORY_IMAGE_SEXUALLY_EXPLICIT"
        case .harmCategoryJailbreak: "HARM_CATEGORY_JAILBREAK"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetySetting.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HARM_BLOCK_METHOD_UNSPECIFIED": .harmBlockMethodUnspecified
            case "SEVERITY": .severity
            case "PROBABILITY": .probability
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .harmBlockMethodUnspecified: "HARM_BLOCK_METHOD_UNSPECIFIED"
        case .severity: "SEVERITY"
        case .probability: "PROBABILITY"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetySetting.Threshold {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HARM_BLOCK_THRESHOLD_UNSPECIFIED": .harmBlockThresholdUnspecified
            case "BLOCK_LOW_AND_ABOVE": .blockLowAndAbove
            case "BLOCK_MEDIUM_AND_ABOVE": .blockMediumAndAbove
            case "BLOCK_ONLY_HIGH": .blockOnlyHigh
            case "BLOCK_NONE": .blockNone
            case "OFF": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .harmBlockThresholdUnspecified: "HARM_BLOCK_THRESHOLD_UNSPECIFIED"
        case .blockLowAndAbove: "BLOCK_LOW_AND_ABOVE"
        case .blockMediumAndAbove: "BLOCK_MEDIUM_AND_ABOVE"
        case .blockOnlyHigh: "BLOCK_ONLY_HIGH"
        case .blockNone: "BLOCK_NONE"
        case .off: "OFF"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetySetting {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case harmCategoryUnspecified
        case harmCategoryHateSpeech
        case harmCategoryDangerousContent
        case harmCategoryHarassment
        case harmCategorySexuallyExplicit
        case harmCategoryCivicIntegrity
        case harmCategoryImageHate
        case harmCategoryImageDangerousContent
        case harmCategoryImageHarassment
        case harmCategoryImageSexuallyExplicit
        case harmCategoryJailbreak
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetySetting {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case harmBlockMethodUnspecified
        case severity
        case probability
        case other(String)
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1SafetySetting {
    public enum Threshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case harmBlockThresholdUnspecified
        case blockLowAndAbove
        case blockMediumAndAbove
        case blockOnlyHigh
        case blockNone
        case off
        case other(String)
    }
}
