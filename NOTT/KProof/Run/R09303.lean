import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,47,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005407553556,[],[[691045724186000000,0,4,5],[33589714617400000,4,6,7],[12733619050590000,7,7,8],[14802837069070000000,32,8,100,997,9970,5],[6008392840000000,1,0],[6008392840000000,1,1],[6008392840000000,1,2],[6008392840000000,1,3],[6008392840000000,1,4],[6008392840000000,1,5],[6008392840000000,1,6],[6008392840000000,1,7],[6008392840000000,1,8]]⟩
def wire : List Int := ((([9,7,-16278747986452,35,0,0,0,1485691260460,0,0,1,1,0,1485090421176,0,1,0,600839284,2,1,0,1485090421176,0,1,0,600839284,3,2,1,1484489581892,0,2,2,1201678568,1,1201678568,5,2,1,1484489581892,0,1,1,1201678568,7,3,1,1800382844111] ++ [0,2,5,-947679786657,3,-947679786657,11,3,1,1483888742608,0,1,3,1802517852,15,4,1,1824235317069,0,2,11,-1361386297844,7,-95409891832,21,3,1,1483888742608,0,1,5,1802517852,23,4,1,1799782004827,0,2,21,-1263573048876,7,2403357136,31,5,1,1823634477785,0,2]) ++ ([23,-119262364790,15,3004196420,47,5,1,1848087790027,0,1,15,6791194877070,63,6,1,1847486950743,0,2,47,3605035704,31,-143114837748,79,5,1,1463284019370,0,1,15,1804756488495,95,6,1,1462683180086,0,2,79,3605035704,31,2165707786194,111,6,1,1487136492328,0,2,79,6767342404112] ++ [47,2165707786194,127,7,1,1486535653044,0,3,111,4205874988,95,-166967310706,63,2526659083893,175,6,1,569074778115,0,1,47,7674078071472,191,7,1,568473938831,0,2,175,4205874988,63,8953091083384,239,7,1,208123480416,0,2,175,2526659083893,111,8953091083384,255,8,1,207522641132,0,3])) ++ (([239,4806714272,191,2887610381592,127,10232104095296,263,4,1,1592860202979,0,1,7,830090564528,271,5,1,1616712675937,0,2,263,-119262364790,15,1037613205660,279,5,1,1592259363695,0,2,263,3004196420,23,1037613205660,287,6,1,1616111836653,0,3,279,-143114837748,271,3605035704,31,1245135846792,303,6] ++ [1,1640565148895,0,2,271,6767342404112,47,1245135846792,319,7,1,1639964309611,0,3,303,4205874988,287,-166967310706,63,1452658487924,335,6,1,1255761378238,0,2,271,2165707786194,79,1245135846792,351,7,1,1255160538954,0,3,335,4205874988,287,2526659083893,95,1452658487924,367,7,1,1279613851196,0,3]) ++ ([335,6743489931154,303,2526659083893,111,1452658487924,383,8,1,1279013011912,0,4,367,4806714272,351,-190819783664,319,2887610381592,127,1660181129056,431,7,1,361552136983,0,2,303,8953091083384,175,1452658487924,447,8,1,360951297699,0,3,431,4806714272,319,10232104095296,191,1660181129056,495,8,1,600839284,0,3] ++ [431,2887610381592,367,10232104095296,239,1660181129056,511,9,1,0,0,4,495,5407553556,447,3248561679291,383,11511117107208,255,1867703770188])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511],35,511,-16278747986452,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1485691260460,0,12186060019454,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨1,1485090421176,0,12185459180170,[(0, 600839284)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,1485090421176,0,12209912492412,[(0, 600839284)],[2,3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨3,1484489581892,0,12208710813844,[(2, 1201678568),(1, 1201678568)],[3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1484489581892,0,12184257501602,[(1, 1201678568)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1800382844111,0,13448431389762,[(5, -947679786657),(3, -947679786657)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1483888742608,0,12206908295992,[(3, 1802517852)],[11,15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1824235317069,0,13568294593836,[(11, -1361386297844),(7, -95409891832)],[15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1483888742608,0,12182454983750,[(5, 1802517852)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1799782004827,0,13446028032626,[(21, -1263573048876),(7, 2403357136)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1823634477785,0,13565290397416,[(23, -119262364790),(15, 3004196420)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1848087790027,0,11866325837977,[(15, 6791194877070)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1847486950743,0,13708405235164,[(47, 3605035704),(31, -143114837748)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1463284019370,0,11936445590482,[(15, 1804756488495)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1462683180086,0,11932840554778,[(79, 3605035704),(31, 2165707786194)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1487136492328,0,10618679765996,[(79, 6767342404112),(47, 2165707786194)],[111,127,239,255,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1486535653044,0,12099807865484,[(111, 4205874988),(95, -166967310706),(63, 2526659083893)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,569074778115,0,4192247766505,[(47, 7674078071472)],[175,191,239,255,431,447,495,511]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,568473938831,0,4755314151780,[(175, 4205874988),(63, 8953091083384)],[191,255,447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨19,208123480416,0,1665588682612,[(175, 2526659083893),(111, 8953091083384)],[239,255,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,207522641132,0,1867703770188,[(239, 4806714272),(191, 2887610381592),(127, 10232104095296)],[255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,1592860202979,0,13173587822553,[(7, 830090564528)],[263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,1616712675937,0,13317303499585,[(263, -119262364790),(15, 1037613205660)],[271,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,1592259363695,0,13170583626133,[(263, 3004196420),(23, 1037613205660)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1616111836653,0,13313698463881,[(279, -143114837748),(271, 3605035704),(31, 1245135846792)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,1640565148895,0,11846109018532,[(271, 6767342404112),(47, 1245135846792)],[303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,1639964309611,0,13480665774587,[(303, 4205874988),(287, -166967310706),(63, 1452658487924)],[319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨27,1255761378238,0,11324503198532,[(271, 2165707786194),(79, 1245135846792)],[335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,1255160538954,0,11320297323544,[(335, 4205874988),(287, 2526659083893),(95, 1452658487924)],[351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨29,1279613851196,0,10237511648852,[(335, 6743489931154),(303, 2526659083893),(111, 1452658487924)],[367,383,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,1279013011912,0,11511117107208,[(367, 4806714272),(351, -190819783664),(319, 2887610381592),(127, 1660181129056)],[383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨31,361552136983,0,2893017935148,[(303, 8953091083384),(175, 1452658487924)],[431,447,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,360951297699,0,3248561679291,[(431, 4806714272),(319, 10232104095296),(191, 1660181129056)],[447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨33,600839284,0,5407553556,[(431, 2887610381592),(367, 10232104095296),(239, 1660181129056)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,0,0,0,[(495, 5407553556),(447, 3248561679291),(383, 11511117107208),(255, 1867703770188)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(34, 405, 233294880475876),(33, 69, 167392368125266),(32, 88, -275321255279146),(31, 18, -15752582835082),(30, 176, -1967864628635649),(29, 36, -262526587234821),(28, 51, -713296700679124),(27, 13, -186244529049172),(26, 51, -712045676935884),(25, 13, -124499260162953),(24, 24, -392483324497956),(23, 7, -114229520354274),(22, 8, -131586489076708),(21, 3, -49183604072187),(20, 72, -137589435029711),(19, 15, 436086960017),(18, 19, -100990266677236),(17, 5, -14906799195741),(16, 38, -480791908898068),(15, 10, -86821320097547),(14, 14, -215600560351208),(13, 5, -78209381495976),(12, 14, -211447772023811),(11, 5, -53277189553101),(10, 9, -156900574109498),(9, 4, -69205381693987),(8, 1, -16275142950748),(7, 5, -87233163938451),(6, 2, -32550285901496),(5, 3, -51673875765771),(4, 1, -16276945468600),(3, 2, -32553890937200),(2, 1, -16278147147168),(1, 1, -16278147147168),(0, 1, -16278747986452)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,14,[]⟩,⟨7,12,[]⟩,⟨11,9,[]⟩,⟨15,8,[]⟩,⟨21,11,[]⟩,⟨23,10,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def batchB010 : List Choice := [⟨79,4,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨263,6,[]⟩,⟨271,4,[]⟩,⟨279,3,[]⟩,⟨287,2,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,2,[]⟩,⟨351,1,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R09303

namespace NOTTKernel.R09303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09303

namespace NOTTKernel.R09303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09303

namespace NOTTKernel.R09303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09303

namespace NOTTKernel.R09303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09303

namespace NOTTKernel.R09303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09303

namespace NOTTKernel.R09303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R09303

namespace NOTTKernel.R09303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,47,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09303
