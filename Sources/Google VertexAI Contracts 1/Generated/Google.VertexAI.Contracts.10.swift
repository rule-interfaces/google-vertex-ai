public import Async_Sequence
public import Byte
import Coder_Macros
public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
public import HTTP_Router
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

extension GoogleVertexAIContracts1.Projects.Locations.Publishers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            var invoke: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Invoke { get }
            func batchEmbedContents(
                projectId: String,
                locationId: String,
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.BatchEmbedContentsQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.BatchEmbedContents
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1BatchEmbedContentsResponse
            func computeTokens(
                projectId: String,
                locationId: String,
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.ComputeTokensQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.ComputeTokens
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ComputeTokensResponse
            func countTokens(
                projectId: String,
                locationId: String,
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.CountTokensQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.CountTokens
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CountTokensResponse
            func detectContent(
                projectId: String,
                locationId: String,
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.DetectContentQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.DetectContent
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DetectContentResponse
            func embedContent(
                projectId: String,
                locationId: String,
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.EmbedContentQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.EmbedContent
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1EmbedContentResponse
            func fetchPredictOperation(
                projectId: String,
                locationId: String,
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.FetchPredictOperationQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.FetchPredictOperation
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func generateContent(
                projectId: String,
                locationId: String,
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.GenerateContentQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.GenerateContent
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse
            func predict(
                projectId: String,
                locationId: String,
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.PredictQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.Predict
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PredictResponse
            func predictLongRunning(
                projectId: String,
                locationId: String,
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.PredictLongRunningQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.PredictLongRunning
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func rawPredict(projectId: String, locationId: String, publisherId: String, modelId: String, _ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> [Byte]
            func serverStreamingPredict(
                projectId: String,
                locationId: String,
                publisherId: String,
                modelId: String,
                _ query: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.ServerStreamingPredictQuery,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.ServerStreamingPredict
            ) async throws(Google.VertexAI.Failure) -> [Google.VertexAI.GoogleCloudAiplatformV1StreamingPredictResponse]
            func streamGenerateContent(
                projectId: String,
                locationId: String,
                publisherId: String,
                modelId: String,
                _ request: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.StreamGenerateContent
            ) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse, Google.VertexAI.Failure>
            func streamRawPredict(
                projectId: String,
                locationId: String,
                publisherId: String,
                modelId: String,
                _ request: HTTP.Body.Media
            ) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<[Byte], Google.VertexAI.Failure>
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models: HTTP.Interface {}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.BatchEmbedContents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":batchEmbedContents")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.BatchEmbedContentsQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.BatchEmbedContents.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.ComputeTokens: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":computeTokens")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.ComputeTokensQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.ComputeTokens.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.CountTokens: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":countTokens")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.CountTokensQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.CountTokens.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.DetectContent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":detectContent")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.DetectContentQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.DetectContent.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.EmbedContent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":embedContent")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.EmbedContentQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.EmbedContent.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.FetchPredictOperation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":fetchPredictOperation")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.FetchPredictOperationQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.FetchPredictOperation.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.GenerateContent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":generateContent")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.GenerateContentQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.GenerateContent.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Predict: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":predict")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.PredictQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.Predict.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.PredictLongRunning: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":predictLongRunning")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.PredictLongRunningQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.PredictLongRunning.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.RawPredict: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":rawPredict")
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.VertexAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.VertexAI.Failure.refusal)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.ServerStreamingPredict: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":serverStreamingPredict")
        HTTP.Query.form(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.ServerStreamingPredictQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.ServerStreamingPredict.self)
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.StreamGenerateContent: HTTP.Streaming {
    public typealias Part = Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":streamGenerateContent")
        HTTP.Query.Pair("alt", "sse")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.StreamGenerateContent.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.StreamRawPredict: HTTP.Streaming {
    public typealias Part = [Byte]

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "publishers"
        \.publisherId
        "models"
        HTTP.Segment.Value<String>(ending: ":streamRawPredict")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/octet-stream"))
        HTTP.Body.Media.Coder()
    }

    public static var stream: HTTP.Reply.Stream { .init(.bytes(type: "application", subtype: "octet-stream")) }

    public static var parts: HTTP.Reply.Stream.Parts<Part> { .bytes }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models {
    public enum Request {}
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct BatchEmbedContentsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchEmbedContents: Hashable, Sendable, JSON.Coded {
        public var requests: [Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequest]

        public init(requests: [Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequest]) {
            self.requests = requests
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ComputeTokensQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CountTokensQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DetectContentQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DetectContent: Hashable, Sendable, JSON.Coded {
        public var content: Google.VertexAI.GoogleCloudAiplatformV1Content

        public init(content: Google.VertexAI.GoogleCloudAiplatformV1Content) {
            self.content = content
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct EmbedContentQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbedContent: Hashable, Sendable, JSON.Coded {
        @Named("autoTruncate")
        public var autoTruncate: Bool?
        public var content: Google.VertexAI.GoogleCloudAiplatformV1Content?
        @Named("embedContentConfig")
        public var embedContentConfig: Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequestEmbedContentConfig?
        public var labels: [String: String]?
        public var model: String?
        @Named("outputDimensionality")
        public var outputDimensionality: Int32?
        @Named("taskType")
        public var taskType: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.EmbedContent.TaskType?
        public var title: String?

        public init(
            autoTruncate: Bool? = nil,
            content: Google.VertexAI.GoogleCloudAiplatformV1Content? = nil,
            embedContentConfig: Google.VertexAI.GoogleCloudAiplatformV1EmbedContentRequestEmbedContentConfig? = nil,
            labels: [String: String]? = nil,
            model: String? = nil,
            outputDimensionality: Int32? = nil,
            taskType: GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.EmbedContent.TaskType? = nil,
            title: String? = nil
        ) {
            self.autoTruncate = autoTruncate
            self.content = content
            self.embedContentConfig = embedContentConfig
            self.labels = labels
            self.model = model
            self.outputDimensionality = outputDimensionality
            self.taskType = taskType
            self.title = title
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FetchPredictOperationQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FetchPredictOperation: Hashable, Sendable, JSON.Coded {
        @Named("operationName")
        public var operationName: String

        public init(operationName: String) {
            self.operationName = operationName
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GenerateContentQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PredictQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PredictLongRunningQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ServerStreamingPredictQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerStreamingPredict: Hashable, Sendable, JSON.Coded {
        public var inputs: [Google.VertexAI.GoogleCloudAiplatformV1Tensor]?
        public var parameters: Google.VertexAI.GoogleCloudAiplatformV1Tensor?

        public init(inputs: [Google.VertexAI.GoogleCloudAiplatformV1Tensor]? = nil, parameters: Google.VertexAI.GoogleCloudAiplatformV1Tensor? = nil) {
            self.inputs = inputs
            self.parameters = parameters
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request {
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

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.EmbedContent.TaskType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNSPECIFIED": .unspecified
            case "RETRIEVAL_QUERY": .retrievalQuery
            case "RETRIEVAL_DOCUMENT": .retrievalDocument
            case "SEMANTIC_SIMILARITY": .semanticSimilarity
            case "CLASSIFICATION": .classification
            case "CLUSTERING": .clustering
            case "QUESTION_ANSWERING": .questionAnswering
            case "FACT_VERIFICATION": .factVerification
            case "CODE_RETRIEVAL_QUERY": .codeRetrievalQuery
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unspecified: "UNSPECIFIED"
        case .retrievalQuery: "RETRIEVAL_QUERY"
        case .retrievalDocument: "RETRIEVAL_DOCUMENT"
        case .semanticSimilarity: "SEMANTIC_SIMILARITY"
        case .classification: "CLASSIFICATION"
        case .clustering: "CLUSTERING"
        case .questionAnswering: "QUESTION_ANSWERING"
        case .factVerification: "FACT_VERIFICATION"
        case .codeRetrievalQuery: "CODE_RETRIEVAL_QUERY"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts1.Projects.Locations.Publishers.Models.Request.EmbedContent {
    public enum TaskType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unspecified
        case retrievalQuery
        case retrievalDocument
        case semanticSimilarity
        case classification
        case clustering
        case questionAnswering
        case factVerification
        case codeRetrievalQuery
        case other(String)
    }
}
