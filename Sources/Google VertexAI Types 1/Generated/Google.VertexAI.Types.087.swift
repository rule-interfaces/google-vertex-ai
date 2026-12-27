import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1CacheConfigRetentionConfig: Hashable, Sendable, JSON.Coded {
        @Named("retentionType")
        public var retentionType: Google.VertexAI.GoogleCloudAiplatformV1CacheConfigRetentionConfig.RetentionType?

        public init(retentionType: Google.VertexAI.GoogleCloudAiplatformV1CacheConfigRetentionConfig.RetentionType? = nil) {
            self.retentionType = retentionType
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CacheConfigRetentionConfig.RetentionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RETENTION_TYPE_UNSPECIFIED": .retentionTypeUnspecified
            case "EPHEMERAL": .ephemeral
            case "DURABLE": .durable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .retentionTypeUnspecified: "RETENTION_TYPE_UNSPECIFIED"
        case .ephemeral: "EPHEMERAL"
        case .durable: "DURABLE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1CacheConfigRetentionConfig {
    public enum RetentionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case retentionTypeUnspecified
        case ephemeral
        case durable
        case other(String)
    }
}
