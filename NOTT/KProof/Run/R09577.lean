import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,127,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043234261434,[],[[51249850786190000,7,7,8],[487501492138100000,6,8],[48038068260000000,1,0],[48038068260000000,1,1],[48038068260000000,1,2],[48038068260000000,1,3],[48038068260000000,1,4],[48038068260000000,1,5],[48038068260000000,1,6],[48038068260000000,1,7],[48038068260000000,1,8]]⟩
def wire : List Int := (([9,7,-48592340875799,27,0,0,0,4918249182813,0,0,1,1,0,4913445375987,0,1,0,4803806826,2,1,0,4913445375987,0,1,0,4803806826,3,2,1,4908641569161,0,2,2,9607613652,1,9607613652,5,2,1,6635832998141,0,1,1,-3444775244308,7,3,1,6631029191315] ++ ([0,2,5,14411420478,3,-5167162866462,11,3,1,4903837762335,0,1,3,14411420478,15,4,1,6626225384489,0,2,11,-6889550488616,7,19215227304,21,3,1,6631029191315,0,1,5,14411420478,23,4,1,6626225384489,0,2,21,19215227304,7,19215227304,31,5,1,6621421577663,0,2] ++ [23,24019034130,15,24019034130,47,5,1,6621421577663,0,1,15,24019034130,63,6,1,6616617770837,0,2,47,28822840956,31,28822840956,95,6,1,6616617770837,0,1,31,28822840956,127,7,1,6611813964011,0,2,95,33626647782,63,33626647782,255,8,1,208210037276,0,1,127,51228831413880])) ++ ([261,3,1,6427622960865,0,1,5,624630111828,263,4,1,6422819154039,0,2,261,19215227304,7,832840149104,271,5,1,6418015347213,0,2,263,24019034130,15,1041050186380,277,4,1,6422819154039,0,2,261,19215227304,21,832840149104,279,5,1,6418015347213,0,3,277,24019034130,263,24019034130] ++ ([23,1041050186380,287,6,1,6413211540387,0,3,279,28822840956,271,28822840956,31,1249260223656,303,6,1,6413211540387,0,2,271,28822840956,47,1249260223656,319,7,1,6408407733561,0,3,303,33626647782,287,33626647782,63,1457470260932,351,7,1,6408407733561,0,2,287,33626647782,95,1457470260932,383,8] ++ [1,6403603926735,0,3,351,38430454608,319,38430454608,127,1665680298208,511,9,1,0,0,2,383,57632435340615,255,1873890335484])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,261,263,271,277,279,287,303,319,351,383,511],27,511,-48592340875799,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4918249182813,0,46328462624572,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,261,263,271,277,279,287,303,319,351,383,511]⟩] (HAppend.hAppend [⟨1,4913445375987,0,46323658817746,[(0, 4803806826)],[1,3,5,7,11,15,21,23,31,47,63,95,127,255,261,263,271,277,279,287,303,319,351,383,511]⟩] [⟨2,4913445375987,0,46323658817746,[(0, 4803806826)],[2,3,7,11,15,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩])) (HAppend.hAppend [⟨3,4908641569161,0,46314051204094,[(2, 9607613652),(1, 9607613652)],[3,7,11,15,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6635832998141,0,53222816920014,[(1, -3444775244308)],[5,7,15,21,23,31,47,63,95,127,255,261,263,271,277,279,287,303,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6631029191315,0,53208405499536,[(5, 14411420478),(3, -5167162866462)],[7,15,23,31,47,63,95,127,255,263,271,279,287,303,319,351,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,4903837762335,0,46299639783616,[(3, 14411420478)],[11,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6626225384489,0,53189190272232,[(11, -6889550488616),(7, 19215227304)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,6631029191315,0,53208405499536,[(5, 14411420478)],[21,23,31,63,95,127,255,277,279,287,319,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6626225384489,0,53189190272232,[(21, 19215227304),(7, 19215227304)],[23,31,63,95,127,255,279,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6621421577663,0,53165171238102,[(23, 24019034130),(15, 24019034130)],[31,63,95,127,255,287,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6621421577663,0,53165171238102,[(15, 24019034130)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6616617770837,0,53136348397146,[(47, 28822840956),(31, 28822840956)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,6616617770837,0,53136348397146,[(31, 28822840956)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6611813964011,0,53102721749364,[(95, 33626647782),(63, 33626647782)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,208210037276,0,1873890335484,[(127, 51228831413880)],[255,511]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,6427622960865,0,57776549545395,[(5, 624630111828)],[261,263,271,277,279,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6422819154039,0,57757334318091,[(261, 19215227304),(7, 832840149104)],[263,271,279,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,6418015347213,0,57733315283961,[(263, 24019034130),(15, 1041050186380)],[271,287,303,319,351,383,511]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨19,6422819154039,0,57757334318091,[(261, 19215227304),(21, 832840149104)],[277,279,287,319,351,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6418015347213,0,57733315283961,[(277, 24019034130),(263, 24019034130),(23, 1041050186380)],[279,287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,6413211540387,0,57704492443005,[(279, 28822840956),(271, 28822840956),(31, 1249260223656)],[287,319,351,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6413211540387,0,57704492443005,[(271, 28822840956),(47, 1249260223656)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6408407733561,0,57670865795223,[(303, 33626647782),(287, 33626647782),(63, 1457470260932)],[319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,6408407733561,0,57670865795223,[(287, 33626647782),(95, 1457470260932)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,6403603926735,0,57632435340615,[(351, 38430454608),(319, 38430454608),(127, 1665680298208)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(383, 57632435340615),(255, 1873890335484)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,255,261,263,271,277,279,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(26, 139, 627861958497081),(25, 116, -6046883935531558),(24, 37, -1928635554429237),(23, 56, -2928153854521576),(22, 14, -737184056940002),(21, 28, -1461364207369964),(20, 10, -518112370350710),(19, 2, -102573527717848),(18, 9, -473453281896161),(17, 4, -208398032063206),(16, 1, -51407682201453),(15, 23, -53716083198833),(14, 23, -1231979205718073),(13, 9, -481330125545557),(12, 14, -751422493071502),(11, 5, -270236481730725),(10, 9, -481589531114161),(9, 4, -211449125519956),(8, 1, -52017900892803),(7, 5, -270356576901375),(6, 2, -97127036069686),(5, 3, -159508085536369),(4, 1, -52032312313281),(3, 2, -97155858910642),(2, 1, -48587537068973),(1, 1, -48587537068973),(0, 1, -48592340875799)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,2,[1]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09577

namespace NOTTKernel.R09577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09577

namespace NOTTKernel.R09577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09577

namespace NOTTKernel.R09577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09577

namespace NOTTKernel.R09577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09577

namespace NOTTKernel.R09577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09577

namespace NOTTKernel.R09577
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,127,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09577
