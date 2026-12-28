import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1InteractionStatusUpdate: Hashable, Sendable, JSON.Coded {
        @Named("continuationToken")
        public var continuationToken: IETF.RFC.`4648`.Base64.Bytes?
        @Named("interactionId")
        public var interactionId: String?
        public var status: Google.VertexAI.GenaiVertexV1InteractionStatusUpdate.Status?
        public var usage: Google.VertexAI.GenaiVertexV1InteractionUsage?

        public init(
            continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
            interactionId: String? = nil,
            status: Google.VertexAI.GenaiVertexV1InteractionStatusUpdate.Status? = nil,
            usage: Google.VertexAI.GenaiVertexV1InteractionUsage? = nil
        ) {
            self.continuationToken = continuationToken
            self.interactionId = interactionId
            self.status = status
            self.usage = usage
        }
    }
}

extension Google.VertexAI.GenaiVertexV1InteractionStatusUpdate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSPECIFIED": .unspecified
            case "IN_PROGRESS": .inProgress
            case "REQUIRES_ACTION": .requiresAction
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            case "INCOMPLETE": .incomplete
            case "QUEUED": .queued
            case "REQUIRES_CONTINUATION": .requiresContinuation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "UNSPECIFIED"
        case .inProgress: "IN_PROGRESS"
        case .requiresAction: "REQUIRES_ACTION"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .incomplete: "INCOMPLETE"
        case .queued: "QUEUED"
        case .requiresContinuation: "REQUIRES_CONTINUATION"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1InteractionStatusUpdate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case inProgress
        case requiresAction
        case completed
        case failed
        case cancelled
        case incomplete
        case queued
        case requiresContinuation
        case other(String)
    }
}
