public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1EvaluationItem: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: String?
        public var error: Google.VertexAI.GoogleRpcStatus?
        @Named("evaluationItemType")
        public var evaluationItemType: Google.VertexAI.GoogleCloudAiplatformV1EvaluationItem.EvaluationItemType?
        @Named("evaluationRequest")
        public var evaluationRequest: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRequest?
        @Named("evaluationResponse")
        public var evaluationResponse: Google.VertexAI.GoogleCloudAiplatformV1EvaluationResult?
        @Named("gcsUri")
        public var gcsUri: String?
        public var labels: [String: String]?
        public var metadata: JSON?
        public var name: String?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: String? = nil,
            error: Google.VertexAI.GoogleRpcStatus? = nil,
            evaluationItemType: Google.VertexAI.GoogleCloudAiplatformV1EvaluationItem.EvaluationItemType? = nil,
            evaluationRequest: Google.VertexAI.GoogleCloudAiplatformV1EvaluationRequest? = nil,
            evaluationResponse: Google.VertexAI.GoogleCloudAiplatformV1EvaluationResult? = nil,
            gcsUri: String? = nil,
            labels: [String: String]? = nil,
            metadata: JSON? = nil,
            name: String? = nil
        ) {
            self.createTime = createTime
            self.displayName = displayName
            self.error = error
            self.evaluationItemType = evaluationItemType
            self.evaluationRequest = evaluationRequest
            self.evaluationResponse = evaluationResponse
            self.gcsUri = gcsUri
            self.labels = labels
            self.metadata = metadata
            self.name = name
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1EvaluationItem.EvaluationItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EVALUATION_ITEM_TYPE_UNSPECIFIED": .evaluationItemTypeUnspecified
            case "REQUEST": .request
            case "RESULT": .result
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .evaluationItemTypeUnspecified: "EVALUATION_ITEM_TYPE_UNSPECIFIED"
        case .request: "REQUEST"
        case .result: "RESULT"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1EvaluationItem {
    public enum EvaluationItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case evaluationItemTypeUnspecified
        case request
        case result
        case other(String)
    }
}
