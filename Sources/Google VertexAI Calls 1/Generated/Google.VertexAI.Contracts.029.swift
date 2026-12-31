import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project {
    public struct Locations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
    }
}

extension Google.VertexAI.Path.Project {
    public var locations: Google.VertexAI.Path.Project.Locations { .init(contract: contract, projectId: projectId) }
}

extension Google.VertexAI.Path.Project.Locations {
    public func list(
        extraLocationTypes: [String]? = nil,
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudLocationListLocationsResponse {
        try await self.contract.projects.locations.list(
            projectId: self.projectId,
            GoogleVertexAIContracts9.Projects.Locations.Request.ListQuery(extraLocationTypes: extraLocationTypes, filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
