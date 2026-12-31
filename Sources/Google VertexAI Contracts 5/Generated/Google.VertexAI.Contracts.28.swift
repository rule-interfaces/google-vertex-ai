public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleVertexAIContracts5.Projects.Locations.Studies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trials: Trials.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Operations { get }
            func addTrialMeasurement(
                projectId: String,
                locationId: String,
                studyId: String,
                trialId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.AddTrialMeasurementQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.AddTrialMeasurement
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Trial
            func checkTrialEarlyStoppingState(
                projectId: String,
                locationId: String,
                studyId: String,
                trialId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.CheckTrialEarlyStoppingStateQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func complete(
                projectId: String,
                locationId: String,
                studyId: String,
                trialId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.CompleteQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Complete
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Trial
            func stop(
                projectId: String,
                locationId: String,
                studyId: String,
                trialId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.StopQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Trial
            func list(
                projectId: String,
                locationId: String,
                studyId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListTrialsResponse
            func create(
                projectId: String,
                locationId: String,
                studyId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.CreateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Trial
            func get(
                projectId: String,
                locationId: String,
                studyId: String,
                trialId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Trial
            func delete(projectId: String, locationId: String, studyId: String, trialId: String) async throws(Google.VertexAI.Failure)
            func listOptimalTrials(
                projectId: String,
                locationId: String,
                studyId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.ListOptimalTrialsQuery,
                _ request: JSON
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListOptimalTrialsResponse
            func suggest(
                projectId: String,
                locationId: String,
                studyId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.SuggestQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Suggest
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials: HTTP.Interface {}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.AddTrialMeasurement: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        \.studyId
        "trials"
        HTTP.Segment.Value<String>(ending: ":addTrialMeasurement")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.AddTrialMeasurementQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.AddTrialMeasurement.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.CheckTrialEarlyStoppingState: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        \.studyId
        "trials"
        HTTP.Segment.Value<String>(ending: ":checkTrialEarlyStoppingState")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.CheckTrialEarlyStoppingStateQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Complete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        \.studyId
        "trials"
        HTTP.Segment.Value<String>(ending: ":complete")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.CompleteQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Complete.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        \.studyId
        "trials"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        \.studyId
        "trials"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Create.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        \.studyId
        "trials"
        \.trialId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        \.studyId
        "trials"
        \.trialId
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.ListOptimalTrials: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        \.studyId
        "trials:listOptimalTrials"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.ListOptimalTrialsQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        \.studyId
        "trials"
        HTTP.Segment.Value<String>(ending: ":stop")
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.StopQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Suggest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "studies"
        \.studyId
        "trials:suggest"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.SuggestQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Suggest.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials {
    public enum Request {}
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddTrialMeasurementQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddTrialMeasurement: Hashable, Sendable, JSON.Coded {
        public var measurement: Google.VertexAI.GoogleCloudAiplatformV1Measurement

        public init(measurement: Google.VertexAI.GoogleCloudAiplatformV1Measurement) {
            self.measurement = measurement
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CheckTrialEarlyStoppingStateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CompleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Complete: Hashable, Sendable, JSON.Coded {
        @Named("finalMeasurement")
        public var finalMeasurement: Google.VertexAI.GoogleCloudAiplatformV1Measurement?
        @Named("infeasibleReason")
        public var infeasibleReason: String?
        @Named("trialInfeasible")
        public var trialInfeasible: Bool?

        public init(finalMeasurement: Google.VertexAI.GoogleCloudAiplatformV1Measurement? = nil, infeasibleReason: String? = nil, trialInfeasible: Bool? = nil) {
            self.finalMeasurement = finalMeasurement
            self.infeasibleReason = infeasibleReason
            self.trialInfeasible = trialInfeasible
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String?
        @Named("customJob")
        public var customJob: String?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("finalMeasurement")
        public var finalMeasurement: Google.VertexAI.GoogleCloudAiplatformV1Measurement?
        public var id: String?
        @Named("infeasibleReason")
        public var infeasibleReason: String?
        public var measurements: [Google.VertexAI.GoogleCloudAiplatformV1Measurement]?
        public var name: String?
        public var parameters: [Google.VertexAI.GoogleCloudAiplatformV1TrialParameter]?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Create.State?
        @Named("webAccessUris")
        public var webAccessUris: [String: String]?

        public init(
            clientId: String? = nil,
            customJob: String? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finalMeasurement: Google.VertexAI.GoogleCloudAiplatformV1Measurement? = nil,
            id: String? = nil,
            infeasibleReason: String? = nil,
            measurements: [Google.VertexAI.GoogleCloudAiplatformV1Measurement]? = nil,
            name: String? = nil,
            parameters: [Google.VertexAI.GoogleCloudAiplatformV1TrialParameter]? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Create.State? = nil,
            webAccessUris: [String: String]? = nil
        ) {
            self.clientId = clientId
            self.customJob = customJob
            self.endTime = endTime
            self.finalMeasurement = finalMeasurement
            self.id = id
            self.infeasibleReason = infeasibleReason
            self.measurements = measurements
            self.name = name
            self.parameters = parameters
            self.startTime = startTime
            self.state = state
            self.webAccessUris = webAccessUris
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOptimalTrialsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StopQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SuggestQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Suggest: Hashable, Sendable, JSON.Coded {
        @Named("clientId")
        public var clientId: String
        @Named("suggestionCount")
        public var suggestionCount: Int32
        public var contexts: [Google.VertexAI.GoogleCloudAiplatformV1TrialContext]?

        public init(clientId: String, suggestionCount: Int32, contexts: [Google.VertexAI.GoogleCloudAiplatformV1TrialContext]? = nil) {
            self.clientId = clientId
            self.suggestionCount = suggestionCount
            self.contexts = contexts
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "REQUESTED": .requested
            case "ACTIVE": .active
            case "STOPPING": .stopping
            case "SUCCEEDED": .succeeded
            case "INFEASIBLE": .infeasible
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .requested: "REQUESTED"
        case .active: "ACTIVE"
        case .stopping: "STOPPING"
        case .succeeded: "SUCCEEDED"
        case .infeasible: "INFEASIBLE"
        case .other(let value): value
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.Studies.Trials.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case requested
        case active
        case stopping
        case succeeded
        case infeasible
        case other(String)
    }
}
