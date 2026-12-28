public import Google_VertexAI_Calls_1

extension Google.VertexAI.Path {
    public struct CustomJob: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let customJobId: String
    }
}

extension Google.VertexAI.Path {
    public func customJob(_ customJobId: String) -> Google.VertexAI.Path.CustomJob { .init(contract: contract, customJobId: customJobId) }
}
