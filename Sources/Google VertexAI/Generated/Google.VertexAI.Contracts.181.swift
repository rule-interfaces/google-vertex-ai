public import Async_Sequence
public import Byte
public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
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
    public func asyncQuery(fields: String? = nil, inputGcsUri: String? = nil, outputGcsUri: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.asyncQuery(
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts8.ReasoningEngines.Request.AsyncQuery2(fields: fields),
            GoogleVertexAIContracts8.ReasoningEngines.Request.AsyncQuery(inputGcsUri: inputGcsUri, outputGcsUri: outputGcsUri)
        )
    }

    public func cancelAsyncQuery(operationName: String, fields: String? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.reasoningEngines.cancelAsyncQuery(
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts8.ReasoningEngines.Request.CancelAsyncQuery2(fields: fields),
            GoogleVertexAIContracts8.ReasoningEngines.Request.CancelAsyncQuery(operationName: operationName)
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngine {
        try await self.contract.reasoningEngines.get(reasoningEngineId: self.reasoningEngineId, GoogleVertexAIContracts8.ReasoningEngines.Request.GetQuery(fields: fields))
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        contextSpec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineContextSpec? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
        etag: String? = nil,
        labels: [String: String]? = nil,
        name: String? = nil,
        spec: Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngineSpec? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.update(
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts8.ReasoningEngines.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts8.ReasoningEngines.Request.Update(
                contextSpec: contextSpec,
                createTime: createTime,
                description: description,
                displayName: displayName,
                encryptionSpec: encryptionSpec,
                etag: etag,
                labels: labels,
                name: name,
                spec: spec,
                updateTime: updateTime
            )
        )
    }

    public func delete(force: Bool? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.delete(reasoningEngineId: self.reasoningEngineId, GoogleVertexAIContracts8.ReasoningEngines.Request.DeleteQuery(force: force, fields: fields))
    }

    public func executeCode(
        inputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk],
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ExecuteCodeResponse {
        try await self.contract.reasoningEngines.executeCode(
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts8.ReasoningEngines.Request.ExecuteCodeQuery(fields: fields),
            GoogleVertexAIContracts8.ReasoningEngines.Request.ExecuteCode(inputs: inputs)
        )
    }

    public func query(
        fields: String? = nil,
        classMethod: String? = nil,
        input: [String: JSON]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1QueryReasoningEngineResponse {
        try await self.contract.reasoningEngines.query(
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts8.ReasoningEngines.Request.Query2(fields: fields),
            GoogleVertexAIContracts8.ReasoningEngines.Request.Query(classMethod: classMethod, input: input)
        )
    }

    public func streamQuery(classMethod: String? = nil, input: [String: JSON]? = nil) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<[Byte], Google.VertexAI.Failure> {
        try await self.contract.reasoningEngines.streamQuery(
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts8.ReasoningEngines.Request.StreamQuery(classMethod: classMethod, input: input)
        )
    }
}
