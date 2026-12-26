import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,15,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090154006668,[],[[50000000000000000,7,6,7],[416833333333000000000,5,7,8],[22915833333335000000,32,8,200,1849,9245,3],[100171118520000000,1,0],[100171118520000000,1,1],[100171118520000000,1,2],[100171118520000000,1,3],[100171118520000000,1,4],[100171118520000000,1,5],[100171118520000000,1,6],[100171118520000000,1,7],[100171118520000000,1,8]]⟩
def wire : List Int := (([9,7,-40237505325836,19,0,0,0,4673320673335,0,0,1,1,0,4663303561483,0,1,0,10017111852,2,1,0,4663303561483,0,1,0,10017111852,3,2,1,4653286449631,0,2,2,20034223704,1,20034223704,5,2,1,4653286449631,0,1,1,20034223704,7,3,1,4643269337779] ++ [0,2,5,30051335556,3,30051335556,15,4,1,6292835559260,0,1,7,-6598264885924,31,5,1,6282818447408,0,1,15,50085559260,47,5,1,6282818447408,0,1,15,50085559260,63,6,1,6272801335556,0,2,47,60102671112,31,60102671112,95,6,1,30051335556,0,1,31,37516602671112]) ++ ([127,7,1,20034223704,0,2,95,70119782964,63,43769369782964,143,5,1,10449151780742,0,1,15,-20781581107410,159,6,1,10439134668890,0,2,143,60102671112,31,-24937897328892,175,6,1,10439134668890,0,2,143,60102671112,47,-24937897328892,191,7,1,10429117557038,0,3,175,70119782964,159,70119782964] ++ [63,-29094213550374,223,7,1,4186367557038,0,2,159,43769369782964,95,-29094213550374,255,8,1,4176350445186,0,3,223,80136894816,191,50022136894816,127,-33250529771856,511,9,1,0,0,1,255,37587154006674]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,511],19,511,-40237505325836,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4673320673335,0,35435270033342,[],[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] [⟨1,4663303561483,0,35425252921490,[(0, 10017111852)],[1,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,4663303561483,0,35425252921490,[(0, 10017111852)],[2,3,7,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] [⟨3,4653286449631,0,35405218697786,[(2, 20034223704),(1, 20034223704)],[3,7,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4653286449631,0,35405218697786,[(1, 20034223704)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4643269337779,0,35375167362230,[(5, 30051335556),(3, 30051335556)],[7,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6292835559260,0,41973432248154,[(7, -6598264885924)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6282818447408,0,41923346688894,[(15, 50085559260)],[31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,6282818447408,0,48166096688894,[(15, 50085559260)],[47,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6272801335556,0,48105994017782,[(47, 60102671112),(31, 60102671112)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,30051335556,0,4406744017782,[(31, 37516602671112)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,20034223704,0,4336624234818,[(95, 70119782964),(63, 43769369782964)],[127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,10449151780742,0,81496763355566,[(15, -20781581107410)],[143,159,175,191,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,10439134668890,0,81436660684454,[(143, 60102671112),(31, -24937897328892)],[159,191,223,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,10439134668890,0,87679410684454,[(143, 60102671112),(47, -24937897328892)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,10429117557038,0,87609290901490,[(175, 70119782964),(159, 70119782964),(63, -29094213550374)],[191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,4186367557038,0,37667290901490,[(159, 43769369782964),(95, -29094213550374)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,4176350445186,0,37587154006674,[(223, 80136894816),(191, 50022136894816),(127, -33250529771856)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨18,0,0,0,[(255, 37587154006674)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(18, 36, 351753529470252),(17, 36, -1001384014770012),(16, 9, -269775235745844),(15, 18, -1288680471491688),(14, 6, -417481875861678),(13, 6, -417481875861678),(12, 3, -202671745944174),(11, 9, -44793235745808),(10, 3, -27626937930828),(9, 6, -279992875861656),(8, 3, -140176745944164),(7, 3, -140176745944164),(6, 3, -140327002621944),(5, 3, -120532207964172),(4, 1, -40207453990280),(3, 2, -80414907980560),(2, 1, -40227488213984),(1, 1, -40227488213984),(0, 1, -40237505325836)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10620

namespace NOTTKernel.R10620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10620

namespace NOTTKernel.R10620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10620

namespace NOTTKernel.R10620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10620

namespace NOTTKernel.R10620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10620

namespace NOTTKernel.R10620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10620

namespace NOTTKernel.R10620
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,15,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10620
