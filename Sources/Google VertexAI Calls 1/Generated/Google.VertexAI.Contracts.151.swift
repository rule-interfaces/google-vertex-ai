public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3
public import JSON

extension Google.VertexAI.Path.Project.Location {
    public struct Detector: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let detectorId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func detector(_ detectorId: String) -> Google.VertexAI.Path.Project.Location.Detector { .init(contract: contract, projectId: projectId, locationId: locationId, detectorId: detectorId) }
}

extension Google.VertexAI.Path.Project.Location.Detector {
    public func get(revisionId: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector {
        try await self.contract.projects.locations.detectors.get(
            projectId: self.projectId,
            locationId: self.locationId,
            detectorId: self.detectorId,
            GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.GetQuery(revisionId: revisionId)
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector {
        try await self.contract.projects.locations.detectors.update(projectId: self.projectId, locationId: self.locationId, detectorId: self.detectorId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) {
        try await self.contract.projects.locations.detectors.delete(projectId: self.projectId, locationId: self.locationId, detectorId: self.detectorId)
    }

    public func disable(_ request: JSON) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector {
        try await self.contract.projects.locations.detectors.disable(projectId: self.projectId, locationId: self.locationId, detectorId: self.detectorId, request)
    }

    public func enable(revisionId: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector {
        try await self.contract.projects.locations.detectors.enable(
            projectId: self.projectId,
            locationId: self.locationId,
            detectorId: self.detectorId,
            GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Enable(revisionId: revisionId)
        )
    }

    public func listRevisions(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDetectorRevisionsResponse {
        try await self.contract.projects.locations.detectors.listRevisions(
            projectId: self.projectId,
            locationId: self.locationId,
            detectorId: self.detectorId,
            GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.ListRevisionsQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}
