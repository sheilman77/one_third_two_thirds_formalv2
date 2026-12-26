import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017161453056,[],[[306696222248400000,4,4,5],[34861605720820000,7,6,7],[344687720543400000,6,7],[21451816320000000,1,0],[21451816320000000,1,1],[21451816320000000,1,2],[21451816320000000,1,3],[21451816320000000,1,4],[21451816320000000,1,5],[21451816320000000,1,6],[21451816320000000,1,7]]⟩
def wire : List Int := (([8,7,-30481582502060,22,0,0,0,3464038658486,0,0,1,1,0,3461893476854,0,1,0,2145181632,2,1,0,3461893476854,0,1,0,2145181632,3,2,1,4646793085519,0,2,2,-2369799217330,1,-2369799217330,5,2,1,3459748295222,0,1,1,4290363264,7,3,1,4867922753684] ++ [0,2,5,-4224523375386,3,-663389004495,15,4,1,5089052421849,0,1,7,-884518672660,23,4,1,1575540499772,0,1,7,13169529015648,31,5,1,1796670167937,0,2,23,-1105648340825,15,16461911269560,47,5,1,7930594612905,0,1,15,-14207710955280,63,6,1,4638212358993,0,2,47,19754293523472]) ++ ([31,-17049253146336,111,6,1,3575803649001,0,1,47,26128745783424,127,7,1,283421395089,0,2,111,23046675777384,63,30483536747328,131,3,1,4363371690430,0,1,3,850264185267,135,4,1,4584501358595,0,2,131,-884518672660,7,1133685580356,143,5,1,4805631026760,0,2,135,-1105648340825,15,1417106975445] ++ ([151,5,1,1292119104683,0,2,135,16461911269560,23,1417106975445,159,6,1,1513248772848,0,3,151,-1326778008990,143,19754293523472,31,1700528370534,175,6,1,7647173217816,0,2,143,-17049253146336,47,1700528370534,191,7,1,4354790963904,0,3,175,23046675777384,159,-19890795337392,63,1983949765623,239,7,1,3292382253912] ++ [0,2,175,30483536747328,111,1983949765623,255,8,1,0,0,3,239,26339058031296,191,34838327711232,127,2267371160712])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255],22,255,-30481582502060,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3464038658486,0,23547447606037,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255]⟩] [⟨1,3461893476854,0,23545302424405,[(0, 2145181632)],[1,3,5,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3461893476854,0,24732347214702,[(0, 2145181632)],[2,3,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend [⟨3,4646793085519,0,27102146432032,[(2, -2369799217330),(1, -2369799217330)],[3,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3459748295222,0,23541012061141,[(1, 4290363264)],[5,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4867922753684,0,27765535436527,[(5, -4224523375386),(3, -663389004495)],[7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5089052421849,0,32163566031264,[(7, -884518672660)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1575540499772,0,14596006420879,[(7, 13169529015648)],[23,31,63,127,151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,1796670167937,0,15701654761704,[(23, -1105648340825),(15, 16461911269560)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,7930594612905,0,51442792721520,[(15, -14207710955280)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,4638212358993,0,32750907908040,[(47, 19754293523472),(31, -17049253146336)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,3575803649001,0,25314046938096,[(47, 26128745783424)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,283421395089,0,2267371160712,[(111, 23046675777384),(63, 30483536747328)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,4363371690430,0,29198146961750,[(3, 850264185267)],[131,135,143,151,159,175,191,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4584501358595,0,30082665634410,[(131, -884518672660),(7, 1133685580356)],[135,143,151,159,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4805631026760,0,34701825897312,[(135, -1105648340825),(15, 1417106975445)],[143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1292119104683,0,13620754364850,[(135, 16461911269560),(23, 1417106975445)],[151,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1513248772848,0,14947532373840,[(151, -1326778008990),(143, 19754293523472),(31, 1700528370534)],[159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,7647173217816,0,56822594778624,[(143, -17049253146336),(47, 1700528370534)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4354790963904,0,34838327711232,[(175, 23046675777384),(159, -19890795337392),(63, 1983949765623)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨20,3292382253912,0,26339058031296,[(175, 30483536747328),(111, 1983949765623)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 26339058031296),(191, 34838327711232),(127, 2267371160712)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239]⟩
def initial : Sparse.Cells := [(21, 68, 150871968637752),(20, 14, -275384914732205),(19, 42, -1397224360348556),(18, 11, -548040295299078),(17, 22, -372395277441266),(16, 8, -139746303822267),(15, 8, -269746244939116),(14, 5, -164090846726290),(13, 2, -63997944704982),(12, 12, -35683786519919),(11, 3, -68615372950604),(10, 9, -310560271627419),(9, 3, -147001610300876),(8, 6, -120526023018943),(7, 3, -62216334370112),(6, 3, -104378477435036),(5, 3, -101724921417056),(4, 1, -30475146957164),(3, 2, -65698473075516),(2, 1, -30479437320428),(1, 1, -30479437320428),(0, 1, -30481582502060)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,2,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,2,[1]⟩,⟨131,3,[]⟩,⟨135,2,[]⟩,⟨143,0,[]⟩,⟨151,2,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10406

namespace NOTTKernel.R10406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10406

namespace NOTTKernel.R10406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10406

namespace NOTTKernel.R10406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10406

namespace NOTTKernel.R10406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10406

namespace NOTTKernel.R10406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10406

namespace NOTTKernel.R10406
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10406
