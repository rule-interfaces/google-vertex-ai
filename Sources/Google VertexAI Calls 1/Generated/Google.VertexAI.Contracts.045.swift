import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location {
    public struct Decisions: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var decisions: Google.VertexAI.Path.Project.Location.Decisions { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Decisions {
    public func create(
        input: [Google.VertexAI.GenaiVertexV1Content],
        model: String,
        questions: [String: Google.VertexAI.GenaiVertexV1CreateDecisionRequestQuestion],
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GenaiVertexV1CreateDecisionResponse {
        try await self.contract.projects.locations.decisions.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.Decisions.Request.CreateQuery(fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Decisions.Request.Create(input: input, model: model, questions: questions)
        )
    }
}
