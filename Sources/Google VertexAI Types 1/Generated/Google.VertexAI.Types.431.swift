public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenaiVertexV1UrlContextResultStepUrlContextResultItem: Hashable, Sendable, JSON.Coded {
        public var status: Google.VertexAI.GenaiVertexV1UrlContextResultStepUrlContextResultItem.Status?
        public var url: String?

        public init(status: Google.VertexAI.GenaiVertexV1UrlContextResultStepUrlContextResultItem.Status? = nil, url: String? = nil) {
            self.status = status
            self.url = url
        }
    }
}

extension Google.VertexAI.GenaiVertexV1UrlContextResultStepUrlContextResultItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATUS_UNSPECIFIED": .statusUnspecified
            case "SUCCESS": .success
            case "ERROR": .error
            case "PAYWALL": .paywall
            case "UNSAFE": .unsafe
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .statusUnspecified: "STATUS_UNSPECIFIED"
        case .success: "SUCCESS"
        case .error: "ERROR"
        case .paywall: "PAYWALL"
        case .unsafe: "UNSAFE"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GenaiVertexV1UrlContextResultStepUrlContextResultItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case statusUnspecified
        case success
        case error
        case paywall
        case unsafe
        case other(String)
    }
}
