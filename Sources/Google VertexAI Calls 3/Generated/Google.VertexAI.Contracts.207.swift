public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct SpecialistPool: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let specialistPoolId: String
    }
}

extension Google.VertexAI.Path {
    public func specialistPool(_ specialistPoolId: String) -> Google.VertexAI.Path.SpecialistPool { .init(contract: contract, specialistPoolId: specialistPoolId) }
}
