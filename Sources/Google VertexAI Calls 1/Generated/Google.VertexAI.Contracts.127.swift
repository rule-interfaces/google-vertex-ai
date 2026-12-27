public import Coder
public import Google_Protocol_Buffers
public import Google_VertexAI_Contracts_1
import Google_VertexAI_Contracts_9
public import Google_VertexAI_Types
public import Google_VertexAI_Types_2
public import Google_VertexAI_Types_3

extension Google.VertexAI.Path.Project.Location {
    public struct Dataset: Sendable {
        package let contract: GoogleVertexAIContracts.API
        package let projectId: String
        package let locationId: String
        package let datasetId: String
    }
}

extension Google.VertexAI.Path.Project.Location {
    public func dataset(_ datasetId: String) -> Google.VertexAI.Path.Project.Location.Dataset { .init(contract: contract, projectId: projectId, locationId: locationId, datasetId: datasetId) }
}

extension Google.VertexAI.Path.Project.Location.Dataset {
    public func get(readMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Dataset {
        try await self.contract.projects.locations.datasets.get(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.GetQuery(readMask: readMask)
        )
    }

    public func update(
        _ query: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.UpdateQuery,
        _ request: GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Update
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1Dataset {
        try await self.contract.projects.locations.datasets.update(projectId: self.projectId, locationId: self.locationId, datasetId: self.datasetId, query, request)
    }

    public func delete() async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.delete(projectId: self.projectId, locationId: self.locationId, datasetId: self.datasetId)
    }

    public func export(exportConfig: Google.VertexAI.GoogleCloudAiplatformV1ExportDataConfig) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.export(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Export(exportConfig: exportConfig)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.datasets.getIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion)
        )
    }

    public func `import`(importConfigs: [Google.VertexAI.GoogleCloudAiplatformV1ImportDataConfig]) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleLongrunningOperation {
        try await self.contract.projects.locations.datasets.`import`(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.Import(importConfigs: importConfigs)
        )
    }

    public func searchDataItems(
        annotationFilters: [String]? = nil,
        annotationsFilter: String? = nil,
        annotationsLimit: Int32? = nil,
        dataItemFilter: String? = nil,
        dataLabelingJob: String? = nil,
        fieldMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        orderBy: String? = nil,
        orderByAnnotationOrderBy: String? = nil,
        orderByAnnotationSavedQuery: String? = nil,
        orderByDataItem: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        savedQuery: String? = nil
    ) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleCloudAiplatformV1SearchDataItemsResponse {
        try await self.contract.projects.locations.datasets.searchDataItems(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.SearchDataItemsQuery(
                annotationFilters: annotationFilters,
                annotationsFilter: annotationsFilter,
                annotationsLimit: annotationsLimit,
                dataItemFilter: dataItemFilter,
                dataLabelingJob: dataLabelingJob,
                fieldMask: fieldMask,
                orderBy: orderBy,
                orderByAnnotationOrderBy: orderByAnnotationOrderBy,
                orderByAnnotationSavedQuery: orderByAnnotationSavedQuery,
                orderByDataItem: orderByDataItem,
                pageSize: pageSize,
                pageToken: pageToken,
                savedQuery: savedQuery
            )
        )
    }

    public func setIamPolicy(policy: Google.VertexAI.GoogleIamV1Policy) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1Policy {
        try await self.contract.projects.locations.datasets.setIamPolicy(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.VertexAI.Failure) -> Google.VertexAI.GoogleIamV1TestIamPermissionsResponse {
        try await self.contract.projects.locations.datasets.testIamPermissions(
            projectId: self.projectId,
            locationId: self.locationId,
            datasetId: self.datasetId,
            GoogleVertexAIContracts1.Projects.Locations.Datasets.Request.TestIamPermissionsQuery(permissions: permissions)
        )
    }
}
