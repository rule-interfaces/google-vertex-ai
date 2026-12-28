public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Calls_1
public import Google_VertexAI_Contracts_3
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Index: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let indexId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func index(_ indexId: String) -> Google.VertexAI.Path.Project.Location.Index { .init(contract: contract, projectId: projectId, locationId: locationId, indexId: indexId) }
}

extension Google.VertexAI.Path.Project.Location.Index {
    public func get() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Index {
        try await self.contract.projects.locations.indexes.get(projectId: self.projectId, locationId: self.locationId, indexId: self.indexId)
    }

    public func update(
        _ query: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexes.update(projectId: self.projectId, locationId: self.locationId, indexId: self.indexId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.indexes.delete(projectId: self.projectId, locationId: self.locationId, indexId: self.indexId)
    }

    public func removeDatapoints(datapointIds: [String]? = nil) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.indexes.removeDatapoints(
            projectId: self.projectId,
            locationId: self.locationId,
            indexId: self.indexId,
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.RemoveDatapoints(datapointIds: datapointIds)
        )
    }

    public func upsertDatapoints(
        datapoints: [Google.VertexAI.GoogleCloudAiplatformV1IndexDatapoint]? = nil,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.VertexAI.Failure) -> JSON {
        try await self.contract.projects.locations.indexes.upsertDatapoints(
            projectId: self.projectId,
            locationId: self.locationId,
            indexId: self.indexId,
            GoogleVertexAIContracts3.Projects.Locations.Indexes.Request.UpsertDatapoints(datapoints: datapoints, updateMask: updateMask)
        )
    }
}
