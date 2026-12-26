import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025010504694,[],[[43100778183060000,7,5,6],[1661931783429000000000,5,6,8],[256977963574000,12,4,6],[43294421811950000,26,7,20000,163707],[145256199922600000000,26,8,20,177],[27789449660000000,1,0],[27789449660000000,1,1],[27789449660000000,1,2],[27789449660000000,1,3],[27789449660000000,1,4],[27789449660000000,1,5],[27789449660000000,1,6],[27789449660000000,1,7],[27789449660000000,1,8]]⟩
def wire : List Int := (([9,1,-31170439563487,22,0,0,0,3796022939384,0,0,1,1,1,3793243994418,0,1,0,2778944966,2,1,1,3793243994418,0,1,0,2778944966,3,2,1,3790465049452,0,2,2,5557889932,1,5557889932,5,2,1,3790465049452,0,1,1,5557889932,7,3,1,3787686104486] ++ [0,2,5,8336834898,3,8336834898,15,4,1,6518108784689,0,1,7,-10921690720812,23,4,1,3527929195946,0,1,7,1039027634160,31,5,1,6258351876149,0,2,23,-13652113401015,15,1298784542700,47,5,1,1133982179678,0,1,15,26920633025055,63,6,1,874225271138,0,2,47,1558541451240]) ++ ([31,32304759630066,79,5,1,7758522054745,0,1,15,-6202066350280,95,6,1,7498765146205,0,2,79,1558541451240,31,-7442479620336,111,6,1,2374395449734,0,2,79,32304759630066,47,-7442479620336,127,7,1,2114638541194,0,3,111,1818298359780,95,37688886235077,63,-8682892890392,159,6,1,5389684494944,0,1] ++ ([31,5212004287230,191,7,1,5557889933,0,2,159,37688886235077,63,6080671668435,223,7,1,6630097765000,0,2,159,-8682892890392,95,6080671668435,255,8,1,1245971159989,0,3,223,43073012840088,191,-9923306160448,127,6949339049640,367,7,1,1128424289745,0,1,111,8721798119923,383,8,1,868667381205,0,2] ++ [367,2078055268320,127,9967769279912,511,9,1,0,0,2,383,7818006430845,255,11213740439901])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511],22,511,-31170439563487,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3796022939384,0,24945263373167,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] [⟨1,3793243994418,0,24942484428201,[(0, 2778944966)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩]) (HAppend.hAppend [⟨2,3793243994418,0,24942484428201,[(0, 2778944966)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (HAppend.hAppend [⟨3,3790465049452,0,24936926538269,[(2, 5557889932),(1, 5557889932)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3790465049452,0,24936926538269,[(1, 5557889932)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3787686104486,0,24928589703371,[(5, 8336834898),(3, 8336834898)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6518108784689,0,35850280424183,[(7, -10921690720812)],[15,31,47,63,79,95,111,127,159,191,223,255,367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3527929195946,0,26023752176939,[(7, 1039027634160)],[23,31,63,95,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6258351876149,0,39675865577954,[(23, -13652113401015),(15, 1298784542700)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1133982179678,0,8929647399128,[(15, 26920633025055)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,874225271138,0,7371105947888,[(47, 1558541451240),(31, 32304759630066)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,7758522054745,0,50922619449154,[(15, -6202066350280)],[79,95,111,127,223,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,7498765146205,0,55474661945834,[(79, 1558541451240),(31, -7442479620336)],[95,127,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,2374395449734,0,18617859819088,[(79, 32304759630066),(47, -7442479620336)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2114638541194,0,17785775710757,[(111, 1818298359780),(95, 37688886235077),(63, -8682892890392)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,5389684494944,0,38979320514530,[(31, 5212004287230)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,5557889933,0,1290434279453,[(159, 37688886235077),(63, 6080671668435)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,6630097765000,0,54286753279989,[(159, -8682892890392),(95, 6080671668435)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,1245971159989,0,11213740439901,[(223, 43073012840088),(191, -9923306160448),(127, 6949339049640)],[255,511]⟩] (List.replicate 111 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1128424289745,0,9896061699165,[(111, 8721798119923)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,868667381205,0,7818006430845,[(367, 2078055268320),(127, 9967769279912)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 7818006430845),(255, 11213740439901)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,367,383]⟩
def initial : Sparse.Cells := [(21, 84, 226605558014196),(20, 30, -194464339249782),(19, 6, -63379410913965),(18, 54, -419012279416026),(17, 15, -658172251259796),(16, 15, -42090042878565),(15, 6, -222358545473667),(14, 24, -382779722663625),(13, 6, -115710199633503),(12, 9, -438442393459692),(11, 3, -144832568894349),(10, 9, -100590859831275),(9, 3, -45464470768344),(8, 6, -253630571197047),(7, 3, -90344214778593),(6, 3, -126226369843509),(5, 3, -93461297681073),(4, 1, -31162102728589),(3, 2, -62324205457178),(2, 1, -31167660618521),(1, 1, -31167660618521),(0, 1, -31170439563487)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,8,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07734

namespace NOTTKernel.R07734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07734

namespace NOTTKernel.R07734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07734

namespace NOTTKernel.R07734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07734

namespace NOTTKernel.R07734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07734

namespace NOTTKernel.R07734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07734

namespace NOTTKernel.R07734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07734
