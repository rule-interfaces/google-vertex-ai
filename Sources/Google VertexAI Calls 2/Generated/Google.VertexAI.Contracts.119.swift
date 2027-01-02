public import Async_Sequence
public import Byte
public import Google_VertexAI_Calls_1
import Google_VertexAI_Contracts_5
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types_1
public import JSON

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public struct RuntimeRevision: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let reasoningEngineId: String
        package let runtimeRevisionId: String
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine {
    public func runtimeRevision(_ runtimeRevisionId: String) -> Google.VertexAI.Path.Project.Location.ReasoningEngine.RuntimeRevision {
        .init(contract: contract, projectId: projectId, locationId: locationId, reasoningEngineId: reasoningEngineId, runtimeRevisionId: runtimeRevisionId)
    }
}

extension Google.VertexAI.Path.Project.Location.ReasoningEngine.RuntimeRevision {
    public func query(
        fields: String? = nil,
        classMethod: String? = nil,
        input: [String: JSON]? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1QueryReasoningEngineResponse {
        try await self.contract.projects.locations.reasoningEngines.runtimeRevisions.query(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            runtimeRevisionId: self.runtimeRevisionId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request.Query2(fields: fields),
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request.Query(classMethod: classMethod, input: input)
        )
    }

    public func streamQuery(classMethod: String? = nil, input: [String: JSON]? = nil) async throws(Google.VertexAI.Failure) -> Async.Sequence.Witness<[Byte], Google.VertexAI.Failure> {
        try await self.contract.projects.locations.reasoningEngines.runtimeRevisions.streamQuery(
            projectId: self.projectId,
            locationId: self.locationId,
            reasoningEngineId: self.reasoningEngineId,
            runtimeRevisionId: self.runtimeRevisionId,
            GoogleVertexAIContracts5.Projects.Locations.ReasoningEngines.RuntimeRevisions.Request.StreamQuery(classMethod: classMethod, input: input)
        )
    }
}
