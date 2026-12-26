import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06105
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,13,175],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090908,[],[[124124393414000000,0,6,7],[75793338475700000,3,1,2,1],[251574458322000000000,5,3,6],[38746241113900000,7,6,7],[1937312055695000000000,5,7,8],[1937312055695000000,27,9418],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,6,-17612455464212,28,0,0,0,2098708951385,-11623872334170,0,1,1,0,2340182399606,-11623872334170,1,0,-241473448221,2,1,1,1260186751745,0,1,0,838522199640,3,2,1,1501660199966,0,2,2,-482946896442,1,1677044399280,5,2,1,3088014774262,-11623872334170,1,1,-1495664749312,7,3,1,2249492574622] ++ ([0,2,5,2515566598920,3,-2243497123968,9,2,1,1826932472861,-11623872334170,1,1,1026499853490,11,3,1,988410273221,0,2,9,2515566598920,3,1539749780235,13,3,1,5475114726098,-11623872334170,2,9,-10944546759711,5,-7161299855508,15,4,1,4636592526458,0,3,13,3354088798560,11,-14592729012948,7,-9548399807344,23,4] ++ [1,2239391564521,0,1,7,40404040404,31,5,1,4626491516357,0,2,23,-11935499759180,15,50505050505,39,4,1,2239391564521,0,1,7,40404040404,47,5,1,4626491516357,0,2,39,-11935499759180,15,50505050505,55,5,1,2229290554420,0,2,39,50505050505,23,50505050505,63,6,1,4616390506256])) ++ ([0,3,55,-14322599711016,47,60606060606,31,60606060606,95,6,1,30303030303,0,1,31,27577130916324,127,7,1,20202020202,0,2,95,70707070707,63,32173319402378,141,4,1,5465013715997,-11623872334170,1,13,1281647974544,143,5,1,4626491516357,0,2,141,4192610998200,15,1291748984645,159,6,1,4616390506256] ++ ([0,2,143,60606060606,31,1301849994746,175,6,1,4616390506256,0,2,143,60606060606,47,1301849994746,191,7,1,4606289496155,0,3,175,70707070707,159,70707070707,63,1311951004847,223,7,1,20202020202,0,2,159,32173319402378,95,70707070707,255,8,1,10101010101,0,3,223,80808080808,191,36769507888432] ++ [127,80808080808,431,7,1,4606289496155,0,1,175,70707070707,447,8,1,4596188486054,0,2,431,80808080808,191,80808080808,511,9,1,0,0,2,447,41365696374486,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,431,447,511],28,511,-17612455464212,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2098708951385,-11623872334170,14036537619202,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,2340182399606,-11623872334170,15358006715284,[(0, -241473448221)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] [⟨2,1260186751745,0,13198015419562,[(0, 838522199640)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend [⟨3,1501660199966,0,13680962316004,[(2, -482946896442),(1, 1677044399280)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3088014774262,-11623872334170,18440026038892,[(1, -1495664749312)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2249492574622,0,15924459439972,[(5, 2515566598920),(3, -2243497123968)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1826932472861,-11623872334170,15792897795225,[(1, 1026499853490)],[9,11,13,15,31,47,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,988410273221,0,13277331196305,[(9, 2515566598920),(3, 1539749780235)],[11,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5475114726098,-11623872334170,31224149007813,[(9, -10944546759711),(5, -7161299855508)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4636592526458,0,27870060209253,[(13, 3354088798560),(11, -14592729012948),(7, -9548399807344)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2239391564521,0,15884055399568,[(7, 40404040404)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,4626491516357,0,27819555158748,[(23, -11935499759180),(15, 50505050505)],[31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2239391564521,0,18072941913584,[(7, 40404040404)],[39,47,55,63,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4626491516357,0,32405642634701,[(39, -11935499759180),(15, 50505050505)],[47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2229290554420,0,18022436863079,[(39, 50505050505),(23, 50505050505)],[55,63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,4616390506256,0,32345036574095,[(55, -14322599711016),(47, 60606060606),(31, 60606060606)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,30303030303,0,242424242424,[(31, 27577130916324)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,20202020202,0,171717171717,[(95, 70707070707),(63, 32173319402378)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨18,5465013715997,-11623872334170,36598253632901,[(13, 1281647974544)],[141,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4626491516357,0,32405642634701,[(141, 4192610998200),(15, 1291748984645)],[143,159,175,191,223,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,4616390506256,0,32345036574095,[(143, 60606060606),(31, 1301849994746)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4616390506256,0,36931124050048,[(143, 60606060606),(47, 1301849994746)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4606289496155,0,36860416979341,[(175, 70707070707),(159, 70707070707),(63, 1311951004847)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,20202020202,0,171717171717,[(159, 32173319402378),(95, 70707070707)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,10101010101,0,90909090909,[(223, 80808080808),(191, 36769507888432),(127, 80808080808)],[255,511]⟩] (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨25,4606289496155,0,41446504455294,[(175, 70707070707)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,4596188486054,0,41365696374486,[(431, 80808080808),(191, 80808080808)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 41365696374486),(255, 90909090909)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(27, 232, 2291664463955702),(26, 91, -2404777618060928),(25, 21, -545463116733984),(24, 141, 919345530120235),(23, 32, 123362935592921),(22, 70, -1866668036680472),(21, 21, -546947965218831),(20, 21, -546947965218831),(19, 10, -252419351271570),(18, 2, -74967318055159),(17, 39, 83047705280178),(16, 11, -6106584415963),(15, 28, -812476431348220),(14, 6, -108964117424402),(13, 11, -309455024495527),(12, 3, -54633573863716),(11, 11, -309455024495527),(10, 3, -54633573863716),(9, 8, -219418991758311),(8, 2, -77530614004247),(7, 3, -44666127573720),(6, 1, -28451301393113),(5, 3, -54754785984928),(4, 1, -30973465995915),(3, 2, -33433764674167),(2, 1, -16773933264572),(1, 1, -29477801246603),(0, 1, -29236327798382)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨9,5,[]⟩,⟨11,1,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,9,[1]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06105

namespace NOTTKernel.R06105
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06105

namespace NOTTKernel.R06105
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06105

namespace NOTTKernel.R06105
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06105

namespace NOTTKernel.R06105
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06105

namespace NOTTKernel.R06105
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06105

namespace NOTTKernel.R06105
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,13,175],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06105
