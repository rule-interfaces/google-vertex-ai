public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Project.Location {
    public struct MigratableResource: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let migratableResourceId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func migratableResource(_ migratableResourceId: String) -> Google.VertexAI.Path.Project.Location.MigratableResource {
        .init(contract: contract, projectId: projectId, locationId: locationId, migratableResourceId: migratableResourceId)
    }
}
