public import Coder
import Coder_Macros
public import Google_VertexAI_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1NotebookRuntimeTemplate: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dataPersistentDiskSpec")
        public var dataPersistentDiskSpec: Google.VertexAI.GoogleCloudAiplatformV1PersistentDiskSpec?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("encryptionSpec")
        public var encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec?
        public var etag: String?
        @Named("eucConfig")
        public var eucConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookEucConfig?
        @Named("idleShutdownConfig")
        public var idleShutdownConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookIdleShutdownConfig?
        @Named("isDefault")
        public var isDefault: Bool?
        public var labels: [String: String]?
        @Named("machineSpec")
        public var machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec?
        public var name: String?
        @Named("networkSpec")
        public var networkSpec: Google.VertexAI.GoogleCloudAiplatformV1NetworkSpec?
        @Named("networkTags")
        public var networkTags: [String]?
        @Named("notebookRuntimeType")
        public var notebookRuntimeType: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate.NotebookRuntimeType?
        @Named("reservationAffinity")
        public var reservationAffinity: Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity?
        @Named("serviceAccount")
        public var serviceAccount: String?
        @Named("shieldedVmConfig")
        public var shieldedVmConfig: Google.VertexAI.GoogleCloudAiplatformV1ShieldedVmConfig?
        @Named("softwareConfig")
        public var softwareConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookSoftwareConfig?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dataPersistentDiskSpec: Google.VertexAI.GoogleCloudAiplatformV1PersistentDiskSpec? = nil,
            description: String? = nil,
            displayName: String? = nil,
            encryptionSpec: Google.VertexAI.GoogleCloudAiplatformV1EncryptionSpec? = nil,
            etag: String? = nil,
            eucConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookEucConfig? = nil,
            idleShutdownConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookIdleShutdownConfig? = nil,
            isDefault: Bool? = nil,
            labels: [String: String]? = nil,
            machineSpec: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec? = nil,
            name: String? = nil,
            networkSpec: Google.VertexAI.GoogleCloudAiplatformV1NetworkSpec? = nil,
            networkTags: [String]? = nil,
            notebookRuntimeType: Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate.NotebookRuntimeType? = nil,
            reservationAffinity: Google.VertexAI.GoogleCloudAiplatformV1NotebookReservationAffinity? = nil,
            serviceAccount: String? = nil,
            shieldedVmConfig: Google.VertexAI.GoogleCloudAiplatformV1ShieldedVmConfig? = nil,
            softwareConfig: Google.VertexAI.GoogleCloudAiplatformV1NotebookSoftwareConfig? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.dataPersistentDiskSpec = dataPersistentDiskSpec
            self.description = description
            self.displayName = displayName
            self.encryptionSpec = encryptionSpec
            self.etag = etag
            self.eucConfig = eucConfig
            self.idleShutdownConfig = idleShutdownConfig
            self.isDefault = isDefault
            self.labels = labels
            self.machineSpec = machineSpec
            self.name = name
            self.networkSpec = networkSpec
            self.networkTags = networkTags
            self.notebookRuntimeType = notebookRuntimeType
            self.reservationAffinity = reservationAffinity
            self.serviceAccount = serviceAccount
            self.shieldedVmConfig = shieldedVmConfig
            self.softwareConfig = softwareConfig
            self.updateTime = updateTime
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate.NotebookRuntimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOTEBOOK_RUNTIME_TYPE_UNSPECIFIED": .notebookRuntimeTypeUnspecified
            case "USER_DEFINED": .userDefined
            case "ONE_CLICK": .oneClick
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notebookRuntimeTypeUnspecified: "NOTEBOOK_RUNTIME_TYPE_UNSPECIFIED"
        case .userDefined: "USER_DEFINED"
        case .oneClick: "ONE_CLICK"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1NotebookRuntimeTemplate {
    public enum NotebookRuntimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notebookRuntimeTypeUnspecified
        case userDefined
        case oneClick
        case other(String)
    }
}
