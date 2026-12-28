public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct ServingProfile: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let servingProfileId: String
    }
}

extension Google.VertexAI.Path {
    public func servingProfile(_ servingProfileId: String) -> Google.VertexAI.Path.ServingProfile { .init(contract: contract, servingProfileId: servingProfileId) }
}
