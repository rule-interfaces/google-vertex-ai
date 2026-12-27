public import Byte
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import JSON

extension Google.VertexAI.Path {
    public struct ReasoningEngine: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
    }
}

extension Google.VertexAI.Path {
    public func reasoningEngine(_ reasoningEngineId: String) -> Google.VertexAI.Path.ReasoningEngine { .init(contract: contract, reasoningEngineId: reasoningEngineId) }
}

extension Google.VertexAI.Path.ReasoningEngine {
    public func asyncQuery(inputGcsUri: String? = nil, outputGcsUri: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.asyncQuery(
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts8.ReasoningEngines.Request.AsyncQuery(inputGcsUri: inputGcsUri, outputGcsUri: outputGcsUri)
        )
    }

    public func cancelAsyncQuery(operationName: String) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.reasoningEngines.cancelAsyncQuery(
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts8.ReasoningEngines.Request.CancelAsyncQuery(operationName: operationName)
        )
    }

    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngine {
        try await self.contract.reasoningEngines.get(reasoningEngineId: self.reasoningEngineId)
    }

    public func update(
        _ query: GoogleVertexAIContracts8.ReasoningEngines.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts8.ReasoningEngines.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.update(reasoningEngineId: self.reasoningEngineId, query, request)
    }

    public func delete(force: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.delete(reasoningEngineId: self.reasoningEngineId, GoogleVertexAIContracts8.ReasoningEngines.Request.DeleteQuery(force: force))
    }

    public func executeCode(inputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk]) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ExecuteCodeResponse {
        try await self.contract.reasoningEngines.executeCode(reasoningEngineId: self.reasoningEngineId, GoogleVertexAIContracts8.ReasoningEngines.Request.ExecuteCode(inputs: inputs))
    }

    public func query(classMethod: String? = nil, input: [String: JSON]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1QueryReasoningEngineResponse {
        try await self.contract.reasoningEngines.query(reasoningEngineId: self.reasoningEngineId, GoogleVertexAIContracts8.ReasoningEngines.Request.Query(classMethod: classMethod, input: input))
    }

    public func streamQuery(classMethod: String? = nil, input: [String: JSON]? = nil) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.reasoningEngines.streamQuery(
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts8.ReasoningEngines.Request.StreamQuery(classMethod: classMethod, input: input)
        )
    }
}
