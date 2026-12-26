import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,191],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10084416884668,[],[[500000000000000000,4,6,7],[183750000000000000000,5,3,7],[240812500000000000000,26,8,20,177],[93796538520000000,1,0],[93796538520000000,1,1],[93796538520000000,1,2],[93796538520000000,1,3],[93796538520000000,1,4],[93796538520000000,1,5],[93796538520000000,1,6],[93796538520000000,1,7],[93796538520000000,1,8]]⟩
def wire : List Int := (([9,4,-41216203896573,29,0,0,0,4900666884668,0,0,1,1,1,5075037230816,0,1,0,-174370346148,2,1,1,4891287230816,0,1,0,9379653852,3,2,1,5065657576964,0,2,2,-348740692296,1,18759307704,5,2,1,5065657576964,0,1,1,18759307704,7,3,1,5056277923112] ++ ([0,2,5,28138961556,3,28138961556,9,2,1,4698157576964,0,1,1,753759307704,11,3,1,5052777923112,0,2,9,-1063861038444,3,38638961556,13,3,1,4688777923112,0,2,9,28138961556,5,1130638961556,15,4,1,5043398269260,0,3,13,-1418481384592,11,37518615408,7,51518615408,23,4] ++ [1,5410898269260,0,1,7,-1418481384592,31,5,1,5398018615408,0,2,23,64398269260,15,-1773101730740,39,4,1,5046898269260,0,1,7,37518615408,47,5,1,5034018615408,0,2,39,64398269260,15,46898269260,55,5,1,5401518615408,0,2,39,-1773101730740,23,46898269260,63,6,1,5388638961556])) ++ ([0,3,55,77277923112,47,-2127722076888,31,56277923112,87,5,1,37518615408,0,1,23,26866898269260,95,6,1,24638961556,0,2,87,77277923112,31,32240277923112,119,6,1,28138961556,0,2,87,56277923112,55,32240277923112,127,7,1,15259307704,0,3,119,90157576964,95,65657576964,63,37613657576964] ++ ([139,4,1,9863148269260,0,1,11,-19241481384592,143,5,1,9853768615408,0,2,139,46898269260,15,-24051851730740,159,6,1,10208388961556,0,2,143,-2127722076888,31,-28862222076888,175,6,1,9844388961556,0,2,143,56277923112,47,-28862222076888,191,7,1,10199009307704,0,3,175,-2482342423036,159,65657576964] ++ [63,-33672592423036,223,7,1,4835009307704,0,2,159,37613657576964,95,-33672592423036,255,8,1,4825629653852,0,3,223,75037230816,191,42987037230816,127,-38482962769184,447,8,1,5373379653852,0,1,191,38605037230816,511,9,1,0,0,2,447,48360416884668,255,43430666884668])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,447,511],29,511,-41216203896573,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4900666884668,0,30227834423340,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend [⟨1,5075037230816,0,30585954769488,[(0, -174370346148)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,447,511]⟩] [⟨2,4891287230816,0,30218454769488,[(0, 9379653852)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,5065657576964,0,30567195461784,[(2, -348740692296),(1, 18759307704)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5065657576964,0,30567195461784,[(1, 18759307704)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5056277923112,0,30539056500228,[(5, 28138961556),(3, 28138961556)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4698157576964,0,34090195461784,[(1, 753759307704)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5052777923112,0,35518056500228,[(9, -1063861038444),(3, 38638961556)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4688777923112,0,34062056500228,[(9, 28138961556),(5, 1130638961556)],[13,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5043398269260,0,35480537884820,[(13, -1418481384592),(11, 37518615408),(7, 51518615408)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5410898269260,0,31957537884820,[(7, -1418481384592)],[23,31,55,63,87,95,119,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5398018615408,0,37253639615560,[(23, 64398269260),(15, -1773101730740)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,5046898269260,0,35505037884820,[(7, 37518615408)],[39,47,55,63,119,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5034018615408,0,40433639615560,[(39, 64398269260),(15, 46898269260)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5401518615408,0,37278139615560,[(39, -1773101730740),(23, 46898269260)],[55,63,119,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5388638961556,0,42561361692448,[(55, 77277923112),(47, -2127722076888),(31, 56277923112)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,37518615408,0,5090639615560,[(23, 26866898269260)],[87,95,119,127,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,24638961556,0,5013361692448,[(87, 77277923112),(31, 32240277923112)],[95,127,223,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,28138961556,0,5037861692448,[(87, 56277923112),(55, 32240277923112)],[119,127,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,15259307704,0,4947704115484,[(119, 90157576964),(95, 65657576964),(63, 37613657576964)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,9863148269260,0,79038537884820,[(11, -19241481384592)],[139,143,159,175,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,9853768615408,0,78991639615560,[(139, 46898269260),(15, -24051851730740)],[143,159,175,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,10208388961556,0,81119361692448,[(143, -2127722076888),(31, -28862222076888)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,9844388961556,0,83935361692448,[(143, 56277923112),(47, -28862222076888)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,10199009307704,0,86417704115484,[(175, -2482342423036),(159, 65657576964),(63, -33672592423036)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,4835009307704,0,43505704115484,[(159, 37613657576964),(95, -33672592423036)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,4825629653852,0,43430666884668,[(223, 75037230816),(191, 42987037230816),(127, -38482962769184)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨27,5373379653852,0,48360416884668,[(191, 38605037230816)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 48360416884668),(255, 43430666884668)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(28, 231, 2117060151683177),(27, 72, -2428466617768872),(26, 159, -5841899280906259),(25, 36, -1333828649193812),(24, 72, -5208029298387624),(23, 22, -1479319085644982),(22, 22, -1522271085644982),(21, 11, -706734599976723),(20, 3, -182275222074159),(19, 51, -435178253024567),(18, 9, -112010080491129),(17, 14, -167641736319534),(16, 3, -47869527266379),(15, 28, -1210439472639068),(14, 6, -257751054532758),(13, 11, -455719099976723),(12, 3, -124102222074159),(11, 11, -474647099976723),(10, 3, -128470222074159),(9, 8, -332185258864424),(8, 2, -80849851946922),(7, 3, -124550777920383),(6, 1, -40636814935017),(5, 3, -124214777920383),(4, 1, -41371814935017),(3, 2, -82927379870034),(2, 1, -41206824242721),(1, 1, -41390574242721),(0, 1, -41216203896573)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,95,[]⟩]
def batchB001 : List Choice := [⟨2,78,[]⟩]
def batchB002 : List Choice := [⟨3,56,[]⟩]
def batchB003 : List Choice := [⟨5,49,[]⟩,⟨7,36,[]⟩,⟨9,8,[]⟩]
def batchB006 : List Choice := [⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,24,[]⟩,⟨31,6,[]⟩,⟨39,8,[]⟩,⟨47,3,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨87,20,[]⟩]
def batchB016 : List Choice := [⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB016)))⟩
end NOTTKernel.R01127

namespace NOTTKernel.R01127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01127

namespace NOTTKernel.R01127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01127

namespace NOTTKernel.R01127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01127

namespace NOTTKernel.R01127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01127

namespace NOTTKernel.R01127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01127

namespace NOTTKernel.R01127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01127

namespace NOTTKernel.R01127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01127

namespace NOTTKernel.R01127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01127

namespace NOTTKernel.R01127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01127

namespace NOTTKernel.R01127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB016)))
end NOTTKernel.R01127

namespace NOTTKernel.R01127
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,191],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01127
