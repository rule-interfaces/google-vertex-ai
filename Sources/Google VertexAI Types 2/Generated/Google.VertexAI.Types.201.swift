import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1GenerateContentResponseUsageMetadata: Hashable, Sendable, JSON.Coded {
        @Named("cacheTokensDetails")
        public var cacheTokensDetails: [Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount]?
        @Named("cachedContentTokenCount")
        public var cachedContentTokenCount: Int32?
        @Named("candidatesTokenCount")
        public var candidatesTokenCount: Int32?
        @Named("candidatesTokensDetails")
        public var candidatesTokensDetails: [Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount]?
        @Named("promptTokenCount")
        public var promptTokenCount: Int32?
        @Named("promptTokensDetails")
        public var promptTokensDetails: [Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount]?
        @Named("thoughtsTokenCount")
        public var thoughtsTokenCount: Int32?
        @Named("toolUsePromptTokenCount")
        public var toolUsePromptTokenCount: Int32?
        @Named("toolUsePromptTokensDetails")
        public var toolUsePromptTokensDetails: [Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount]?
        @Named("totalTokenCount")
        public var totalTokenCount: Int32?
        @Named("trafficType")
        public var trafficType: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponseUsageMetadata.TrafficType?

        public init(
            cacheTokensDetails: [Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount]? = nil,
            cachedContentTokenCount: Int32? = nil,
            candidatesTokenCount: Int32? = nil,
            candidatesTokensDetails: [Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount]? = nil,
            promptTokenCount: Int32? = nil,
            promptTokensDetails: [Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount]? = nil,
            thoughtsTokenCount: Int32? = nil,
            toolUsePromptTokenCount: Int32? = nil,
            toolUsePromptTokensDetails: [Google.VertexAI.GoogleCloudAiplatformV1ModalityTokenCount]? = nil,
            totalTokenCount: Int32? = nil,
            trafficType: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponseUsageMetadata.TrafficType? = nil
        ) {
            self.cacheTokensDetails = cacheTokensDetails
            self.cachedContentTokenCount = cachedContentTokenCount
            self.candidatesTokenCount = candidatesTokenCount
            self.candidatesTokensDetails = candidatesTokensDetails
            self.promptTokenCount = promptTokenCount
            self.promptTokensDetails = promptTokensDetails
            self.thoughtsTokenCount = thoughtsTokenCount
            self.toolUsePromptTokenCount = toolUsePromptTokenCount
            self.toolUsePromptTokensDetails = toolUsePromptTokensDetails
            self.totalTokenCount = totalTokenCount
            self.trafficType = trafficType
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponseUsageMetadata.TrafficType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRAFFIC_TYPE_UNSPECIFIED": .trafficTypeUnspecified
            case "ON_DEMAND": .onDemand
            case "ON_DEMAND_PRIORITY": .onDemandPriority
            case "ON_DEMAND_FLEX": .onDemandFlex
            case "ON_DEMAND_OFFPEAK": .onDemandOffpeak
            case "PROVISIONED_THROUGHPUT": .provisionedThroughput
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trafficTypeUnspecified: "TRAFFIC_TYPE_UNSPECIFIED"
        case .onDemand: "ON_DEMAND"
        case .onDemandPriority: "ON_DEMAND_PRIORITY"
        case .onDemandFlex: "ON_DEMAND_FLEX"
        case .onDemandOffpeak: "ON_DEMAND_OFFPEAK"
        case .provisionedThroughput: "PROVISIONED_THROUGHPUT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponseUsageMetadata {
    public enum TrafficType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trafficTypeUnspecified
        case onDemand
        case onDemandPriority
        case onDemandFlex
        case onDemandOffpeak
        case provisionedThroughput
        case other(String)
    }
}
