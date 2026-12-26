import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,7,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002204579090,[],[[248551882623400000,0,1,2],[260273083508600000,0,3,4],[258530410469300000,0,4,5],[197299870282600000,0,5,6],[1548088505600000,4,4,5],[2631382891940000000,1,6],[751432967810000,7,5,6],[3149398700000000,1,0],[3149398700000000,1,1],[3149398700000000,1,2],[3149398700000000,1,3],[3149398700000000,1,4],[3149398700000000,1,5]]⟩
def wire : List Int := (([7,7,-5397019807604,23,0,0,0,265027928411,0,0,1,1,0,264712988541,0,1,0,314939870,2,1,0,264712988541,0,1,0,314939870,3,2,1,265525057104,0,2,2,-1624137126,1,-1624137126,5,2,1,264398048671,0,1,1,2486148705974,7,3,1,285013992082] ++ [0,2,5,-61847830233,3,-58466804934,13,3,1,264083108801,0,1,5,944819610,15,4,1,284699052212,0,2,13,-82463773644,7,1259759480,19,3,1,248602223746,0,1,3,2653499335160,23,4,1,268091158724,0,2,19,-77955739912,7,2670422168518,31,5,1,267776218854,0,2]) ++ ([23,1574699350,15,84614166790,39,4,1,205232765641,0,1,7,2904429010457,47,5,1,204917825771,0,2,39,1574699350,15,2984210236898,55,5,1,188309932283,0,2,39,2687345001876,23,398906132205,63,6,1,187994992413,0,3,55,1889639220,47,101537000148,31,478687358646,71,4,1,97018999669] ++ ([0,1,7,2724978672478,79,5,1,96704059799,0,2,71,1574699350,15,2912973664891,87,5,1,80096166311,0,2,71,2687345001876,23,2912973664891,95,6,1,79781226441,0,3,87,1889639220,79,101537000148,31,3100968657304,103,5,1,17237773228,0,2,71,2984210236898,39,939974962065,111,6] ++ [1,16922833358,0,3,103,1889639220,79,3063991463339,47,1127969954478,119,6,1,314939870,0,3,103,2704267835234,87,478687358646,55,1127969954478,127,7,1,0,0,4,119,2204579090,111,118459833506,95,558468585087,63,1315964946891])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119,127],23,127,-5397019807604,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,265027928411,0,1820750229617,[],[0,1,2,3,5,7,13,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] [⟨1,264712988541,0,1820435289747,[(0, 314939870)],[1,3,5,7,13,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,264712988541,0,1820435289747,[(0, 314939870)],[2,3,7,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,265525057104,0,1822059426873,[(2, -1624137126),(1, -1624137126)],[3,7,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,264398048671,0,1797747518293,[(1, 2486148705974)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,285013992082,0,1880526231807,[(5, -61847830233),(3, -58466804934)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,264083108801,0,1796802698683,[(5, 944819610)],[13,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,284699052212,0,1879266472327,[(13, -82463773644),(7, 1259759480)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,248602223746,0,1451124925861,[(3, 2653499335160)],[19,23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,268091158724,0,1529080665773,[(19, -77955739912),(7, 2670422168518)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,267776218854,0,1794652305537,[(23, 1574699350),(15, 84614166790)],[31,63,95,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,205232765641,0,1060324434791,[(7, 2904429010457)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,204917825771,0,1246429787984,[(39, 1574699350),(15, 2984210236898)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,188309932283,0,1130174533568,[(39, 2687345001876),(23, 398906132205)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,187994992413,0,1315964946891,[(55, 1889639220),(47, 101537000148),(31, 478687358646)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,97018999669,0,661580284585,[(7, 2724978672478)],[71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,96704059799,0,660005585235,[(71, 1574699350),(15, 2912973664891)],[79,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,80096166311,0,480891937736,[(71, 2687345001876),(23, 2912973664891)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,79781226441,0,558468585087,[(87, 1889639220),(79, 101537000148),(31, 3100968657304)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,17237773228,0,120349472726,[(71, 2984210236898),(39, 939974962065)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,16922833358,0,118459833506,[(103, 1889639220),(79, 3063991463339),(47, 1127969954478)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,314939870,0,2204579090,[(103, 2704267835234),(87, 478687358646),(55, 1127969954478)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(119, 2204579090),(111, 118459833506),(95, 558468585087),(63, 1315964946891)],[127]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(22, 90, 40637611657473),(21, 22, 28726753910805),(20, 20, 9209687913600),(19, 6, 888787422532),(18, 24, -4946855654527),(17, 8, 5395543810685),(16, 7, -10928732285468),(15, 3, -5711059594147),(14, 24, -39756076689977),(13, 8, -6636442838808),(12, 7, -10105434983503),(11, 3, -5172708580210),(10, 9, -28048261210276),(9, 5, -11520299925251),(8, 2, -5489659339400),(7, 4, -16874291448935),(6, 1, -2909611342150),(5, 3, -13885995611581),(4, 1, -2910556161760),(3, 2, -10796658009720),(2, 1, -5396704867734),(1, 1, -5396704867734),(0, 1, -5397019807604)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,39,49,50,52,74,75,77,85,87,96]
def hB000P00000_2 : List Nat := [98,100,107,114,115,116]
def batchB000 : List Choice := [⟨3,117,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,31,[30]⟩,⟨7,30,[28,29]⟩,⟨13,18,[10,12,15,17]⟩]
def batchB004 : List Choice := [⟨15,18,[6,8,9,12,13,15]⟩,⟨19,9,[8]⟩,⟨23,5,[4]⟩,⟨31,6,[4,5]⟩,⟨39,4,[1]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨71,7,[4,5,6]⟩,⟨79,5,[1,2]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R09804

namespace NOTTKernel.R09804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09804

namespace NOTTKernel.R09804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09804

namespace NOTTKernel.R09804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09804

namespace NOTTKernel.R09804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 18, 15233383403338718017222444923554386504974676109921316966812222971092885073151247623655160281441556005441445659148706564938263133376908927716618867401725792439586812529459185780605575943587013388849733843756573343196775043142628254938096268490838205746630526389906015365753868686481136154837483634893891434328466399544626109282903396830968144593988614045458248263243505694593973957412051137435953616820226260114352003230619637577652207665597560303956407182538369934948161630661386228128712142367876677900844569541010167950899674197966457569375564071857428285622302459540110101213316468670486)] 12 210110226551278389156607666696382068739)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 4, 6934363335061499913872125142769806526798554215786057786818515314318479766621446114114111181328006523489785755172614394588693422751766)] 2 129055),(Sparse.frame 127 [(562949953421312, 18, 15233383403338718017222444923554386504974676109921316966812222971092885073151247623655160281441556005441445659148706564938263133376908927716618867401725792439586812529459185780605575943587013388849733843756573343196775043142628254938096268490838205746630526389906015365753868686481136154837483634893891434328466399544626109282903396830968144593988614045458248263243505694593973957412051137435953616820226260114352003230619637577652207665597560303956407182538369934948161630661386228128712142367876677900844569541010167950899674197966457569375564071857428285622302459540110101213316468670486)] 6 2847524551103969319)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 117 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 21 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09804

namespace NOTTKernel.R09804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09804

namespace NOTTKernel.R09804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09804

namespace NOTTKernel.R09804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09804

namespace NOTTKernel.R09804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R09804

namespace NOTTKernel.R09804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,7,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09804
