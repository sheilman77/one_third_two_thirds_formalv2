import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,2,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038100253331,[],[[28499106552400000,4,1,2],[416242052843200000,4,4,5],[848052893226000,12,3,5],[235226775640900000000,25,6,20,157],[54428933330000000,1,0],[54428933330000000,1,1],[54428933330000000,1,2],[54428933330000000,1,3],[54428933330000000,1,4],[54428933330000000,1,5],[54428933330000000,1,6]]⟩
def wire : List Int := (([7,4,-34247969796528,23,0,0,0,4763383115716,0,0,1,1,1,4778687571954,0,1,0,-15304456238,2,1,1,4755226021759,0,1,0,8157093957,3,2,1,4770530477997,0,2,2,-30608912476,1,16314187914,5,2,1,5340512609045,0,1,1,-1123650074182,7,3,1,5332355515088] ++ [0,2,5,24471281871,3,-1685475111273,9,2,1,3925191785395,0,1,1,1706991573118,11,3,1,3917034691438,0,2,9,24471281871,3,2560487359677,13,3,1,4487016822486,0,2,9,-1685475111273,5,2560487359677,15,4,1,4478859728529,0,3,13,32628375828,11,-2247300148364,7,3413983146236,21,3]) ++ ([1,869624972811,0,1,5,13412662908702,23,4,1,861467878854,0,2,21,32628375828,7,17883550544936,29,4,1,16129186252,0,2,21,3413983146236,13,17883550544936,31,5,1,7972092295,0,3,29,40785469785,23,4267478932795,15,22354438181170,34,2,1,9457232335615,0,1,2,-9404012627712,35,3] ++ ([1,9472536791853,0,2,34,-45913368714,3,-14106018941568,39,4,1,10034361828944,0,2,35,-2247300148364,7,-18808025255424,43,4,1,8619041005294,0,2,35,3413983146236,11,-18808025255424,47,5,1,9180866042385,0,3,43,-2809125185455,39,4267478932795,15,-23510031569280,55,5,1,5563474192710,0,2,39,22354438181170] ++ [23,-23510031569280,63,6,1,4709978406151,0,3,55,5120974719354,47,26825325817404,31,-28212037883136,111,6,1,4470887636234,0,1,47,28259870436906,127,7,1,0,0,2,111,31296213453638,63,32969848843057])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,111,127],23,127,-34247969796528,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4763383115716,0,20486287954224,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,111,127]⟩] [⟨1,4778687571954,0,20501592410462,[(0, -15304456238)],[1,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,111,127]⟩]) (HAppend.hAppend [⟨2,4755226021759,0,25192756413903,[(0, 8157093957)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,111,127]⟩] (HAppend.hAppend [⟨3,4770530477997,0,25223365326379,[(2, -30608912476),(1, 16314187914)],[3,7,11,15,23,31,35,39,43,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5340512609045,0,21625242484644,[(1, -1123650074182)],[5,7,13,15,21,23,29,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5332355515088,0,26908840437652,[(5, 24471281871),(3, -1685475111273)],[7,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3925191785395,0,20996671863369,[(1, 1706991573118)],[9,11,13,15,29,31,43,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3917034691438,0,24864948992727,[(9, 24471281871),(3, 2560487359677)],[11,15,31,43,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4487016822486,0,22682146974642,[(9, -1685475111273),(5, 2560487359677)],[13,15,29,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4478859728529,0,27112249141091,[(13, 32628375828),(11, -2247300148364),(7, 3413983146236)],[15,31,47,63,111,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,869624972811,0,8212579575942,[(5, 13412662908702)],[21,23,29,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,861467878854,0,9025289892716,[(21, 32628375828),(7, 17883550544936)],[23,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,16129186252,0,4798596429706,[(21, 3413983146236),(13, 17883550544936)],[29,31,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,7972092295,0,4757810959921,[(29, 40785469785),(23, 4267478932795),(15, 22354438181170)],[31,63,127]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,9457232335615,0,58152048226503,[(2, -9404012627712)],[34,35,39,43,47,55,63,111,127]⟩] [⟨15,9472536791853,0,58197961595217,[(34, -45913368714),(3, -14106018941568)],[35,39,43,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,10034361828944,0,60445261743581,[(35, -2247300148364),(7, -18808025255424)],[39,47,55,63,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,8619041005294,0,56746958705089,[(35, 3413983146236),(11, -18808025255424)],[43,47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,9180866042385,0,59556083890544,[(43, -2809125185455),(39, 4267478932795),(15, -23510031569280)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5563474192710,0,38090823562411,[(39, 22354438181170),(23, -23510031569280)],[55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4709978406151,0,32969848843057,[(55, 5120974719354),(47, 26825325817404),(31, -28212037883136)],[63,127]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨21,4470887636234,0,31296213453638,[(47, 28259870436906)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 31296213453638),(63, 32969848843057)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,111]⟩
def initial : Sparse.Cells := [(22, 65, 218197245536944),(21, 20, -474180036019680),(20, 45, -1417190185453701),(19, 10, -346291182966150),(18, 20, -1039377444757800),(17, 6, -282529502947918),(16, 6, -310835919420918),(15, 3, -140419158262032),(14, 1, -43643825330283),(13, 15, -196057253024331),(12, 3, -49861371940330),(11, 4, -75541766355132),(10, 1, -21974261418246),(9, 8, -266681892318764),(8, 2, -67068194758192),(7, 3, -95928218358322),(6, 1, -32556282679648),(5, 3, -107250784947522),(4, 1, -35386924326948),(3, 2, -68517381679899),(2, 1, -34239812702571),(1, 1, -34263274252766),(0, 1, -34247969796528)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,78,[]⟩,⟨2,9,[]⟩]
def batchB002 : List Choice := [⟨3,8,[]⟩,⟨5,46,[]⟩,⟨7,6,[]⟩,⟨9,22,[]⟩,⟨11,3,[]⟩]
def batchB007 : List Choice := [⟨13,12,[]⟩,⟨15,2,[]⟩,⟨21,20,[]⟩,⟨23,4,[]⟩,⟨29,4,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R00747

namespace NOTTKernel.R00747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00747

namespace NOTTKernel.R00747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00747

namespace NOTTKernel.R00747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00747

namespace NOTTKernel.R00747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00747

namespace NOTTKernel.R00747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00747

namespace NOTTKernel.R00747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00747

namespace NOTTKernel.R00747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R00747

namespace NOTTKernel.R00747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,2,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00747
