public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1Scheduling: Hashable, Sendable, JSON.Coded {
        @Named("disableRetries")
        public var disableRetries: Bool?
        @Named("maxWaitDuration")
        public var maxWaitDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("restartJobOnWorkerRestart")
        public var restartJobOnWorkerRestart: Bool?
        public var strategy: Google.VertexAI.GoogleCloudAiplatformV1Scheduling.Strategy?
        public var timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(
            disableRetries: Bool? = nil,
            maxWaitDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            restartJobOnWorkerRestart: Bool? = nil,
            strategy: Google.VertexAI.GoogleCloudAiplatformV1Scheduling.Strategy? = nil,
            timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
        ) {
            self.disableRetries = disableRetries
            self.maxWaitDuration = maxWaitDuration
            self.restartJobOnWorkerRestart = restartJobOnWorkerRestart
            self.strategy = strategy
            self.timeout = timeout
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Scheduling.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRATEGY_UNSPECIFIED": .strategyUnspecified
            case "ON_DEMAND": .onDemand
            case "LOW_COST": .lowCost
            case "STANDARD": .standard
            case "SPOT": .spot
            case "FLEX_START": .flexStart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strategyUnspecified: "STRATEGY_UNSPECIFIED"
        case .onDemand: "ON_DEMAND"
        case .lowCost: "LOW_COST"
        case .standard: "STANDARD"
        case .spot: "SPOT"
        case .flexStart: "FLEX_START"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1Scheduling {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strategyUnspecified
        case onDemand
        case lowCost
        case standard
        case spot
        case flexStart
        case other(String)
    }
}
