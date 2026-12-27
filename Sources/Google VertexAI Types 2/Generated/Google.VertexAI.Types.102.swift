import Coder_Macros
public import Google_VertexAI_Types_1
public import JSON
public import JSON_Macros

extension Google.VertexAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudAiplatformV1MachineSpec: Hashable, Sendable, JSON.Coded {
        @Named("acceleratorCount")
        public var acceleratorCount: Int32?
        @Named("acceleratorType")
        public var acceleratorType: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec.AcceleratorType?
        @Named("gpuPartitionSize")
        public var gpuPartitionSize: String?
        @Named("machineType")
        public var machineType: String?
        @Named("reservationAffinity")
        public var reservationAffinity: Google.VertexAI.GoogleCloudAiplatformV1ReservationAffinity?
        @Named("tpuTopology")
        public var tpuTopology: String?

        public init(
            acceleratorCount: Int32? = nil,
            acceleratorType: Google.VertexAI.GoogleCloudAiplatformV1MachineSpec.AcceleratorType? = nil,
            gpuPartitionSize: String? = nil,
            machineType: String? = nil,
            reservationAffinity: Google.VertexAI.GoogleCloudAiplatformV1ReservationAffinity? = nil,
            tpuTopology: String? = nil
        ) {
            self.acceleratorCount = acceleratorCount
            self.acceleratorType = acceleratorType
            self.gpuPartitionSize = gpuPartitionSize
            self.machineType = machineType
            self.reservationAffinity = reservationAffinity
            self.tpuTopology = tpuTopology
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1MachineSpec.AcceleratorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCELERATOR_TYPE_UNSPECIFIED": .acceleratorTypeUnspecified
            case "NVIDIA_TESLA_K80": .nvidiaTeslaK80
            case "NVIDIA_TESLA_P100": .nvidiaTeslaP100
            case "NVIDIA_TESLA_V100": .nvidiaTeslaV100
            case "NVIDIA_TESLA_P4": .nvidiaTeslaP4
            case "NVIDIA_TESLA_T4": .nvidiaTeslaT4
            case "NVIDIA_TESLA_A100": .nvidiaTeslaA100
            case "NVIDIA_A100_80GB": .nvidiaA10080Gb
            case "NVIDIA_L4": .nvidiaL4
            case "NVIDIA_H100_80GB": .nvidiaH10080Gb
            case "NVIDIA_H100_MEGA_80GB": .nvidiaH100Mega80Gb
            case "NVIDIA_H200_141GB": .nvidiaH200141Gb
            case "NVIDIA_B200": .nvidiaB200
            case "NVIDIA_GB200": .nvidiaGb200
            case "NVIDIA_RTX_PRO_6000": .nvidiaRtxPro6000
            case "TPU_V2": .tpuV2
            case "TPU_V3": .tpuV3
            case "TPU_V4_POD": .tpuV4Pod
            case "TPU_V5_LITEPOD": .tpuV5Litepod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .acceleratorTypeUnspecified: "ACCELERATOR_TYPE_UNSPECIFIED"
        case .nvidiaTeslaK80: "NVIDIA_TESLA_K80"
        case .nvidiaTeslaP100: "NVIDIA_TESLA_P100"
        case .nvidiaTeslaV100: "NVIDIA_TESLA_V100"
        case .nvidiaTeslaP4: "NVIDIA_TESLA_P4"
        case .nvidiaTeslaT4: "NVIDIA_TESLA_T4"
        case .nvidiaTeslaA100: "NVIDIA_TESLA_A100"
        case .nvidiaA10080Gb: "NVIDIA_A100_80GB"
        case .nvidiaL4: "NVIDIA_L4"
        case .nvidiaH10080Gb: "NVIDIA_H100_80GB"
        case .nvidiaH100Mega80Gb: "NVIDIA_H100_MEGA_80GB"
        case .nvidiaH200141Gb: "NVIDIA_H200_141GB"
        case .nvidiaB200: "NVIDIA_B200"
        case .nvidiaGb200: "NVIDIA_GB200"
        case .nvidiaRtxPro6000: "NVIDIA_RTX_PRO_6000"
        case .tpuV2: "TPU_V2"
        case .tpuV3: "TPU_V3"
        case .tpuV4Pod: "TPU_V4_POD"
        case .tpuV5Litepod: "TPU_V5_LITEPOD"
        case .other(let value): value
        }
    }
}

extension Google.VertexAI.GoogleCloudAiplatformV1MachineSpec {
    public enum AcceleratorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case acceleratorTypeUnspecified
        case nvidiaTeslaK80
        case nvidiaTeslaP100
        case nvidiaTeslaV100
        case nvidiaTeslaP4
        case nvidiaTeslaT4
        case nvidiaTeslaA100
        case nvidiaA10080Gb
        case nvidiaL4
        case nvidiaH10080Gb
        case nvidiaH100Mega80Gb
        case nvidiaH200141Gb
        case nvidiaB200
        case nvidiaGb200
        case nvidiaRtxPro6000
        case tpuV2
        case tpuV3
        case tpuV4Pod
        case tpuV5Litepod
        case other(String)
    }
}
