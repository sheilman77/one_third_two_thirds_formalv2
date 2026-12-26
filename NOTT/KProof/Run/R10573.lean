import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,31,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013184523144,[],[[14529196482350000,7,5,6],[170918368793900000,4,6,7],[25408433558370000,7,7,8],[1376921006982000,13,4,7,8],[14600661505035000000,32,8,200,1849,9245,3],[14649470160000000,1,0],[14649470160000000,1,1],[14649470160000000,1,2],[14649470160000000,1,3],[14649470160000000,1,4],[14649470160000000,1,5],[14649470160000000,1,6],[14649470160000000,1,7],[14649470160000000,1,8]]⟩
def wire : List Int := (([9,7,-21450625400906,30,0,0,0,2933316824148,0,0,1,1,0,2931851877132,0,1,0,1464947016,2,1,0,2931851877132,0,1,0,1464947016,3,2,1,2930386930116,0,2,2,2929894032,1,2929894032,5,2,1,2930386930116,0,1,1,2929894032,7,3,1,2928921983100] ++ ([0,2,5,4394841048,3,4394841048,15,4,1,4044535403229,0,1,7,-4462453680516,31,5,1,2790578021713,0,1,15,6269786907580,47,5,1,2229027629410,0,1,15,9077538869095,63,6,1,975070247894,0,2,47,7523744289096,31,10893046642914,79,5,1,3662377844028,0,1,15,1910787796005] ++ [95,6,1,2408420462512,0,2,79,7523744289096,31,2292945355206,111,6,1,1846870070209,0,2,79,10893046642914,47,2292945355206,127,7,1,592912688693,0,3,111,8777701670612,95,12708554416733,63,2675102914407,159,6,1,2578419225206,0,1,31,1272952779042,191,7,1,762911451387,0,2,159,12708554416733])) ++ (([63,1485111575549,223,7,1,2196261666005,0,2,159,2675102914407,95,1485111575549,255,8,1,380753892186,0,3,223,14524062190552,191,3057260473608,127,1697270372056,271,5,1,3663781511043,0,1,15,1903769460930,287,6,1,2409824129527,0,2,271,7523744289096,31,2284523353116,303,6,1,1848273737224,0,2] ++ [271,10893046642914,47,2284523353116,319,7,1,594316355708,0,3,303,8777701670612,287,12708554416733,63,2665277245302,335,6,1,3281623951842,0,2,271,2292945355206,79,2284523353116,351,7,1,2027666570326,0,3,335,8777701670612,287,2675102914407,95,2665277245302,367,7,1,1466116178023,0,3,335,12708554416733,303,2675102914407]) ++ ([111,2665277245302,383,8,1,212158796507,0,4,367,10031659052128,351,14524062190552,319,3057260473608,127,3046031137488,415,7,1,2197665333020,0,2,287,1485111575549,159,2665277245302,447,8,1,382157559201,0,3,415,14524062190552,319,1697270372056,191,3046031137488,479,8,1,1815507773819,0,3,415,3057260473608,351,1697270372056] ++ [223,3046031137488,511,9,1,0,0,4,479,16339569964371,447,3439418032809,383,1909429168563,255,3426785029674])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511],30,511,-21450625400906,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2933316824148,0,19778182380229,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2931851877132,0,19776717433213,[(0, 1464947016)],[1,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] [⟨2,2931851877132,0,19776717433213,[(0, 1464947016)],[2,3,7,15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2930386930116,0,19773787539181,[(2, 2929894032),(1, 2929894032)],[3,7,15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2930386930116,0,19773787539181,[(1, 2929894032)],[5,7,15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2928921983100,0,19769392698133,[(5, 4394841048),(3, 4394841048)],[7,15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4044535403229,0,24231846378649,[(7, -4462453680516)],[15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,2790578021713,0,18523609863372,[(15, 6269786907580)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,2229027629410,0,15154307509554,[(15, 9077538869095)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,975070247894,0,7630563220458,[(47, 7523744289096),(31, 10893046642914)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3662377844028,0,24626208619577,[(15, 1910787796005)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,2408420462512,0,17664014722784,[(79, 7523744289096),(31, 2292945355206)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1846870070209,0,13733161976663,[(79, 10893046642914),(47, 2292945355206)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,592912688693,0,4955460306051,[(111, 8777701670612),(95, 12708554416733),(63, 2675102914407)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,2578419225206,0,19192599920015,[(31, 1272952779042)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,762911451387,0,6484045503282,[(159, 12708554416733),(63, 1485111575549)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,2196261666005,0,17950847220226,[(159, 2675102914407),(95, 1485111575549)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,380753892186,0,3426785029674,[(223, 14524062190552),(191, 3057260473608),(127, 1697270372056)],[255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,3663781511043,0,24637437955697,[(15, 1903769460930)],[271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2409824129527,0,17675244058904,[(271, 7523744289096),(31, 2284523353116)],[287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1848273737224,0,13744391312783,[(271, 10893046642914),(47, 2284523353116)],[303,319,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,594316355708,0,4966689642171,[(303, 8777701670612),(287, 12708554416733),(63, 2665277245302)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,3281623951842,0,24649642637424,[(271, 2292945355206),(79, 2284523353116)],[335,351,367,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,2027666570326,0,16433491359115,[(335, 8777701670612),(287, 2675102914407),(95, 2665277245302)],[351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1466116178023,0,11941088220691,[(335, 12708554416733),(303, 2675102914407),(111, 2665277245302)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,212158796507,0,1909429168563,[(367, 10031659052128),(351, 14524062190552),(319, 3057260473608),(127, 3046031137488)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2197665333020,0,17963480223361,[(287, 1485111575549),(159, 2665277245302)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,382157559201,0,3439418032809,[(415, 14524062190552),(319, 1697270372056),(191, 3046031137488)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1815507773819,0,16339569964371,[(415, 3057260473608),(351, 1697270372056),(223, 3046031137488)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 16339569964371),(447, 3439418032809),(383, 1909429168563),(255, 3426785029674)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479]⟩
def initial : Sparse.Cells := [(29, 180, 245818770888240),(28, 36, -442215910644066),(27, 36, -106811960423454),(26, 9, -139658412312702),(25, 72, -71556584805576),(24, 18, -187807932865620),(23, 18, -248455375234344),(22, 6, -130249658500185),(21, 18, -93653552055600),(20, 6, -82949101417791),(19, 6, -101480264363790),(18, 3, -72001559815188),(17, 36, -106483502341944),(16, 9, -139582614293892),(15, 9, -62181702704520),(14, 3, -55084649138112),(13, 18, -93501956017980),(12, 6, -82902780406296),(11, 6, -101433943352295),(10, 3, -71980504809963),(9, 6, -54133386269901),(8, 3, -50480251590693),(7, 3, -58903507475238),(6, 3, -77712868197978),(5, 3, -64325507156430),(4, 1, -21446230559858),(3, 2, -42892461119716),(2, 1, -21449160453890),(1, 1, -21449160453890),(0, 1, -21450625400906)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10573

namespace NOTTKernel.R10573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10573

namespace NOTTKernel.R10573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10573

namespace NOTTKernel.R10573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10573

namespace NOTTKernel.R10573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10573

namespace NOTTKernel.R10573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10573

namespace NOTTKernel.R10573
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,31,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10573
