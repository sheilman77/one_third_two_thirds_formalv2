import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,47],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217660741957292694509803,[],[[5590427771895581292127390000,7,4,5],[106008721517014642282985000000000,5,5,7],[39773309703250000,24,6,2429423538340000,17370884141003613],[372956010776200000,24,7,1214711769170000,9492800247880647],[3686215984267707108400000000,1,0],[3686215984267707108400000000,1,1],[3686215984267707108400000000,1,2],[3686215984267707108400000000,1,3],[3686215984267707108400000000,1,4],[3686215984267707108400000000,1,5],[3686215984267707108400000000,1,6],[3686215984267707108400000000,1,7]]⟩
def wire : List Int := (([8,0,-33442751193654,17,0,0,1,4549303441986,0,0,1,1,1,4546268799466,0,1,0,3034642520,3,2,1,4543234156946,0,1,1,6069285040,7,3,1,6556799748364,0,1,3,-6040696774254,11,3,1,4540199514426,0,1,3,9103927560,15,4,1,6553765105844,0,2] ++ [11,-8054262365672,7,12138570080,23,4,1,807604764145,0,1,7,22996779936876,31,5,1,804570121625,0,2,23,15173212600,15,28745974921095,39,4,1,9410618418401,0,1,7,-11415274680148,47,5,1,9407583775881,0,2,39,15173212600,15,-14269093350185,55,5,1,3661423434182,0,2,39,28745974921095]) ++ ([23,-14269093350185,63,6,1,3658388791662,0,3,55,18207855120,47,34495169905314,31,-17122912020222,95,6,1,6069285040,0,1,31,4791005019510,127,7,1,2859887955077,0,2,95,-19976730690259,63,5589505856095,175,6,1,6547695820804,0,1,47,17159327730462,191,7,1,798500836585,0,2,175,40244364889533] ++ [63,20019215685539,255,8,1,0,0,2,191,6388006692680,127,22879103640616]))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,175,191,255],17,255,-33442751193654,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4549303441986,0,24673738272649,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] [⟨1,4546268799466,0,24670703630129,[(0, 3034642520)],[1,3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,4543234156946,0,24664634345089,[(1, 6069285040)],[3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,6556799748364,0,30705331119343,[(3, -6040696774254)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨4,4540199514426,0,28385090525290,[(3, 9103927560)],[11,15,31,47,63,95,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,6553765105844,0,36439352890962,[(11, -8054262365672),(7, 12138570080)],[15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,807604764145,0,7708551182467,[(7, 22996779936876)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,804570121625,0,7693377969867,[(23, 15173212600),(15, 28745974921095)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,9410618418401,0,55171405154434,[(7, -11415274680148)],[39,47,55,63,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,9407583775881,0,60902392283533,[(39, 15173212600),(15, -14269093350185)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3661423434182,0,26425430233339,[(39, 28745974921095),(23, -14269093350185)],[55,63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3658388791662,0,26407222378219,[(55, 18207855120),(47, 34495169905314),(31, -17122912020222)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,6069285040,0,2902372950357,[(31, 4791005019510)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2859887955077,0,22879103640616,[(95, -19976730690259),(63, 5589505856095)],[127,255]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨14,6547695820804,0,46632371582213,[(47, 17159327730462)],[175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,798500836585,0,6388006692680,[(175, 40244364889533),(63, 20019215685539)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(191, 6388006692680),(127, 22879103640616)],[255]⟩])))))).toArray,[0,1,3,7,11,15,23,31,39,47,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(16, 22, 51192376254294),(15, 11, -28991047531881),(14, 3, -108875660191354),(13, 11, -241754789880081),(12, 3, -25538437164626),(11, 8, -201002207493438),(10, 2, -52890301253058),(9, 3, -160353643382740),(8, 1, -50889618720496),(7, 3, -39911452223156),(6, 1, -16477564103472),(5, 2, -80941011174474),(4, 1, -33424543338534),(3, 1, -39474344040348),(2, 1, -33433647266094),(1, 1, -33439716551134),(0, 1, -33442751193654)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,16,[]⟩,⟨1,13,[]⟩,⟨3,12,[]⟩,⟨7,12,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩]
def batchB014 : List Choice := [⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R11026

namespace NOTTKernel.R11026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11026

namespace NOTTKernel.R11026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11026

namespace NOTTKernel.R11026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11026

namespace NOTTKernel.R11026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11026

namespace NOTTKernel.R11026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11026

namespace NOTTKernel.R11026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R11026

namespace NOTTKernel.R11026
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,47],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11026
