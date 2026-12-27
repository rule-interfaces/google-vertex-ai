public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_8
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import IETF_RFC_3339
public import JSON

extension Google.VertexAI.Path.ReasoningEngine {
    public struct SandboxEnvironment: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let reasoningEngineId: String
        package let sandboxEnvironmentId: String
    }
}

extension Google.VertexAI.Path.ReasoningEngine {
    public func sandboxEnvironment(_ sandboxEnvironmentId: String) -> Google.VertexAI.Path.ReasoningEngine.SandboxEnvironment {
        .init(contract: contract, reasoningEngineId: reasoningEngineId, sandboxEnvironmentId: sandboxEnvironmentId)
    }
}

extension Google.VertexAI.Path.ReasoningEngine.SandboxEnvironment {
    public func authorizeAccess(_ request: JSON) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.reasoningEngines.sandboxEnvironments.authorizeAccess(reasoningEngineId: self.reasoningEngineId, sandboxEnvironmentId: self.sandboxEnvironmentId, request)
    }

    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SandboxEnvironment {
        try await self.contract.reasoningEngines.sandboxEnvironments.get(reasoningEngineId: self.reasoningEngineId, sandboxEnvironmentId: self.sandboxEnvironmentId)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.sandboxEnvironments.delete(reasoningEngineId: self.reasoningEngineId, sandboxEnvironmentId: self.sandboxEnvironmentId)
    }

    public func execute(inputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk]) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ExecuteSandboxEnvironmentResponse {
        try await self.contract.reasoningEngines.sandboxEnvironments.execute(
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentId: self.sandboxEnvironmentId,
            GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Request.Execute(inputs: inputs)
        )
    }

    public func pause(_ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.sandboxEnvironments.pause(reasoningEngineId: self.reasoningEngineId, sandboxEnvironmentId: self.sandboxEnvironmentId, request)
    }

    public func resume(_ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.sandboxEnvironments.resume(reasoningEngineId: self.reasoningEngineId, sandboxEnvironmentId: self.sandboxEnvironmentId, request)
    }

    public func snapshot(
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        displayName: String? = nil,
        expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        owner: String? = nil,
        parentSnapshot: String? = nil,
        postSnapshotAction: GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Request.Snapshot.PostSnapshotAction? = nil,
        sizeBytes: Coder::Coder.Text<Int64>? = nil,
        sourceSandboxEnvironment: String? = nil,
        ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.reasoningEngines.sandboxEnvironments.snapshot(
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentId: self.sandboxEnvironmentId,
            GoogleVertexAIContracts8.ReasoningEngines.SandboxEnvironments.Request.Snapshot(
                createTime: createTime,
                displayName: displayName,
                expireTime: expireTime,
                name: name,
                owner: owner,
                parentSnapshot: parentSnapshot,
                postSnapshotAction: postSnapshotAction,
                sizeBytes: sizeBytes,
                sourceSandboxEnvironment: sourceSandboxEnvironment,
                ttl: ttl,
                updateTime: updateTime
            )
        )
    }
}
