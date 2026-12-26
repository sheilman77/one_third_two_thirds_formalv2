import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,111],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035494124936,[],[[4687120886002000,12,4,6],[265643955699900000000,25,7,20,173],[44367656170000000,1,0],[44367656170000000,1,1],[44367656170000000,1,2],[44367656170000000,1,3],[44367656170000000,1,4],[44367656170000000,1,5],[44367656170000000,1,6],[44367656170000000,1,7]]⟩
def wire : List Int := (([8,4,-39768354757205,23,0,0,0,5348373238934,0,0,1,1,1,5343936473317,0,1,0,4436765617,2,1,1,5343936473317,0,1,0,4436765617,3,2,1,5339499707700,0,2,2,8873531234,1,8873531234,5,2,1,5339499707700,0,1,1,8873531234,7,3,1,5335062942083] ++ [0,2,5,13310296851,3,13310296851,9,2,1,5339499707700,0,1,1,8873531234,11,3,1,5335062942083,0,2,9,13310296851,3,13310296851,13,3,1,5335062942083,0,2,9,13310296851,5,13310296851,15,4,1,5330626176466,0,3,13,17747062468,11,17747062468,7,17747062468,23,4]) ++ ([1,643505290464,0,1,7,18766230606476,31,5,1,639068524847,0,2,23,22183828085,15,23457788258095,39,4,1,5330626176466,0,1,7,17747062468,47,5,1,5326189410849,0,2,39,22183828085,15,22183828085,55,5,1,639068524847,0,2,39,23457788258095,23,22183828085,63,6,1,634631759230] ++ ([0,3,55,26620593702,47,28149345909714,31,26620593702,77,4,1,10017747062468,0,1,13,-18730736481540,79,5,1,10013310296851,0,2,77,22183828085,15,-23413420601925,95,6,1,5321752645232,0,2,79,28149345909714,31,-28096104722310,111,6,1,10008873531234,0,2,79,26620593702,47,-28096104722310,127,7] ++ [1,5317315879615,0,3,111,32840903561333,95,31057359319,63,-32778788842695,239,7,1,4691557651619,0,1,111,37221211157305,255,8,1,0,0,2,239,37532461212952,127,42538527036920])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255],23,255,-39768354757205,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5348373238934,0,28601393816190,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩] [⟨1,5343936473317,0,28596957050573,[(0, 4436765617)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,5343936473317,0,28596957050573,[(0, 4436765617)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,5339499707700,0,28588083519339,[(2, 8873531234),(1, 8873531234)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5339499707700,0,28588083519339,[(1, 8873531234)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5335062942083,0,28574773222488,[(5, 13310296851),(3, 13310296851)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5339499707700,0,33275204405341,[(1, 8873531234)],[9,11,13,15,31,47,63,77,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5335062942083,0,33261894108490,[(9, 13310296851),(3, 13310296851)],[11,15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5335062942083,0,33261894108490,[(9, 13310296851),(5, 13310296851)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5330626176466,0,33244147046022,[(13, 17747062468),(11, 17747062468),(7, 17747062468)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,643505290464,0,9808542616012,[(7, 18766230606476)],[23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,639068524847,0,9786358787927,[(23, 22183828085),(15, 23457788258095)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5330626176466,0,33244147046022,[(7, 17747062468)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5326189410849,0,37909084103939,[(39, 22183828085),(15, 22183828085)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,639068524847,0,9786358787927,[(39, 23457788258095),(23, 22183828085)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,634631759230,0,9759738194225,[(55, 26620593702),(47, 28149345909714),(31, 26620593702)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,10017747062468,0,70741114134038,[(13, -18730736481540)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,10013310296851,0,70718930305953,[(77, 22183828085),(15, -23413420601925)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5321752645232,0,42569584396239,[(79, 28149345909714),(31, -28096104722310)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,10008873531234,0,74753672370257,[(79, 26620593702),(47, -28096104722310)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,5317315879615,0,42538527036920,[(111, 32840903561333),(95, 31057359319),(63, -32778788842695)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨21,4691557651619,0,37532461212952,[(111, 37221211157305)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 37532461212952),(127, 42538527036920)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(22, 91, 311182204976291),(21, 21, -585865182965031),(20, 70, -2868831190115070),(19, 21, -1367510617268436),(18, 21, -842553078036212),(17, 10, -621999835257596),(16, 2, -116944941290086),(15, 28, -431272586548654),(14, 6, -111658555715646),(13, 11, -436719836002450),(12, 3, -119171961303105),(11, 11, -192989549930346),(10, 3, -62926510671081),(9, 8, -317791896808280),(8, 2, -79483468327006),(7, 3, -119225202490509),(6, 1, -39755044460354),(5, 3, -119225202490509),(4, 1, -39755044460354),(3, 2, -79510088920708),(2, 1, -39763917991588),(1, 1, -39763917991588),(0, 1, -39768354757205)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,27,[]⟩,⟨2,23,[]⟩,⟨3,22,[]⟩]
def batchB003 : List Choice := [⟨5,22,[]⟩,⟨7,20,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB009 : List Choice := [⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R01077

namespace NOTTKernel.R01077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01077

namespace NOTTKernel.R01077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01077

namespace NOTTKernel.R01077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01077

namespace NOTTKernel.R01077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01077

namespace NOTTKernel.R01077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01077

namespace NOTTKernel.R01077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01077

namespace NOTTKernel.R01077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB009))
end NOTTKernel.R01077

namespace NOTTKernel.R01077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,111],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01077
