import Coder_Macros
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleVertexAIContracts4.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MigratableResources: MigratableResources.Interface, Sendable {
        public protocol Interface {
            var operations: GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Operations { get }
            func batchMigrate(
                projectId: String,
                locationId: String,
                _ request: GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Request.BatchMigrate
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation
            func search(
                projectId: String,
                locationId: String,
                _ request: GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Request.Search
            ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchMigratableResourcesResponse
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MigratableResources: HTTP.Interface {}

extension GoogleVertexAIContracts4.Projects.Locations.MigratableResources.BatchMigrate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "migratableResources:batchMigrate"
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Request.BatchMigrate.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Search: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "locations"
        \.locationId
        "migratableResources:search"
        HTTP.Body.json(GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Request.Search.self)
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MigratableResources {
    public enum Request {}
}

extension GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchMigrate: Hashable, Sendable, JSON.Coded {
        @Named("migrateResourceRequests")
        public var migrateResourceRequests: [Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequest]

        public init(migrateResourceRequests: [Google.VertexAI.GoogleCloudAiplatformV1MigrateResourceRequest]) {
            self.migrateResourceRequests = migrateResourceRequests
        }
    }
}

extension GoogleVertexAIContracts4.Projects.Locations.MigratableResources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}
