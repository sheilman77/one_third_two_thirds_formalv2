import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,63,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043664539058,[],[[19116383146000000,3,6,7,6],[47998705848440000,7,7,8],[25044827918475000000,32,8,200,1849,9245,3],[48516154510000000,1,0],[48516154510000000,1,1],[48516154510000000,1,2],[48516154510000000,1,3],[48516154510000000,1,4],[48516154510000000,1,5],[48516154510000000,1,6],[48516154510000000,1,7],[48516154510000000,1,8]]⟩
def wire : List Int := (([9,7,-42902472380760,22,0,0,0,5052630122752,0,0,1,1,0,5047778507301,0,1,0,4851615451,2,1,0,5047778507301,0,1,0,4851615451,3,2,1,5042926891850,0,2,2,9703230902,1,9703230902,5,2,1,5042926891850,0,1,1,9703230902,7,3,1,5038075276399] ++ [0,2,5,14554846353,3,14554846353,15,4,1,6244009731137,0,1,7,-4823737818952,31,5,1,6239158115686,0,1,15,24258077255,63,6,1,6234306500235,0,1,31,29109692706,79,5,1,6030216047901,0,1,15,1068968416180,95,6,1,6025364432450,0,2,79,29109692706,31,1282762099416]) ++ ([127,7,1,6020512816999,0,2,95,33961308157,63,1496555782652,191,7,1,427740297538,0,1,63,40645963418879,255,8,1,213946614302,0,2,191,1710349465888,127,46452529621576,271,5,1,6030063116835,0,1,15,1069733071510,287,6,1,6025211501384,0,2,271,29109692706,31,1283679685812,319,7] ++ ([1,6020359885933,0,2,287,33961308157,63,1497626300114,335,6,1,5816269433599,0,2,271,1282762099416,79,1283679685812,351,7,1,5811417818148,0,3,335,33961308157,287,1496555782652,95,1497626300114,383,8,1,5806566202697,0,3,351,38812923608,319,1710349465888,127,1711572914416,447,8,1,213793683236,0,2] ++ [319,46452529621576,191,1711572914416,511,9,1,0,0,3,447,1924143149124,383,52259095824273,255,1925519528718])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511],22,511,-42902472380760,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5052630122752,0,39540419126134,[],[0,1,2,3,5,7,15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩] [⟨1,5047778507301,0,39535567510683,[(0, 4851615451)],[1,3,5,7,15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5047778507301,0,39535567510683,[(0, 4851615451)],[2,3,7,15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend [⟨3,5042926891850,0,39525864279781,[(2, 9703230902),(1, 9703230902)],[3,7,15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5042926891850,0,39525864279781,[(1, 9703230902)],[5,7,15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5038075276399,0,39511309433428,[(5, 14554846353),(3, 14554846353)],[7,15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6244009731137,0,44335047252380,[(7, -4823737818952)],[15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6239158115686,0,44310789175125,[(15, 24258077255)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,6234306500235,0,44281679482419,[(31, 29109692706)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6030216047901,0,48441120151157,[(15, 1068968416180)],[79,95,127,255,335,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,6025364432450,0,48412010458451,[(79, 29109692706),(31, 1282762099416)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,6020512816999,0,48378049150294,[(95, 33961308157),(63, 1496555782652)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,427740297538,0,3635716063540,[(63, 40645963418879)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨13,213946614302,0,1925519528718,[(191, 1710349465888),(127, 46452529621576)],[255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6030063116835,0,48439743771563,[(15, 1069733071510)],[271,287,319,335,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,6025211501384,0,48410634078857,[(271, 29109692706),(31, 1283679685812)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6020359885933,0,48376672770700,[(287, 33961308157),(63, 1497626300114)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,5816269433599,0,52331870056038,[(271, 1282762099416),(79, 1283679685812)],[335,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,5811417818148,0,52297908747881,[(335, 33961308157),(287, 1496555782652),(95, 1497626300114)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5806566202697,0,52259095824273,[(351, 38812923608),(319, 1710349465888),(127, 1711572914416)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,213793683236,0,1924143149124,[(319, 46452529621576),(191, 1711572914416)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 1924143149124),(383, 52259095824273),(255, 1925519528718)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,79,95,127,191,255,271,287,319,335,351,383,447]⟩
def initial : Sparse.Cells := [(21, 60, 282812369509320),(20, 12, -14982635539104),(19, 36, -1614733832597256),(18, 18, -811827882523296),(17, 6, -272067173223282),(16, 9, -417196812922038),(15, 6, -278962261460187),(14, 3, -139882102306488),(13, 12, -14994564162252),(12, 3, -20993307954498),(11, 9, -417205071199602),(10, 6, -278967308185365),(9, 3, -139884396272478),(8, 3, -142931198211135),(7, 3, -143018527289253),(6, 3, -143091301521018),(5, 3, -128620088064162),(4, 1, -42887917534407),(3, 2, -85775835068814),(2, 1, -42897620765309),(1, 1, -42897620765309),(0, 1, -42902472380760)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,2,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,20,[1,2,3,4,5,11,13,15,17]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10700

namespace NOTTKernel.R10700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10700

namespace NOTTKernel.R10700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10700

namespace NOTTKernel.R10700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10700

namespace NOTTKernel.R10700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10700

namespace NOTTKernel.R10700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10700

namespace NOTTKernel.R10700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,63,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10700
