import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1ImageMetadata: Hashable, Sendable, JSON.Coded {
        @Named("referenceType")
        public var referenceType: Google.VertexAI.GoogleCloudAiplatformV1ImageMetadata.ReferenceType?

        public init(referenceType: Google.VertexAI.GoogleCloudAiplatformV1ImageMetadata.ReferenceType? = nil) {
            self.referenceType = referenceType
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageMetadata.ReferenceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REFERENCE_TYPE_UNSPECIFIED": .referenceTypeUnspecified
            case "BASE_IMAGE": .baseImage
            case "MASK": .mask
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .referenceTypeUnspecified: "REFERENCE_TYPE_UNSPECIFIED"
        case .baseImage: "BASE_IMAGE"
        case .mask: "MASK"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1ImageMetadata {
    public enum ReferenceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case referenceTypeUnspecified
        case baseImage
        case mask
        case other(String)
    }
}
