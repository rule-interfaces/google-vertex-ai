public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct MigratableResource: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let migratableResourceId: String
    }
}

extension Google.VertexAI.Path {
    public func migratableResource(_ migratableResourceId: String) -> Google.VertexAI.Path.MigratableResource { .init(contract: contract, migratableResourceId: migratableResourceId) }
}
