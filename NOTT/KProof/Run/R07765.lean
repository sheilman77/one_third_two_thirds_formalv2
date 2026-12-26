import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004407389316,[],[[408663004886400000,0,6,7],[27249820843570000,7,7,8],[159419393338950000000,26,8,20,177],[4897099240000000,1,0],[4897099240000000,1,1],[4897099240000000,1,2],[4897099240000000,1,3],[4897099240000000,1,4],[4897099240000000,1,5],[4897099240000000,1,6],[4897099240000000,1,7],[4897099240000000,1,8]]⟩
def wire : List Int := (([9,1,-28701144292951,23,0,0,0,3192795256094,0,0,1,1,1,3192305546170,0,1,0,489709924,2,1,1,3192305546170,0,1,0,489709924,3,2,1,3191815836246,0,2,2,979419848,1,979419848,5,2,1,3191815836246,0,1,1,979419848,7,3,1,3191326126322] ++ [0,2,5,1469129772,3,1469129772,15,4,1,3190836416398,0,1,7,1958839696,23,4,1,3190836416398,0,1,7,1958839696,31,5,1,3867641003541,0,2,23,-3384022935715,15,-3384022935715,47,5,1,3190346706474,0,1,15,2448549620,63,6,1,3867151293617,0,2,47,-4060827522858]) ++ ([31,2938259544,79,5,1,3190346706474,0,1,15,2448549620,95,6,1,3867151293617,0,2,79,-4060827522858,31,2938259544,111,6,1,3189856996550,0,2,79,2938259544,47,2938259544,127,7,1,3866661583693,0,3,111,-4737632110001,95,3427969468,63,3427969468,191,7,1,464385202270,0,1] ++ ([63,27905992688293,255,8,1,463895492346,0,2,191,3917679392,127,27222128730776,287,6,1,3403745511195,0,1,31,2783372954076,319,7,1,3403255801271,0,2,287,3427969468,63,3247268446422,351,7,1,3403255801271,0,2,287,3427969468,95,3247268446422,383,8,1,3402766091347,0,3,351,3917679392] ++ [319,3917679392,127,3711163938768,447,8,1,489709924,0,2,319,31308758779640,191,3711163938768,511,9,1,0,0,3,447,4407389316,383,30624894822123,255,4175059431114])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511],23,511,-28701144292951,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3192795256094,0,26669839960293,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] [⟨1,3192305546170,0,26669350250369,[(0, 489709924)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,3192305546170,0,26669350250369,[(0, 489709924)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,3191815836246,0,26668370830521,[(2, 979419848),(1, 979419848)],[3,7,15,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3191815836246,0,26668370830521,[(1, 979419848)],[5,7,15,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3191326126322,0,26666901700749,[(5, 1469129772),(3, 1469129772)],[7,15,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3190836416398,0,26664942861053,[(7, 1958839696)],[15,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3190836416398,0,28019531455187,[(7, 1958839696)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3867641003541,0,31403554390902,[(23, -3384022935715),(15, -3384022935715)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3190346706474,0,26662494311433,[(15, 2448549620)],[47,63,111,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3867151293617,0,31400616131358,[(47, -4060827522858),(31, 2938259544)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,3190346706474,0,26662494311433,[(15, 2448549620)],[79,95,111,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3867151293617,0,31400616131358,[(79, -4060827522858),(31, 2938259544)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,3189856996550,0,26659556051889,[(79, 2938259544),(47, 2938259544)],[111,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,3866661583693,0,31397188161890,[(111, -4737632110001),(95, 3427969468),(63, 3427969468)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,464385202270,0,3715571328084,[(63, 27905992688293)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,463895492346,0,4175059431114,[(191, 3917679392),(127, 27222128730776)],[255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3403745511195,0,30632240470983,[(31, 2783372954076)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,3403255801271,0,30628812501515,[(287, 3427969468),(63, 3247268446422)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,3403255801271,0,30628812501515,[(287, 3427969468),(95, 3247268446422)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,3402766091347,0,30624894822123,[(351, 3917679392),(319, 3917679392),(127, 3711163938768)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,489709924,0,4407389316,[(319, 31308758779640),(191, 3711163938768)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 4407389316),(383, 30624894822123),(255, 4175059431114)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(22, 111, 82343069895657),(21, 24, 26194652680377),(20, 54, -1567306063920216),(19, 15, -437263268937633),(18, 15, -437263268937633),(17, 6, -175781383052100),(16, 33, -168172577829492),(15, 9, -39573935525502),(14, 24, -781964990957142),(13, 6, -172145162307282),(12, 9, -290727869720139),(11, 3, -86081395932273),(10, 9, -290727869720139),(9, 3, -86081395932273),(8, 6, -192481620776556),(7, 3, -86088741581133),(6, 3, -86088741581133),(5, 3, -86094618100221),(4, 1, -28699675163179),(3, 2, -57399350326358),(2, 1, -28700654583027),(1, 1, -28700654583027),(0, 1, -28701144292951)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07765

namespace NOTTKernel.R07765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07765

namespace NOTTKernel.R07765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07765

namespace NOTTKernel.R07765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07765

namespace NOTTKernel.R07765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07765

namespace NOTTKernel.R07765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07765

namespace NOTTKernel.R07765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07765
