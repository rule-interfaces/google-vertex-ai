public import Byte
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct ReasoningEngine: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func reasoningEngine(_ reasoningEngineId: String) -> Google.VertexAI.Path.Project.Location.ReasoningEngine {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public func asyncQuery(inputGcsUri: String? = nil, outputGcsUri: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.asyncQuery(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.AsyncQuery(inputGcsUri: inputGcsUri, outputGcsUri: outputGcsUri)
        )
    }

    public func cancelAsyncQuery(operationName: String) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.reasoningEngines.cancelAsyncQuery(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.CancelAsyncQuery(operationName: operationName)
        )
    }

    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngine {
        try await self.contract.projects.locations.reasoningEngines.get(projectId: self.projectId, locationId: self.locationId, reasoningEngineId: self.reasoningEngineId)
    }

    public func update(
        _ query: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.update(projectId: self.projectId, locationId: self.locationId, reasoningEngineId: self.reasoningEngineId, query, request)
    }

    public func delete(force: Bool? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.DeleteQuery(force: force)
        )
    }

    public func executeCode(inputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk]) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ExecuteCodeResponse {
        try await self.contract.projects.locations.reasoningEngines.executeCode(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.ExecuteCode(inputs: inputs)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.reasoningEngines.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion)
        )
    }

    public func query(classMethod: String? = nil, input: [String: JSON]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1QueryReasoningEngineResponse {
        try await self.contract.projects.locations.reasoningEngines.query(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Query(classMethod: classMethod, input: input)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.reasoningEngines.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.SetIamPolicy(policy: policy)
        )
    }

    public func streamQuery(classMethod: String? = nil, input: [String: JSON]? = nil) async throws(Google.VertexAI.Failure) -> [Byte] {
        try await self.contract.projects.locations.reasoningEngines.streamQuery(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.StreamQuery(classMethod: classMethod, input: input)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.reasoningEngines.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.TestIamPermissionsQuery(permissions: permissions)
        )
    }
}
