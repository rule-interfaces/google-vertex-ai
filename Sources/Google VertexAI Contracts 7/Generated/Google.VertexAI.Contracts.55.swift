public import Async_Sequence
import Coder_Macros
public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension GoogleVertexAIContracts7.Publishers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func computeTokens(
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts7.Publishers.Models.Request.ComputeTokensQuery,
                _ request: GoogleVertexAIContracts7.Publishers.Models.Request.ComputeTokens
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ComputeTokensResponse
            func countTokens(
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts7.Publishers.Models.Request.CountTokensQuery,
                _ request: GoogleVertexAIContracts7.Publishers.Models.Request.CountTokens
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CountTokensResponse
            func fetchPredictOperation(
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts7.Publishers.Models.Request.FetchPredictOperationQuery,
                _ request: GoogleVertexAIContracts7.Publishers.Models.Request.FetchPredictOperation
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func generateContent(
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts7.Publishers.Models.Request.GenerateContentQuery,
                _ request: GoogleVertexAIContracts7.Publishers.Models.Request.GenerateContent
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse
            func predict(
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts7.Publishers.Models.Request.PredictQuery,
                _ request: GoogleVertexAIContracts7.Publishers.Models.Request.Predict
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PredictResponse
            func predictLongRunning(
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts7.Publishers.Models.Request.PredictLongRunningQuery,
                _ request: GoogleVertexAIContracts7.Publishers.Models.Request.PredictLongRunning
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func streamGenerateContent(
                publisherId: String,
                modelId: String,
                _ request: GoogleVertexAIContracts7.Publishers.Models.Request.StreamGenerateContent
            ) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse, Google.VertexAI.Failure>
            func get(
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts7.Publishers.Models.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PublisherModel
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models: HTTP.Interface {}

extension GoogleVertexAIContracts7.Publishers.Models.ComputeTokens: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":computeTokens")
        HTTP.Query.form(GoogleVertexAIContracts7.Publishers.Models.Request.ComputeTokensQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts7.Publishers.Models.Request.ComputeTokens.self)
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.CountTokens: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":countTokens")
        HTTP.Query.form(GoogleVertexAIContracts7.Publishers.Models.Request.CountTokensQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts7.Publishers.Models.Request.CountTokens.self)
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.FetchPredictOperation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":fetchPredictOperation")
        HTTP.Query.form(GoogleVertexAIContracts7.Publishers.Models.Request.FetchPredictOperationQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts7.Publishers.Models.Request.FetchPredictOperation.self)
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.GenerateContent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":generateContent")
        HTTP.Query.form(GoogleVertexAIContracts7.Publishers.Models.Request.GenerateContentQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts7.Publishers.Models.Request.GenerateContent.self)
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/publishers"
        \.publisherId
        "models"
        \.modelId
        HTTP.Query.form(GoogleVertexAIContracts7.Publishers.Models.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Predict: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":predict")
        HTTP.Query.form(GoogleVertexAIContracts7.Publishers.Models.Request.PredictQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts7.Publishers.Models.Request.Predict.self)
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.PredictLongRunning: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":predictLongRunning")
        HTTP.Query.form(GoogleVertexAIContracts7.Publishers.Models.Request.PredictLongRunningQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts7.Publishers.Models.Request.PredictLongRunning.self)
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.StreamGenerateContent: HTTP.Streaming {
    public typealias Part = Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":streamGenerateContent")
        HTTP.Query.Pair("alt", "sse")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(GoogleVertexAIContracts7.Publishers.Models.Request.StreamGenerateContent.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}

extension GoogleVertexAIContracts7.Publishers.Models {
    public enum Request {}
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ComputeTokensQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputeTokens: Hashable, Sendable, JSON.Coded {
        public var contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]?
        public var instances: [JSON]?
        public var model: String?

        public init(contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil, instances: [JSON]? = nil, model: String? = nil) {
            self.contents = contents
            self.instances = instances
            self.model = model
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CountTokensQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CountTokens: Hashable, Sendable, JSON.Coded {
        public var contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]?
        @Named("generationConfig")
        public var generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig?
        public var instances: [JSON]?
        public var model: String?
        @Named("systemInstruction")
        public var systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content?
        public var tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]?

        @inline(never)
        public init(
            contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]? = nil,
            generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
            instances: [JSON]? = nil,
            model: String? = nil,
            systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
            tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
        ) {
            self.contents = contents
            self.generationConfig = generationConfig
            self.instances = instances
            self.model = model
            self.systemInstruction = systemInstruction
            self.tools = tools
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FetchPredictOperationQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FetchPredictOperation: Hashable, Sendable, JSON.Coded {
        @Named("operationName")
        public var operationName: String

        public init(operationName: String) {
            self.operationName = operationName
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GenerateContentQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateContent: Hashable, Sendable, JSON.Coded {
        public var contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]
        @Named("cachedContent")
        public var cachedContent: String?
        @Named("continuationToken")
        public var continuationToken: IETF.RFC.`4648`.Base64.Bytes?
        @Named("generationConfig")
        public var generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig?
        public var labels: [String: String]?
        @Named("modelArmorConfig")
        public var modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig?
        @Named("outputConfig")
        public var outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig?
        @Named("safetySettings")
        public var safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]?
        @Named("systemInstruction")
        public var systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content?
        @Named("toolConfig")
        public var toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig?
        public var tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]?

        @inline(never)
        public init(
            contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
            cachedContent: String? = nil,
            continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
            generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
            labels: [String: String]? = nil,
            modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig? = nil,
            outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig? = nil,
            safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]? = nil,
            systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
            toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
            tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
        ) {
            self.contents = contents
            self.cachedContent = cachedContent
            self.continuationToken = continuationToken
            self.generationConfig = generationConfig
            self.labels = labels
            self.modelArmorConfig = modelArmorConfig
            self.outputConfig = outputConfig
            self.safetySettings = safetySettings
            self.systemInstruction = systemInstruction
            self.toolConfig = toolConfig
            self.tools = tools
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("huggingFaceToken")
        public var huggingFaceToken: String?
        @Named("isHuggingFaceModel")
        public var isHuggingFaceModel: Bool?
        @Named("languageCode")
        public var languageCode: String?
        public var view: GoogleVertexAIContracts7.Publishers.Models.Request.GetQuery.View?
        public var fields: String?

        public init(
            huggingFaceToken: String? = nil,
            isHuggingFaceModel: Bool? = nil,
            languageCode: String? = nil,
            view: GoogleVertexAIContracts7.Publishers.Models.Request.GetQuery.View? = nil,
            fields: String? = nil
        ) {
            self.huggingFaceToken = huggingFaceToken
            self.isHuggingFaceModel = isHuggingFaceModel
            self.languageCode = languageCode
            self.view = view
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PredictQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Predict: Hashable, Sendable, JSON.Coded {
        public var instances: [JSON]
        public var labels: [String: String]?
        public var parameters: JSON?

        public init(instances: [JSON], labels: [String: String]? = nil, parameters: JSON? = nil) {
            self.instances = instances
            self.labels = labels
            self.parameters = parameters
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PredictLongRunningQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictLongRunning: Hashable, Sendable, JSON.Coded {
        public var instances: [JSON]
        public var labels: [String: String]?
        public var parameters: JSON?

        public init(instances: [JSON], labels: [String: String]? = nil, parameters: JSON? = nil) {
            self.instances = instances
            self.labels = labels
            self.parameters = parameters
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamGenerateContent: Hashable, Sendable, JSON.Coded {
        public var contents: [Google.VertexAI.GoogleCloudAiplatformV1Content]
        @Named("cachedContent")
        public var cachedContent: String?
        @Named("continuationToken")
        public var continuationToken: IETF.RFC.`4648`.Base64.Bytes?
        @Named("generationConfig")
        public var generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig?
        public var labels: [String: String]?
        @Named("modelArmorConfig")
        public var modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig?
        @Named("outputConfig")
        public var outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig?
        @Named("safetySettings")
        public var safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]?
        @Named("systemInstruction")
        public var systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content?
        @Named("toolConfig")
        public var toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig?
        public var tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]?

        @inline(never)
        public init(
            contents: [Google.VertexAI.GoogleCloudAiplatformV1Content],
            cachedContent: String? = nil,
            continuationToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
            generationConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerationConfig? = nil,
            labels: [String: String]? = nil,
            modelArmorConfig: Google.VertexAI.GoogleCloudAiplatformV1ModelArmorConfig? = nil,
            outputConfig: Google.VertexAI.GoogleCloudAiplatformV1GenerateContentRequestOutputConfig? = nil,
            safetySettings: [Google.VertexAI.GoogleCloudAiplatformV1SafetySetting]? = nil,
            systemInstruction: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
            toolConfig: Google.VertexAI.GoogleCloudAiplatformV1ToolConfig? = nil,
            tools: [Google.VertexAI.GoogleCloudAiplatformV1Tool]? = nil
        ) {
            self.contents = contents
            self.cachedContent = cachedContent
            self.continuationToken = continuationToken
            self.generationConfig = generationConfig
            self.labels = labels
            self.modelArmorConfig = modelArmorConfig
            self.outputConfig = outputConfig
            self.safetySettings = safetySettings
            self.systemInstruction = systemInstruction
            self.toolConfig = toolConfig
            self.tools = tools
        }
    }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request.GetQuery.View {
    public var description: String { rawValue }
}

extension GoogleVertexAIContracts7.Publishers.Models.Request.GetQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case publisherModelViewUnspecified = "PUBLISHER_MODEL_VIEW_UNSPECIFIED"
        case publisherModelViewBasic = "PUBLISHER_MODEL_VIEW_BASIC"
        case publisherModelViewFull = "PUBLISHER_MODEL_VIEW_FULL"
        case publisherModelVersionViewBasic = "PUBLISHER_MODEL_VERSION_VIEW_BASIC"
    }
}
