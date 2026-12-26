import NOTT.KProof.FilterStep
import NOTT.KProof.Paged.R06701.L96P8.Data
namespace NOTTKernel.R06701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB019P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(35184372088832, 4, 13844616090094958812948178113177871602896806492396503887565143755374859405463884380880708470679128462929542501100631351319)] 1 79)]
theorem rootB019 : Sparse.beginGate view 79 = some sB019P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB019P00000_1 : Sparse.Jobs := [(Sparse.frame 123 [(70368744177664, 2, 29701758030875348162178324858346961506520297802117874307063831)] 1 95),(Sparse.frame 126 [(70368744177664, 4, 1705608113119530518163282531703689235576317873720219533091149958017434602748325650090035813297309637401858060920002374758423)] 1 95)]
theorem passB019P00000_1 : Sparse.Segment view sB019P00000_0 0 hB019P00000_1 sB019P00000_1 96 :=
  FilterStep.segment view sB019P00000_0 0 hB019P00000_1 sB019P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB019P00000_2 : Sparse.Segment view sB019P00000_1 96 hB019P00000_2 [] 103 :=
  FilterStep.segment view sB019P00000_1 96 hB019P00000_2 [] 7 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06701
