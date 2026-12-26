import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,11,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003791097856,[],[[457431156997900000,0,1,2],[77242790070600000,0,3,4],[424794208253100000,0,4,5],[405318446784000000,27,8688],[4738872320000000,1,0],[4738872320000000,1,1],[4738872320000000,1,2],[4738872320000000,1,3],[4738872320000000,1,4],[4738872320000000,1,5],[4738872320000000,1,6],[4738872320000000,1,7]]⟩
def wire : List Int := (([8,6,-6745367743408,26,0,0,0,409109544640,-2431910680704,0,1,1,0,408635657408,-2431910680704,1,0,473887232,2,1,1,408635657408,0,1,0,473887232,3,2,1,408161770176,0,2,2,947774464,1,947774464,5,2,1,408161770176,-2431910680704,1,1,4575259344443,7,3,1,407687882944] ++ ([0,2,5,1421661696,3,1421661696,9,2,1,408161770176,-2431910680704,1,1,947774464,11,3,1,407687882944,0,2,9,1421661696,3,1421661696,13,3,1,407687882944,-2431910680704,2,9,4575733231675,5,1421661696,15,4,1,407213995712,0,3,13,1895548928,11,1895548928,7,1895548928,21,3] ++ [1,407687882944,-2431910680704,1,5,773849562402,23,4,1,407213995712,0,2,21,1895548928,7,774323449634,29,4,1,407213995712,-2431910680704,2,21,1895548928,13,1895548928,31,5,1,406740108480,0,3,29,2369436160,23,2369436160,15,2369436160,39,4,1,407213995712,0,1,7,4249837631459,47,5])) ++ ([1,406740108480,0,2,39,2369436160,15,4250311518691,55,5,1,406740108480,0,2,39,774797336866,23,2369436160,63,6,1,406266221248,0,3,55,2843323392,47,2843323392,31,2843323392,75,4,1,407213995712,0,1,11,1895548928,79,5,1,406740108480,0,2,75,2369436160,15,2369436160] ++ ([95,6,1,406266221248,0,2,79,2843323392,31,2843323392,111,6,1,406266221248,0,2,79,4250785405923,47,2843323392,127,7,1,405792334016,0,3,111,3317210624,95,3317210624,63,3317210624,183,6,1,947774464,0,1,55,2434754004096,191,7,1,473887232,0,2,183,3317210624] ++ [63,2840546338112,255,8,1,0,0,2,191,3791097856,127,3246338672128])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,75,79,95,111,127,183,191,255],26,255,-6745367743408,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,409109544640,-2431910680704,2854289067840,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨1,408635657408,-2431910680704,2853815180608,[(0, 473887232)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] [⟨2,408635657408,0,2853815180608,[(0, 473887232)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend [⟨3,408161770176,0,2852867406144,[(2, 947774464),(1, 947774464)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,408161770176,-2431910680704,2852867406144,[(1, 4575259344443)],[5,7,13,15,21,23,29,31,39,47,55,63,79,95,111,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,407687882944,0,2851445744448,[(5, 1421661696),(3, 1421661696)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,408161770176,-2431910680704,2852867406144,[(1, 947774464)],[9,11,13,15,29,31,47,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,407687882944,0,2851445744448,[(9, 1421661696),(3, 1421661696)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,407687882944,-2431910680704,2851445744448,[(9, 4575733231675),(5, 1421661696)],[13,15,29,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,407213995712,0,2849550195520,[(13, 1895548928),(11, 1895548928),(7, 1895548928)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,407687882944,-2431910680704,2446127297664,[(5, 773849562402)],[21,23,29,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,407213995712,0,2444231748736,[(21, 1895548928),(7, 774323449634)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,407213995712,-2431910680704,2849550195520,[(21, 1895548928),(13, 1895548928)],[29,31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,406740108480,0,2847180759360,[(29, 2369436160),(23, 2369436160),(15, 2369436160)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,407213995712,0,2849550195520,[(7, 4249837631459)],[39,47,55,63,111,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,406740108480,0,2847180759360,[(39, 2369436160),(15, 4250311518691)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,406740108480,0,2441862312576,[(39, 774797336866),(23, 2369436160)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,406266221248,0,2844337435968,[(55, 2843323392),(47, 2843323392),(31, 2843323392)],[63,127,191,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨18,407213995712,0,3254868642304,[(11, 1895548928)],[75,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,406740108480,0,3252499206144,[(75, 2369436160),(15, 2369436160)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,406266221248,0,3249655882752,[(79, 2843323392),(31, 2843323392)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,406266221248,0,3249655882752,[(79, 4250785405923),(47, 2843323392)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,405792334016,0,3246338672128,[(111, 3317210624),(95, 3317210624),(63, 3317210624)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨23,947774464,0,7108308480,[(55, 2434754004096)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,473887232,0,3791097856,[(183, 3317210624),(63, 2840546338112)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 3791097856),(127, 3246338672128)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,75,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(25, 121, 45411270186776),(24, 40, 10596733711615),(23, 7, 1749218246648),(22, 81, -228290539881447),(21, 22, -22704247648257),(20, 26, -120941252126637),(19, 11, -60397919074271),(18, 3, -20221886613264),(17, 33, -84913734167097),(16, 7, -15294059782024),(15, 11, -9096244596451),(14, 3, -2903748795692),(13, 15, -60617259460558),(12, 3, -13022256044733),(11, 4, -14724180741570),(10, 1, -3827695630035),(9, 8, -40202096258767),(8, 2, -9200247061482),(7, 3, -20227573260048),(6, 1, -9175856762416),(5, 3, -15653261690069),(4, 1, -4601545192437),(3, 2, -13487892163424),(2, 1, -6744893856176),(1, 1, -9176804536880),(0, 1, -9177278424112)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,137,[]⟩]
def batchB001 : List Choice := [⟨3,82,[]⟩]
def batchB002 : List Choice := [⟨5,36,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,85,[]⟩]
def batchB005 : List Choice := [⟨11,31,[]⟩,⟨13,16,[]⟩,⟨15,8,[]⟩,⟨21,5,[]⟩,⟨23,3,[]⟩,⟨29,3,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,8,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩]
def batchB020 : List Choice := [⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB005 batchB020)))⟩
end NOTTKernel.R03444

namespace NOTTKernel.R03444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03444

namespace NOTTKernel.R03444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03444

namespace NOTTKernel.R03444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03444

namespace NOTTKernel.R03444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 19, 15843225845206243922531030158914842349298620346885972839301315500741445322367023502471431950993747909481359511027917132561944521832039332930289249177172918519340109676775979600994368378938849632946518340956205436960067826175781156202157114104477780071532735943395838773211929933885131806446393511782012375193059561198800733629228451011827721696340945015520095597661955906208188512992800510951351985352977518228934173297486145019089742431563597814013866532062871895018527688416416478556804525119934440669082128738526613235840250065670195420856964856592534788002732974865429715337544531410296694201684878445123267645573344406281747141850210733769034556276761)] 10 60237864162584566910119902713858)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 15, 2054432116574047518500554065885364766441606072662017888405337735873348231437864798942753131083279168186334094741135973314127860590074343697255666100808480296069238585791542228866420660330641214445387890115080695489513416198926180887070814701953110405429010275339079953657150360390587733593441223007257906757888702231887005613514685927543547663306385264291899054572026335577587655132962123209425960535236490603208951597420253492595864815833264435504638338221195899101672438757217613916462981235805359400977579334483993)] 2 194639),(Sparse.frame 127 [(4503599627370496, 19, 15843225845206243922531030158914842349298620346885972839301315500741445322367023502471431950993747909481359511027917132561944521832039332930289249177172918519340109676775979600994368378938849632946518340956205436960067826175781156202157114104477780071532735943395838773211929933885131806446393511782012375193059561198800733629228451011827721696340945015520095597661955906208188512992800510951351985352977518228934173297486145019089742431563597814013866532062871895018527688416416478556804525119934440669082128738526613235840250065670195420856964856592534788002732974865429715337544531410296694201684878445123267645573344406281747141850210733769034556276761)] 7 7012610342654465570827)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 137 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 41 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03444

namespace NOTTKernel.R03444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03444

namespace NOTTKernel.R03444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03444

namespace NOTTKernel.R03444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03444

namespace NOTTKernel.R03444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03444

namespace NOTTKernel.R03444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03444

namespace NOTTKernel.R03444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03444

namespace NOTTKernel.R03444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB004 (Sparse.both passB005 passB020)))
end NOTTKernel.R03444

namespace NOTTKernel.R03444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,11,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03444
