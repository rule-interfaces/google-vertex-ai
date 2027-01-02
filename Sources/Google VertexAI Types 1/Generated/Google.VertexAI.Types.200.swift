import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MetricxSpec: Hashable, Sendable, JSON.Coded {
        @Named("sourceLanguage")
        public var sourceLanguage: String?
        @Named("targetLanguage")
        public var targetLanguage: String?
        public var version: Google.VertexAI.GoogleCloudAiplatformV1MetricxSpec.Version?

        public init(sourceLanguage: String? = nil, targetLanguage: String? = nil, version: Google.VertexAI.GoogleCloudAiplatformV1MetricxSpec.Version? = nil) {
            self.sourceLanguage = sourceLanguage
            self.targetLanguage = targetLanguage
            self.version = version
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1MetricxSpec.Version {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METRICX_VERSION_UNSPECIFIED": .metricxVersionUnspecified
            case "METRICX_24_REF": .metricx24Ref
            case "METRICX_24_SRC": .metricx24Src
            case "METRICX_24_SRC_REF": .metricx24SrcRef
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metricxVersionUnspecified: "METRICX_VERSION_UNSPECIFIED"
        case .metricx24Ref: "METRICX_24_REF"
        case .metricx24Src: "METRICX_24_SRC"
        case .metricx24SrcRef: "METRICX_24_SRC_REF"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1MetricxSpec {
    public enum Version: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricxVersionUnspecified
        case metricx24Ref
        case metricx24Src
        case metricx24SrcRef
        case other(String)
    }
}
