public import Async_Sequence
public import Byte
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_1
public import JSON

extension Google.VertexAI.Path.ReasoningEngine {
    public struct RuntimeRevision: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let runtimeRevisionId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine {
    public func runtimeRevision(_ runtimeRevisionId: String) -> Google.VertexAI.Path.ReasoningEngine.RuntimeRevision {
        .init(contract: contract, reasoningEngineId: reasoningEngineId, runtimeRevisionId: runtimeRevisionId)
    }
}

extension Google.VertexAI.Path.ReasoningEngine.RuntimeRevision {
    public func query(
        fields: String? = nil,
        classMethod: String? = nil,
        input: [String: JSON]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1QueryReasoningEngineResponse {
        try await self.contract.reasoningEngines.runtimeRevisions.query(
            reasoningEngineId: self.reasoningEngineId,
            runtimeRevisionId: self.runtimeRevisionId,
            GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request.Query2(fields: fields),
            GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request.Query(classMethod: classMethod, input: input)
        )
    }

    public func streamQuery(classMethod: String? = nil, input: [String: JSON]? = nil) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<[Byte], Google.VertexAI.Failure> {
        try await self.contract.reasoningEngines.runtimeRevisions.streamQuery(
            reasoningEngineId: self.reasoningEngineId,
            runtimeRevisionId: self.runtimeRevisionId,
            GoogleVertexAIContracts8.ReasoningEngines.RuntimeRevisions.Request.StreamQuery(classMethod: classMethod, input: input)
        )
    }
}
