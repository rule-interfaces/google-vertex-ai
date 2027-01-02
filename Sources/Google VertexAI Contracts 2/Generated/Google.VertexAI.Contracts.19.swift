public import Async_Sequence
public import Byte
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4648
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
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
public import IETF_RFC_3339
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
public import JSON_Macros

extension GoogleVertexAIContracts2.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoints: Endpoints.Interface, Sendable {
        public protocol Interface {
            var chat: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Chat { get }
            var deployedModels: GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployedModels { get }
            var googleValue: GoogleVertexAIContracts2.Projects.Locations.Endpoints.GoogleValue { get }
            var invoke: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Invoke { get }
            var openapi: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Openapi { get }
            var operations: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Operations { get }
            var responses: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Responses { get }
            func computeTokens(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ComputeTokensQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ComputeTokens
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ComputeTokensResponse
            func countTokens(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.CountTokensQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.CountTokens
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1CountTokensResponse
            func deployModel(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DeployModelQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DeployModel
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func directPredict(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectPredictQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectPredict
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DirectPredictResponse
            func directRawPredict(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectRawPredictQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectRawPredict
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1DirectRawPredictResponse
            func explain(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ExplainQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Explain
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ExplainResponse
            func fetchPredictOperation(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.FetchPredictOperationQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.FetchPredictOperation
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func generateContent(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.GenerateContentQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.GenerateContent
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse
            func mutateDeployedModel(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.MutateDeployedModelQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.MutateDeployedModel
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func predict(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.PredictQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Predict
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1PredictResponse
            func predictLongRunning(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.PredictLongRunningQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.PredictLongRunning
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func rawPredict(projectId: String, locationId: String, endpointId: String, _ request: HTTP.Body.Media) async throws(Google.VertexAI.Failure) -> [Byte]
            func serverStreamingPredict(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ServerStreamingPredictQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ServerStreamingPredict
            ) async throws(Google.VertexAI.Failure) -> [Google.VertexAI.GoogleCloudAiplatformV1StreamingPredictResponse]
            func streamGenerateContent(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.StreamGenerateContent
            ) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse, Google.VertexAI.Failure>
            func streamRawPredict(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ request: HTTP.Body.Media
            ) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<[Byte], Google.VertexAI.Failure>
            func undeployModel(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UndeployModelQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UndeployModel
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func updateEndpointId(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UpdateEndpointIdQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UpdateEndpointId
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListEndpointsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.CreateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Endpoint
            func update(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Endpoint
            func delete(
                projectId: String,
                locationId: String,
                endpointId: String,
                _ query: GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints: HTTP.Interface {}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.ComputeTokens: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":computeTokens")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ComputeTokensQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ComputeTokens.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.CountTokens: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":countTokens")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.CountTokensQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.CountTokens.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Create.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        \.endpointId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        \.endpointId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Update.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        \.endpointId
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.DeployModel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":deployModel")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DeployModelQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DeployModel.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.DirectPredict: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":directPredict")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectPredictQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectPredict.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.DirectRawPredict: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":directRawPredict")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectRawPredictQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.DirectRawPredict.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Explain: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":explain")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ExplainQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Explain.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.FetchPredictOperation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":fetchPredictOperation")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.FetchPredictOperationQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.FetchPredictOperation.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.GenerateContent: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":generateContent")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.GenerateContentQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.GenerateContent.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.MutateDeployedModel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":mutateDeployedModel")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.MutateDeployedModelQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.MutateDeployedModel.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Predict: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":predict")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.PredictQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.Predict.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.PredictLongRunning: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":predictLongRunning")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.PredictLongRunningQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.PredictLongRunning.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.RawPredict: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":rawPredict")
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Google.VertexAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Google.VertexAI.Failure.refusal)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.ServerStreamingPredict: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":serverStreamingPredict")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ServerStreamingPredictQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.ServerStreamingPredict.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.StreamGenerateContent: HTTP.Streaming {
    public typealias Part = Google.VertexAI.GoogleCloudAiplatformV1GenerateContentResponse

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":streamGenerateContent")
        HTTP.Query.Pair("alt", "sse")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.StreamGenerateContent.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.StreamRawPredict: HTTP.Streaming {
    public typealias Part = [Byte]

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":streamRawPredict")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/octet-stream"))
        HTTP.Body.Media.Coder()
    }

    public static var stream: HTTP.Reply.Stream { .init(.bytes(type: "application", subtype: "octet-stream")) }

    public static var parts: HTTP.Reply.Stream.Parts<Part> { .bytes }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.UndeployModel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":undeployModel")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UndeployModelQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UndeployModel.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.UpdateEndpointId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "endpoints"
        HTTP.Segment.Value<String>(ending: ":update")
        HTTP.Query.form(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UpdateEndpointIdQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request.UpdateEndpointId.self)
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints {
    public enum Request {}
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ComputeTokensQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CountTokensQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("gdcZone")
        public var gdcZone: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(
            filter: String? = nil,
            gdcZone: String? = nil,
            orderBy: String? = nil,
            pageSize: Int32? = nil,
            pageToken: String? = nil,
            readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
            fields: String? = nil
        ) {
            self.filter = filter
            self.gdcZone = gdcZone
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("endpointId")
        public var endpointId: String?
        public var fields: String?

        public init(endpointId: String? = nil, fields: String? = nil) {
            self.endpointId = endpointId
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("clientConnectionConfig")
        public var clientConnectionConfig: Google.VertexAI.GoogleCloudAiplatformV1ClientConnectionConfig?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dedicatedEndpointDns")
        public var dedicatedEndpointDns: String?
        @Named("dedicatedEndpointEnabled")
        public var dedicatedEndpointEnabled: Bool?
        @Named("deployedModels")
        public var deployedModels: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModel]?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("enablePrivateServiceConnect")
        public var enablePrivateServiceConnect: Bool?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        @Named("gdcConfig")
        public var gdcConfig: Google.VertexAI.GoogleCloudAiplatformV1GdcConfig?
        @Named("genAiAdvancedFeaturesConfig")
        public var genAiAdvancedFeaturesConfig: Google.VertexAI.GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfig?
        public var labels: [String: String]?
        @Named("modelDeploymentMonitoringJob")
        public var modelDeploymentMonitoringJob: String?
        public var name: String?
        public var network: String?
        @Named("predictRequestResponseLoggingConfig")
        public var predictRequestResponseLoggingConfig: Google.VertexAI.GoogleCloudAiplatformV1PredictRequestResponseLoggingConfig?
        @Named("privateServiceConnectConfig")
        public var privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("trafficSplit")
        public var trafficSplit: [String: Int32]?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            clientConnectionConfig: Google.VertexAI.GoogleCloudAiplatformV1ClientConnectionConfig? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dedicatedEndpointDns: String? = nil,
            dedicatedEndpointEnabled: Bool? = nil,
            deployedModels: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModel]? = nil,
            description: String? = nil,
            displayName: String? = nil,
            enablePrivateServiceConnect: Bool? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            gdcConfig: Google.VertexAI.GoogleCloudAiplatformV1GdcConfig? = nil,
            genAiAdvancedFeaturesConfig: Google.VertexAI.GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfig? = nil,
            labels: [String: String]? = nil,
            modelDeploymentMonitoringJob: String? = nil,
            name: String? = nil,
            network: String? = nil,
            predictRequestResponseLoggingConfig: Google.VertexAI.GoogleCloudAiplatformV1PredictRequestResponseLoggingConfig? = nil,
            privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            trafficSplit: [String: Int32]? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.clientConnectionConfig = clientConnectionConfig
            self.createTime = createTime
            self.dedicatedEndpointDns = dedicatedEndpointDns
            self.dedicatedEndpointEnabled = dedicatedEndpointEnabled
            self.deployedModels = deployedModels
            self.description = description
            self.displayName = displayName
            self.enablePrivateServiceConnect = enablePrivateServiceConnect
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.gdcConfig = gdcConfig
            self.genAiAdvancedFeaturesConfig = genAiAdvancedFeaturesConfig
            self.labels = labels
            self.modelDeploymentMonitoringJob = modelDeploymentMonitoringJob
            self.name = name
            self.network = network
            self.predictRequestResponseLoggingConfig = predictRequestResponseLoggingConfig
            self.privateServiceConnectConfig = privateServiceConnectConfig
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.trafficSplit = trafficSplit
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("clientConnectionConfig")
        public var clientConnectionConfig: Google.VertexAI.GoogleCloudAiplatformV1ClientConnectionConfig?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dedicatedEndpointDns")
        public var dedicatedEndpointDns: String?
        @Named("dedicatedEndpointEnabled")
        public var dedicatedEndpointEnabled: Bool?
        @Named("deployedModels")
        public var deployedModels: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModel]?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("enablePrivateServiceConnect")
        public var enablePrivateServiceConnect: Bool?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        @Named("gdcConfig")
        public var gdcConfig: Google.VertexAI.GoogleCloudAiplatformV1GdcConfig?
        @Named("genAiAdvancedFeaturesConfig")
        public var genAiAdvancedFeaturesConfig: Google.VertexAI.GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfig?
        public var labels: [String: String]?
        @Named("modelDeploymentMonitoringJob")
        public var modelDeploymentMonitoringJob: String?
        public var name: String?
        public var network: String?
        @Named("predictRequestResponseLoggingConfig")
        public var predictRequestResponseLoggingConfig: Google.VertexAI.GoogleCloudAiplatformV1PredictRequestResponseLoggingConfig?
        @Named("privateServiceConnectConfig")
        public var privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig?
        @Named("satisfiesPzi")
        public var satisfiesPzi: Bool?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("trafficSplit")
        public var trafficSplit: [String: Int32]?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            clientConnectionConfig: Google.VertexAI.GoogleCloudAiplatformV1ClientConnectionConfig? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dedicatedEndpointDns: String? = nil,
            dedicatedEndpointEnabled: Bool? = nil,
            deployedModels: [Google.VertexAI.GoogleCloudAiplatformV1DeployedModel]? = nil,
            description: String? = nil,
            displayName: String? = nil,
            enablePrivateServiceConnect: Bool? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            gdcConfig: Google.VertexAI.GoogleCloudAiplatformV1GdcConfig? = nil,
            genAiAdvancedFeaturesConfig: Google.VertexAI.GoogleCloudAiplatformV1GenAiAdvancedFeaturesConfig? = nil,
            labels: [String: String]? = nil,
            modelDeploymentMonitoringJob: String? = nil,
            name: String? = nil,
            network: String? = nil,
            predictRequestResponseLoggingConfig: Google.VertexAI.GoogleCloudAiplatformV1PredictRequestResponseLoggingConfig? = nil,
            privateServiceConnectConfig: Google.VertexAI.GoogleCloudAiplatformV1PrivateServiceConnectConfig? = nil,
            satisfiesPzi: Bool? = nil,
            satisfiesPzs: Bool? = nil,
            trafficSplit: [String: Int32]? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.clientConnectionConfig = clientConnectionConfig
            self.createTime = createTime
            self.dedicatedEndpointDns = dedicatedEndpointDns
            self.dedicatedEndpointEnabled = dedicatedEndpointEnabled
            self.deployedModels = deployedModels
            self.description = description
            self.displayName = displayName
            self.enablePrivateServiceConnect = enablePrivateServiceConnect
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.gdcConfig = gdcConfig
            self.genAiAdvancedFeaturesConfig = genAiAdvancedFeaturesConfig
            self.labels = labels
            self.modelDeploymentMonitoringJob = modelDeploymentMonitoringJob
            self.name = name
            self.network = network
            self.predictRequestResponseLoggingConfig = predictRequestResponseLoggingConfig
            self.privateServiceConnectConfig = privateServiceConnectConfig
            self.satisfiesPzi = satisfiesPzi
            self.satisfiesPzs = satisfiesPzs
            self.trafficSplit = trafficSplit
            self.updateTime = updateTime
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeployModelQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployModel: Hashable, Sendable, JSON.Coded {
        @Named("deployedModel")
        public var deployedModel: Google.VertexAI.GoogleCloudAiplatformV1DeployedModel
        @Named("trafficSplit")
        public var trafficSplit: [String: Int32]?

        @inline(never)
        public init(deployedModel: Google.VertexAI.GoogleCloudAiplatformV1DeployedModel, trafficSplit: [String: Int32]? = nil) {
            self.deployedModel = deployedModel
            self.trafficSplit = trafficSplit
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DirectPredictQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectPredict: Hashable, Sendable, JSON.Coded {
        public var inputs: [Google.VertexAI.GoogleCloudAiplatformV1Tensor]?
        public var parameters: Google.VertexAI.GoogleCloudAiplatformV1Tensor?

        public init(inputs: [Google.VertexAI.GoogleCloudAiplatformV1Tensor]? = nil, parameters: Google.VertexAI.GoogleCloudAiplatformV1Tensor? = nil) {
            self.inputs = inputs
            self.parameters = parameters
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DirectRawPredictQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectRawPredict: Hashable, Sendable, JSON.Coded {
        public var input: IETF.RFC.`4648`.Base64.Bytes?
        @Named("methodName")
        public var methodName: String?

        public init(input: IETF.RFC.`4648`.Base64.Bytes? = nil, methodName: String? = nil) {
            self.input = input
            self.methodName = methodName
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ExplainQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Explain: Hashable, Sendable, JSON.Coded {
        public var instances: [JSON]
        @Named("deployedModelId")
        public var deployedModelId: String?
        @Named("explanationSpecOverride")
        public var explanationSpecOverride: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpecOverride?
        public var parameters: JSON?

        public init(instances: [JSON], deployedModelId: String? = nil, explanationSpecOverride: Google.VertexAI.GoogleCloudAiplatformV1ExplanationSpecOverride? = nil, parameters: JSON? = nil) {
            self.instances = instances
            self.deployedModelId = deployedModelId
            self.explanationSpecOverride = explanationSpecOverride
            self.parameters = parameters
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct FetchPredictOperationQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FetchPredictOperation: Hashable, Sendable, JSON.Coded {
        @Named("operationName")
        public var operationName: String

        public init(operationName: String) {
            self.operationName = operationName
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GenerateContentQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct MutateDeployedModelQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MutateDeployedModel: Hashable, Sendable, JSON.Coded {
        @Named("deployedModel")
        public var deployedModel: Google.VertexAI.GoogleCloudAiplatformV1DeployedModel
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>

        @inline(never)
        public init(deployedModel: Google.VertexAI.GoogleCloudAiplatformV1DeployedModel, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>) {
            self.deployedModel = deployedModel
            self.updateMask = updateMask
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PredictQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PredictLongRunningQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ServerStreamingPredictQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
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

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UndeployModelQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UndeployModel: Hashable, Sendable, JSON.Coded {
        @Named("deployedModelId")
        public var deployedModelId: String
        @Named("trafficSplit")
        public var trafficSplit: [String: Int32]?

        public init(deployedModelId: String, trafficSplit: [String: Int32]? = nil) {
            self.deployedModelId = deployedModelId
            self.trafficSplit = trafficSplit
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateEndpointIdQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts2.Projects.Locations.Endpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEndpointId: Hashable, Sendable, JSON.Coded {
        public var endpoint: Google.VertexAI.GoogleCloudAiplatformV1Endpoint

        public init(endpoint: Google.VertexAI.GoogleCloudAiplatformV1Endpoint) {
            self.endpoint = endpoint
        }
    }
}
