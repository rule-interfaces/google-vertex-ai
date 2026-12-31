public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_2

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentSnapshot {
    public struct Operation: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
        package let sandboxEnvironmentSnapshotId: String
        package let operationId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentSnapshot {
    public func operation(_ operationId: String) -> Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentSnapshot.Operation {
        .init(
            contract: contract,
            projectId: projectId,
            locationId: locationId,
            reasoningEngineId: reasoningEngineId,
            sandboxEnvironmentSnapshotId: sandboxEnvironmentSnapshotId,
            operationId: operationId
        )
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.SandboxEnvironmentSnapshot.Operation {
    public func cancel() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentSnapshots.operations.cancel(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentSnapshotId: self.sandboxEnvironmentSnapshotId,
            operationId: self.operationId
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentSnapshots.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentSnapshotId: self.sandboxEnvironmentSnapshotId,
            operationId: self.operationId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentSnapshots.operations.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentSnapshotId: self.sandboxEnvironmentSnapshotId,
            operationId: self.operationId
        )
    }

    public func wait(timeout: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.sandboxEnvironmentSnapshots.operations.wait(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            sandboxEnvironmentSnapshotId: self.sandboxEnvironmentSnapshotId,
            operationId: self.operationId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.SandboxEnvironmentSnapshots.Operations.Request.WaitQuery(timeout: timeout, fields: fields)
        )
    }
}
