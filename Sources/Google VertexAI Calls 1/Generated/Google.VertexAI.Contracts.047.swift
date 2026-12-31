public import Coder
public import Google_VertexAI_Contracts_2
import Google_VertexAI_Contracts_9
public import IETF_RFC_3339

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
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1ListDetectorsResponse {
        try await self.contract.projects.locations.detectors.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        detectorId: String? = nil,
        fields: String? = nil,
        customDetectorConfig: Google.VertexAI.GoogleCloudAiplatformV1CustomDetectorConfig? = nil,
        description: String? = nil,
        displayName: String? = nil,
        name: String? = nil,
        revisionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        revisionId: String? = nil,
        selectedRevisionId: String? = nil,
        state: GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Create.State? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Detector {
        try await self.contract.projects.locations.detectors.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.CreateQuery(detectorId: detectorId, fields: fields),
            GoogleVertexAIContracts2.Projects.Locations.Detectors.Request.Create(
                customDetectorConfig: customDetectorConfig,
                description: description,
                displayName: displayName,
                name: name,
                revisionCreateTime: revisionCreateTime,
                revisionId: revisionId,
                selectedRevisionId: selectedRevisionId,
                state: state
            )
        )
    }
}
