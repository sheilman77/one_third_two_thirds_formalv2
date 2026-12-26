import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07046
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017317916496,[],[[65372835317850000,2,5,6],[43614135194140000,7,6,7],[433112977422900000,6,7],[21647395620000000,1,0],[21647395620000000,1,1],[21647395620000000,1,2],[21647395620000000,1,3],[21647395620000000,1,4],[21647395620000000,1,5],[21647395620000000,1,6],[21647395620000000,1,7]]⟩
def wire : List Int := (([8,3,-38011907231243,30,0,0,0,4348447690724,0,0,1,1,1,5833107350416,0,1,0,-1484659659692,2,1,1,4346282951162,0,1,0,2164739562,3,2,1,5830942610854,0,2,2,-2969319319384,1,4329479124,5,2,1,5830942610854,0,1,1,4329479124,7,3,1,5828777871292] ++ ([0,2,5,6494218686,3,6494218686,11,3,1,5828777871292,0,1,3,6494218686,15,4,1,5826613131730,0,2,11,8658958248,7,8658958248,21,3,1,5828777871292,0,1,5,6494218686,23,4,1,5826613131730,0,2,21,8658958248,7,8658958248,31,5,1,5824448392168,0,2] ++ [23,10823697810,15,10823697810,43,4,1,4519156425373,0,1,11,5238485783676,47,5,1,4516991685811,0,2,43,10823697810,15,6548107229595,63,6,1,4514826946249,0,2,47,12988437372,31,7857728675514,95,6,1,1684297509299,0,1,31,24840905297214,127,7,1,374676063380,0,2,95,9167350121433])) ++ (([63,28981056180083,129,2,1,5458431287036,0,1,1,749352126760,131,3,1,5456266547474,0,2,129,6494218686,3,1124028190140,133,3,1,5456266547474,0,2,129,6494218686,5,1124028190140,135,4,1,5454101807912,0,3,133,8658958248,131,8658958248,7,1498704253520,139,4,1,5454101807912,0,2] ++ [131,8658958248,11,1498704253520,143,5,1,5451937068350,0,3,139,10823697810,135,10823697810,15,1873380316900,149,4,1,5454101807912,0,2,133,8658958248,21,1498704253520,151,5,1,5451937068350,0,3,149,10823697810,135,10823697810,23,1873380316900,159,6,1,5449772328788,0,3,151,12988437372,143,12988437372]) ++ ([31,2248056380280,171,5,1,4144480361993,0,2,139,6548107229595,43,1873380316900,175,6,1,4142315622431,0,3,171,12988437372,143,7857728675514,47,2248056380280,191,7,1,4140150882869,0,3,175,15153176934,159,9167350121433,63,2622732443660,223,7,1,1309621445919,0,2,159,28981056180083,95,2622732443660,255,8] ++ [1,0,0,3,223,10476971567352,191,33121207062952,127,2997408507040])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,129,131,133,135,139,143,149,151,159,171,175,191,223,255],30,255,-38011907231243,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4348447690724,0,34064486220609,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,129,131,133,135,139,143,149,151,159,171,175,191,223,255]⟩] (HAppend.hAppend [⟨1,5833107350416,0,37035970279555,[(0, -1484659659692)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,129,131,133,135,139,143,149,151,159,171,175,191,223,255]⟩] [⟨2,4346282951162,0,34062321481047,[(0, 2164739562)],[2,3,7,11,15,23,31,43,47,63,95,127,131,135,139,143,151,159,171,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5830942610854,0,37031640800431,[(2, -2969319319384),(1, 4329479124)],[3,7,11,15,23,31,43,47,63,95,127,131,135,139,143,151,159,171,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5830942610854,0,37031640800431,[(1, 4329479124)],[5,7,15,21,23,31,47,63,95,127,133,135,143,149,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5828777871292,0,37025146581745,[(5, 6494218686),(3, 6494218686)],[7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5828777871292,0,37025146581745,[(3, 6494218686)],[11,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5826613131730,0,37016487623497,[(11, 8658958248),(7, 8658958248)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5828777871292,0,37025146581745,[(5, 6494218686)],[21,23,31,63,95,127,149,151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5826613131730,0,37016487623497,[(21, 8658958248),(7, 8658958248)],[23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5824448392168,0,37005663925687,[(23, 10823697810),(15, 10823697810)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,4519156425373,0,32002276822305,[(11, 5238485783676)],[43,47,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4516991685811,0,31991453124495,[(43, 10823697810),(15, 6548107229595)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4514826946249,0,31978464687123,[(47, 12988437372),(31, 7857728675514)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1684297509299,0,12164758628473,[(31, 24840905297214)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,374676063380,0,2997408507040,[(95, 9167350121433),(63, 28981056180083)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,5458431287036,0,39496993059551,[(1, 749352126760)],[129,131,133,135,139,143,149,151,159,171,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5456266547474,0,39490498840865,[(129, 6494218686),(3, 1124028190140)],[131,135,139,143,151,159,171,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,5456266547474,0,39490498840865,[(129, 6494218686),(5, 1124028190140)],[133,135,143,149,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5454101807912,0,39481839882617,[(133, 8658958248),(131, 8658958248),(7, 1498704253520)],[135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,5454101807912,0,39481839882617,[(131, 8658958248),(11, 1498704253520)],[139,143,159,171,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,5451937068350,0,39471016184807,[(139, 10823697810),(135, 10823697810),(15, 1873380316900)],[143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,5454101807912,0,39481839882617,[(133, 8658958248),(21, 1498704253520)],[149,151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,5451937068350,0,39471016184807,[(149, 10823697810),(135, 10823697810),(23, 1873380316900)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5449772328788,0,39458027747435,[(151, 12988437372),(143, 12988437372),(31, 2248056380280)],[159,191,223,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨25,4144480361993,0,33149348677258,[(139, 6548107229595),(43, 1873380316900)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4142315622431,0,33136360239886,[(171, 12988437372),(143, 7857728675514),(47, 2248056380280)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,4140150882869,0,33121207062952,[(175, 15153176934),(159, 9167350121433),(63, 2622732443660)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1309621445919,0,10476971567352,[(159, 28981056180083),(95, 2622732443660)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 10476971567352),(191, 33121207062952),(127, 2997408507040)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,129,131,133,135,139,143,149,151,159,171,175,191,223]⟩
def initial : Sparse.Cells := [(29, 166, 256574934928499),(28, 51, -505342069433919),(27, 90, -2711942206994415),(26, 32, -1002932615683558),(25, 7, -227892931228182),(24, 42, -1610062350633906),(23, 15, -576338769767595),(22, 3, -115078650790269),(21, 18, -694727888690742),(20, 5, -194398888791805),(19, 8, -309477539582074),(18, 2, -77108929767160),(17, 3, -116963963388085),(16, 1, -38747214764175),(15, 25, -116310186919799),(14, 9, -136088670356439),(13, 16, -526424566537585),(12, 7, -237578225647450),(11, 2, -69981339218152),(10, 9, -359656818031365),(9, 4, -159395161338762),(8, 1, -39485743193125),(7, 5, -200359069972893),(6, 2, -80458310785504),(5, 3, -119944053978629),(4, 1, -39492237411811),(3, 2, -80471299222876),(2, 1, -38009742491681),(1, 1, -39496566890935),(0, 1, -38011907231243)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,5,[2,3,4]⟩,⟨127,4,[1,2,3]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07046

namespace NOTTKernel.R07046
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07046

namespace NOTTKernel.R07046
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07046

namespace NOTTKernel.R07046
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07046

namespace NOTTKernel.R07046
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07046

namespace NOTTKernel.R07046
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07046

namespace NOTTKernel.R07046
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07046
