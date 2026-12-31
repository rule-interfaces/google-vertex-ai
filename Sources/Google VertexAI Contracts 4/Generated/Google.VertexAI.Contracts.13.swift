import Coder_Macros
public import Form
public import Form_Macros
public import Google_VertexAI_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleVertexAIContracts4.Projects.Locations.NasJobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NasTrialDetails: NasTrialDetails.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                locationId: String,
                nasJobId: String,
                nasTrialDetailId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1NasTrialDetail
            func list(
                projectId: String,
                locationId: String,
                nasJobId: String,
                _ query: GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListNasTrialDetailsResponse
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "nasJobs"
        \.nasJobId
        "nasTrialDetails"
        \.nasTrialDetailId
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "nasJobs"
        \.nasJobId
        "nasTrialDetails"
        HTTP.Query.form(GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.NasJobs.NasTrialDetails.Request {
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
