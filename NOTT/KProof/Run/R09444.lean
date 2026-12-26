import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨147420000000000,1474474508094238560,[1,1,1,2,1,3,2,5,1,4,9,5,14,4,13,27,27],[[60604484557395870000000,0,3,4],[701295250094712000000,0,5,6],[27863185764059100000000,15],[252809425151010000000000,1,7],[343135117798200000000,1,0],[343135117798200000000,1,1],[343135117798200000000,1,2],[343135117798200000000,1,3],[343135117798200000000,1,4],[343135117798200000000,1,5],[343135117798200000000,1,6],[1,33,5,0,835895572921773000000000000],[1,34,5,1,835895572921773000000000000],[1,33,7,0,835895572921773000000000000],[1,34,7,1,278631857640591000000000000],[1,33,15,0,835895572921773000000000000],[1,34,15,1,167179114584354600000000000],[1,33,21,0,835895572921773000000000000],[1,34,21,1,835895572921773000000000000],[1,33,23,0,1671791145843546000000000000],[1,34,23,1,417947786460886500000000000],[1,33,31,0,2507686718765319000000000000],[1,34,31,1,278631857640591000000000000],[1,33,47,0,835895572921773000000000000],[1,34,47,1,167179114584354600000000000],[1,33,63,0,3343582291687092000000000000],[1,34,63,1,238827306549078000000000000],[1,33,87,0,1671791145843546000000000000],[1,34,87,1,417947786460886500000000000],[1,33,95,0,4179477864608865000000000000],[1,34,95,1,321498297277605000000000000],[1,33,127,0,7523060156295957000000000000],[1,34,127,1,278631857640591000000000000],[1,33,255,0,7523060156295957000000000000],[1,34,255,1,278631857640591000000000000]]⟩
def wire : List Int := (([8,7,-1115693841010,17,0,0,0,173118553097,0,0,1,1,0,172885792876,0,1,0,232760221,2,1,0,172885792876,0,1,0,232760221,3,2,1,172653032655,0,2,2,465520442,1,465520442,5,2,1,172653032655,-5670163973150,1,1,465520442,7,3,1,172420272434] ++ [-1890054657717,2,5,698280663,3,698280663,11,3,1,172420272434,0,1,3,698280663,15,4,1,172187512213,-1134032794630,2,11,931040884,7,931040884,21,3,1,172420272434,-5670163973150,1,5,4111706594148,23,4,1,172187512213,-2835081986575,2,21,931040884,7,4111939354369,31,5,1,171954751992,-1890054657717,2]) ++ ([23,1163801105,15,1163801105,47,5,1,171954751992,-1134032794630,1,15,1163801105,63,6,1,171721991771,-1620046849472,2,47,1396561326,31,1396561326,87,5,1,171954751992,-2835081986575,1,23,48735043141,95,6,1,171721991771,-2180832297366,2,87,1396561326,31,48967803362,127,7,1,171489231550,-1890054657717,2,95,1629321547] ++ [63,1629321547,255,8,1,0,-1890054657717,1,127,1371913852400]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,255],17,255,-1115693841010,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,173118553097,0,1378431138588,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,255]⟩] (HAppend.hAppend [⟨1,172885792876,0,1378198378367,[(0, 232760221)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,255]⟩] [⟨2,172885792876,0,1378198378367,[(0, 232760221)],[2,3,7,11,15,23,31,47,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,172653032655,0,1377732857925,[(2, 465520442),(1, 465520442)],[3,7,11,15,23,31,47,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,172653032655,-5670163973150,1377732857925,[(1, 465520442)],[5,7,15,21,23,31,47,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,172420272434,-1890054657717,1377034577262,[(5, 698280663),(3, 698280663)],[7,15,23,31,47,63,87,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,172420272434,0,1377034577262,[(3, 698280663)],[11,15,31,47,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,172187512213,-1134032794630,1376103536378,[(11, 931040884),(7, 931040884)],[15,31,47,63,95,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,172420272434,-5670163973150,1377034577262,[(5, 4111706594148)],[21,23,31,63,87,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,172187512213,-2835081986575,1376103536378,[(21, 931040884),(7, 4111939354369)],[23,31,63,87,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,171954751992,-1890054657717,1374939735273,[(23, 1163801105),(15, 1163801105)],[31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,171954751992,-1134032794630,1374939735273,[(15, 1163801105)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,171721991771,-1620046849472,1373543173947,[(47, 1396561326),(31, 1396561326)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,171954751992,-2835081986575,1374939735273,[(23, 48735043141)],[87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,171721991771,-2180832297366,1373543173947,[(87, 1396561326),(31, 48967803362)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,171489231550,-1890054657717,1371913852400,[(95, 1629321547),(63, 1629321547)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,-1890054657717,0,[(127, 1371913852400)],[255]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,87,95,127]⟩
def initial : Sparse.Cells := [(16, 27, 6012957184535),(15, 27, -31028716830265),(14, 13, -9284803604207),(13, 4, 845180525004),(12, 14, -21787904907834),(11, 5, -11231176161625),(10, 9, -10576280604768),(9, 4, 650240352440),(8, 1, -2673452939349),(7, 5, -11236995167150),(6, 2, -2228594559368),(5, 3, -9013055812203),(4, 1, -6785159533497),(3, 2, -2229991120694),(2, 1, -1115461080789),(1, 1, -1115461080789),(0, 1, -1115693841010)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩]
def batchB001 : List Choice := [⟨5,95,[]⟩]
def batchB002 : List Choice := [⟨7,16,[]⟩,⟨11,5,[]⟩,⟨15,8,[]⟩,⟨21,3,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09444

namespace NOTTKernel.R09444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09444

namespace NOTTKernel.R09444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09444

namespace NOTTKernel.R09444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09444

namespace NOTTKernel.R09444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09444

namespace NOTTKernel.R09444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09444

namespace NOTTKernel.R09444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09444

namespace NOTTKernel.R09444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09444

namespace NOTTKernel.R09444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09444
