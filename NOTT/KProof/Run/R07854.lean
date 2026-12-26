import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,127,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090908,[],[[64093442199700000,0,7,8],[46795327890010000,8,7,8],[233976639450050000000,25,8,20,189],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,1,-32575214371148,22,0,0,0,4770441879910,0,0,1,1,1,4760340869809,0,1,0,10101010101,2,1,1,4760340869809,0,1,0,10101010101,3,2,1,4750239859708,0,2,2,20202020202,1,20202020202,5,2,1,4750239859708,0,1,1,20202020202,7,3,1,4740138849607] ++ [0,2,5,30303030303,3,30303030303,15,4,1,4730037839506,0,1,7,40404040404,23,4,1,4730037839506,0,1,7,40404040404,31,5,1,4719936829405,0,2,23,50505050505,15,50505050505,47,5,1,4719936829405,0,1,15,50505050505,63,6,1,4709835819304,0,2,47,60606060606]) ++ ([31,60606060606,127,7,1,4699734809203,0,1,63,70707070707,255,8,1,10101010101,0,1,127,37517070392816,259,3,1,4740138849607,0,1,3,671237452300,263,4,1,4730037839506,0,2,259,40404040404,7,681338462401,271,5,1,4719936829405,0,2,263,50505050505,15,691439472502,279,5] ++ ([1,4719936829405,0,2,263,50505050505,23,691439472502,287,6,1,4709835819304,0,3,279,60606060606,271,60606060606,31,701540482603,303,6,1,4709835819304,0,2,271,60606060606,47,701540482603,319,7,1,4699734809203,0,3,303,70707070707,287,70707070707,63,711641492704,383,8,1,4689633799102,0,2] ++ [319,80808080808,127,721742502805,511,9,1,0,0,2,383,42206704191918,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,255,259,263,271,279,287,303,319,383,511],22,511,-32575214371148,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4770441879910,0,37890807766553,[],[0,1,2,3,5,7,15,23,31,47,63,127,255,259,263,271,279,287,303,319,383,511]⟩] [⟨1,4760340869809,0,37880706756452,[(0, 10101010101)],[1,3,5,7,15,23,31,47,63,127,255,259,263,271,279,287,303,319,383,511]⟩]) (HAppend.hAppend [⟨2,4760340869809,0,37880706756452,[(0, 10101010101)],[2,3,7,15,23,31,47,63,127,255,259,263,271,279,287,303,319,383,511]⟩] (HAppend.hAppend [⟨3,4750239859708,0,37860504736250,[(2, 20202020202),(1, 20202020202)],[3,7,15,23,31,47,63,127,255,259,263,271,279,287,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4750239859708,0,37860504736250,[(1, 20202020202)],[5,7,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4740138849607,0,37830201705947,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4730037839506,0,37789797665543,[(7, 40404040404)],[15,31,47,63,127,255,271,287,303,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4730037839506,0,37789797665543,[(7, 40404040404)],[23,31,63,127,255,279,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4719936829405,0,37739292615038,[(23, 50505050505),(15, 50505050505)],[31,63,127,255,287,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4719936829405,0,37739292615038,[(15, 50505050505)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,4709835819304,0,37678686554432,[(47, 60606060606),(31, 60606060606)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,4699734809203,0,37607979483725,[(63, 70707070707)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,10101010101,0,90909090909,[(127, 37517070392816)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,4740138849607,0,42509734494948,[(3, 671237452300)],[259,263,271,279,287,303,319,383,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4730037839506,0,42469330454544,[(259, 40404040404),(7, 681338462401)],[263,271,279,287,303,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4719936829405,0,42418825404039,[(263, 50505050505),(15, 691439472502)],[271,287,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4719936829405,0,42418825404039,[(263, 50505050505),(23, 691439472502)],[279,287,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,4709835819304,0,42358219343433,[(279, 60606060606),(271, 60606060606),(31, 701540482603)],[287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,4709835819304,0,42358219343433,[(271, 60606060606),(47, 701540482603)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4699734809203,0,42287512272726,[(303, 70707070707),(287, 70707070707),(63, 711641492704)],[319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,4689633799102,0,42206704191918,[(319, 80808080808),(127, 721742502805)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 42206704191918),(255, 90909090909)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,255,259,263,271,279,287,303,319,383]⟩
def initial : Sparse.Cells := [(21, 60, 590279431485198),(20, 51, -1610102822861265),(19, 42, -1329360969985566),(18, 11, -348943746107330),(17, 22, -697887492214660),(16, 8, -254262118381088),(15, 8, -254262118381088),(14, 5, -159166349240705),(13, 2, -63747347777090),(12, 9, 47022158740464),(11, 9, -290631474794880),(10, 9, -291267838431243),(9, 3, -97271097658899),(8, 6, -194542195317798),(7, 3, -97422612810414),(6, 3, -97422612810414),(5, 3, -97543824931626),(4, 1, -32544911340845),(3, 2, -65089822681690),(2, 1, -32565113361047),(1, 1, -32565113361047),(0, 1, -32575214371148)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07854

namespace NOTTKernel.R07854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07854

namespace NOTTKernel.R07854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07854

namespace NOTTKernel.R07854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07854

namespace NOTTKernel.R07854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07854

namespace NOTTKernel.R07854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07854

namespace NOTTKernel.R07854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,127,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07854
