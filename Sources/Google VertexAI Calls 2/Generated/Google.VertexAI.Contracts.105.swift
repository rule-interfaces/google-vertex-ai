public import Async_Sequence
public import Byte
public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import Google_VertexAI_Types_2
public import IETF_RFC_3339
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
    public func asyncQuery(fields: String? = nil, inputGcsUri: String? = nil, outputGcsUri: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.reasoningEngines.asyncQuery(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.AsyncQuery2(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.AsyncQuery(inputGcsUri: inputGcsUri, outputGcsUri: outputGcsUri)
        )
    }

    public func cancelAsyncQuery(operationName: String, fields: String? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.reasoningEngines.cancelAsyncQuery(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.CancelAsyncQuery2(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.CancelAsyncQuery(operationName: operationName)
        )
    }

    public func get(fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ReasoningEngine {
        try await self.contract.projects.locations.reasoningEngines.get(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.GetQuery(fields: fields)
        )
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
        try await self.contract.projects.locations.reasoningEngines.update(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Update(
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
        try await self.contract.projects.locations.reasoningEngines.delete(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.DeleteQuery(force: force, fields: fields)
        )
    }

    public func executeCode(
        inputs: [Google.VertexAI.GoogleCloudAiplatformV1Chunk],
        fields: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ExecuteCodeResponse {
        try await self.contract.projects.locations.reasoningEngines.executeCode(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.ExecuteCodeQuery(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.ExecuteCode(inputs: inputs)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.reasoningEngines.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, fields: fields)
        )
    }

    public func query(
        fields: String? = nil,
        classMethod: String? = nil,
        input: [String: JSON]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1QueryReasoningEngineResponse {
        try await self.contract.projects.locations.reasoningEngines.query(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Query2(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.Query(classMethod: classMethod, input: input)
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.reasoningEngines.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.SetIamPolicyQuery(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.SetIamPolicy(policy: policy)
        )
    }

    public func streamQuery(classMethod: String? = nil, input: [String: JSON]? = nil) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<[Byte], Google.VertexAI.Failure> {
        try await self.contract.projects.locations.reasoningEngines.streamQuery(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.StreamQuery(classMethod: classMethod, input: input)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.reasoningEngines.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.Request.TestIamPermissionsQuery(permissions: permissions, fields: fields)
        )
    }
}
