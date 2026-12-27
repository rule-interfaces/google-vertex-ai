public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct Detectors: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public var detectors: Google.VertexAI.Path.Project.Location.Detectors { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.VertexAI.Path.Project.Location.Detectors {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDetectorsResponse {
        try await self.contract.projects.locations.detectors.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.CreateQuery,
        _ request: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Create
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector {
        try await self.contract.projects.locations.detectors.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
