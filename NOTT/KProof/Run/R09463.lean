import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,15,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10085446217926,[],[[50000000000000000,7,6,7],[2021722734389000000000,5,7,8],[29782772656110000000,32,8,100,997,9970,5],[94940242140000000,1,0],[94940242140000000,1,1],[94940242140000000,1,2],[94940242140000000,1,3],[94940242140000000,1,4],[94940242140000000,1,5],[94940242140000000,1,6],[94940242140000000,1,7],[94940242140000000,1,8]]⟩
def wire : List Int := (([9,7,-28571112294237,24,0,0,0,3063723483537,0,0,1,1,0,3054229459323,0,1,0,9494024214,2,1,0,3054229459323,0,1,0,9494024214,3,2,1,3044735435109,0,2,2,18988048428,1,18988048428,5,2,1,3044735435109,0,1,1,18988048428,7,3,1,3035241410895] ++ [0,2,5,28482072642,3,28482072642,11,3,1,3035241410895,0,1,3,28482072642,15,4,1,6290220121070,0,2,11,-13019914840700,7,-13019914840700,21,3,1,3035241410895,0,1,5,28482072642,23,4,1,3025747386681,0,2,21,37976096856,7,37976096856,31,5,1,6280726096856,0,2]) ++ ([23,-16274893550875,15,47470121070,47,5,1,6280726096856,0,1,15,47470121070,63,6,1,6271232072642,0,2,47,56964145284,31,56964145284,95,6,1,28482072642,0,1,31,37513464145284,127,7,1,18988048428,0,2,95,66458169498,63,43765708169498,143,5,1,7237280628078,0,1,15,-4735302535040] ++ ([159,6,1,7227786603864,0,2,143,56964145284,31,-5682363042048,175,6,1,7227786603864,0,2,143,56964145284,47,-5682363042048,191,7,1,7218292579650,0,3,175,66458169498,159,66458169498,63,-6629423549056,223,7,1,975542579650,0,2,159,43765708169498,95,-6629423549056,255,8,1,966048555436,0,3] ++ [223,75952193712,191,50017952193712,127,-7576484056064,431,7,1,6261738048428,0,1,175,6762339888052,447,8,1,6252244024214,0,2,431,75952193712,191,7728388443488,511,9,1,0,0,2,447,56270196217926,255,8694436998924])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511],24,511,-28571112294237,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3063723483537,0,22517921948907,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] [⟨1,3054229459323,0,22508427924693,[(0, 9494024214)],[1,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,3054229459323,0,22508427924693,[(0, 9494024214)],[2,3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨3,3044735435109,0,22489439876265,[(2, 18988048428),(1, 18988048428)],[3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3044735435109,0,22489439876265,[(1, 18988048428)],[5,7,15,21,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3035241410895,0,22460957803623,[(5, 28482072642),(3, 28482072642)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3035241410895,0,25725430538012,[(3, 28482072642)],[11,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6290220121070,0,38745345378712,[(11, -13019914840700),(7, -13019914840700)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,3035241410895,0,22460957803623,[(5, 28482072642)],[21,23,31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3025747386681,0,22422981706767,[(21, 37976096856),(7, 37976096856)],[23,31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6280726096856,0,38697875257642,[(23, -16274893550875),(15, 47470121070)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,6280726096856,0,44940625257642,[(15, 47470121070)],[47,63,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6271232072642,0,44883661112358,[(47, 56964145284),(31, 56964145284)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,28482072642,0,1184411112358,[(31, 37513464145284)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,18988048428,0,1117952942860,[(95, 66458169498),(63, 43765708169498)],[127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,7237280628078,0,52593061507418,[(15, -4735302535040)],[143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,7227786603864,0,52536097362134,[(143, 56964145284),(31, -5682363042048)],[159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,7227786603864,0,58778847362134,[(143, 56964145284),(47, -5682363042048)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,7218292579650,0,58712389192636,[(175, 66458169498),(159, 66458169498),(63, -6629423549056)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,975542579650,0,8770389192636,[(159, 43765708169498),(95, -6629423549056)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,966048555436,0,8694436998924,[(223, 75952193712),(191, 50017952193712),(127, -7576484056064)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 175 (default : Site)) (HAppend.hAppend [⟨21,6261738048428,0,56346148411638,[(175, 6762339888052)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,6252244024214,0,56270196217926,[(431, 75952193712),(191, 7728388443488)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 56270196217926),(255, 8694436998924)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(23, 132, 1221980991132306),(22, 48, -1924682018943070),(21, 10, -399283387569680),(20, 84, -284639116294688),(19, 23, -164401448046059),(18, 38, -1819836914163054),(17, 10, -466906786450200),(16, 14, -668640501030280),(15, 5, -231346827623465),(14, 23, -28570704612535),(13, 9, -48816049447247),(12, 14, -593072693063742),(11, 5, -207432964342915),(10, 9, -386437226754803),(9, 4, -113904688208388),(8, 1, -28514148148953),(7, 5, -207670314948265),(6, 2, -57028296297906),(5, 3, -85542444446859),(4, 1, -28542630221595),(3, 2, -57085260443190),(2, 1, -28561618270023),(1, 1, -28561618270023),(0, 1, -28571112294237)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨11,4,[]⟩,⟨15,3,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09463

namespace NOTTKernel.R09463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09463

namespace NOTTKernel.R09463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09463

namespace NOTTKernel.R09463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09463

namespace NOTTKernel.R09463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09463

namespace NOTTKernel.R09463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09463

namespace NOTTKernel.R09463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,15,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09463
