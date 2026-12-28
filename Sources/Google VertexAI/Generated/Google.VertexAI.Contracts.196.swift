public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct Schedule: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let scheduleId: String
    }
}

extension Google.VertexAI.Path {
    public func schedule(_ scheduleId: String) -> Google.VertexAI.Path.Schedule { .init(contract: contract, scheduleId: scheduleId) }
}
