public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9

extension Google.VertexAI.Path.Project.Location.Skill {
    public struct Operations: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let skillId: String
    }
}

extension Google.VertexAI.Path.Project.Location.Skill {
    public var operations: Google.VertexAI.Path.Project.Location.Skill.Operations { .init(contract: contract, projectId: projectId, locationId: locationId, skillId: skillId) }
}

extension Google.VertexAI.Path.Project.Location.Skill.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningListOperationsResponse {
        try await self.contract.projects.locations.skills.operations.list(
            projectId: self.projectId,
            locationId: self.locationId,
            skillId: self.skillId,
            GoogleVertexAIContracts5.Projects.Locations.Skills.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
