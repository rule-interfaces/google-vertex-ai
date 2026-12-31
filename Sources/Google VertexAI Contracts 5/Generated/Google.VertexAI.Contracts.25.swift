public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts5.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpecialistPools: SpecialistPools.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Operations { get }
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.ListQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListSpecialistPoolsResponse
            func create(
                projectId: String,
                locationId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.CreateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.Create
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func get(
                projectId: String,
                locationId: String,
                specialistPoolId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.GetQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SpecialistPool
            func update(
                projectId: String,
                locationId: String,
                specialistPoolId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.UpdateQuery,
                _ request: GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.Update
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func delete(
                projectId: String,
                locationId: String,
                specialistPoolId: String,
                _ query: GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.DeleteQuery
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools: HTTP.Interface {}

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "specialistPools"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.ListQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "specialistPools"
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.CreateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.Create.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "specialistPools"
        \.specialistPoolId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.GetQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "specialistPools"
        \.specialistPoolId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.Update.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "specialistPools"
        \.specialistPoolId
        HTTP.Query.form(GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request.DeleteQuery.self)
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools {
    public enum Request {}
}

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("readMask")
        public var readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.readMask = readMask
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var name: String?
        @Named("pendingDataLabelingJobs")
        public var pendingDataLabelingJobs: [String]?
        @Named("specialistManagerEmails")
        public var specialistManagerEmails: [String]?
        @Named("specialistManagersCount")
        public var specialistManagersCount: Int32?
        @Named("specialistWorkerEmails")
        public var specialistWorkerEmails: [String]?

        public init(
            displayName: String? = nil,
            name: String? = nil,
            pendingDataLabelingJobs: [String]? = nil,
            specialistManagerEmails: [String]? = nil,
            specialistManagersCount: Int32? = nil,
            specialistWorkerEmails: [String]? = nil
        ) {
            self.displayName = displayName
            self.name = name
            self.pendingDataLabelingJobs = pendingDataLabelingJobs
            self.specialistManagerEmails = specialistManagerEmails
            self.specialistManagersCount = specialistManagersCount
            self.specialistWorkerEmails = specialistWorkerEmails
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request {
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

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var name: String?
        @Named("pendingDataLabelingJobs")
        public var pendingDataLabelingJobs: [String]?
        @Named("specialistManagerEmails")
        public var specialistManagerEmails: [String]?
        @Named("specialistManagersCount")
        public var specialistManagersCount: Int32?
        @Named("specialistWorkerEmails")
        public var specialistWorkerEmails: [String]?

        public init(
            displayName: String? = nil,
            name: String? = nil,
            pendingDataLabelingJobs: [String]? = nil,
            specialistManagerEmails: [String]? = nil,
            specialistManagersCount: Int32? = nil,
            specialistWorkerEmails: [String]? = nil
        ) {
            self.displayName = displayName
            self.name = name
            self.pendingDataLabelingJobs = pendingDataLabelingJobs
            self.specialistManagerEmails = specialistManagerEmails
            self.specialistManagersCount = specialistManagersCount
            self.specialistWorkerEmails = specialistWorkerEmails
        }
    }
}

extension GoogleVertexAIContracts5.Projects.Locations.SpecialistPools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?
        public var fields: String?

        public init(force: Bool? = nil, fields: String? = nil) {
            self.force = force
            self.fields = fields
        }
    }
}
