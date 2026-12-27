public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path.Project.Location {
    public struct Skill: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let skillId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func skill(_ skillId: String) -> Google.VertexAI.Path.Project.Location.Skill { .init(contract: contract, projectId: projectId, locationId: locationId, skillId: skillId) }
}
