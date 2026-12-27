public import Google_VertexAI_Types

extension Google.VertexAI.Path.Project.Location {
    public struct MemoryBanks: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var memoryBanks: Google.VertexAI.Path.Project.Location.MemoryBanks { .init(contract: contract, projectId: projectId, locationId: locationId) }
}
