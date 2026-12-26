import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,15,175],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10079988743980,[],[[50000000000000000,7,6,7],[27124728233150000000,1,8],[2296414814905000000000,5,7,8],[88876382200000000,1,0],[88876382200000000,1,1],[88876382200000000,1,2],[88876382200000000,1,3],[88876382200000000,1,4],[88876382200000000,1,5],[88876382200000000,1,6],[88876382200000000,1,7]]⟩
def wire : List Int := (([9,2,-26852120939377,29,0,0,0,2783573929075,0,0,1,1,0,2774686290855,0,1,0,8887638220,2,1,1,2774686290855,0,1,0,8887638220,3,2,1,2765798652635,0,2,2,17775276440,1,17775276440,5,2,1,2765798652635,0,1,1,17775276440,7,3,1,2756911014415] ++ ([0,2,5,26662914660,3,26662914660,9,2,1,2765798652635,0,1,1,17775276440,11,3,1,2756911014415,0,2,9,26662914660,3,26662914660,13,3,1,2756911014415,0,2,9,26662914660,5,26662914660,15,4,1,6287188191100,0,3,13,-14121108706740,11,-14121108706740,7,-14121108706740,23,4] ++ [1,2748023376195,0,1,7,35550552880,31,5,1,6278300552880,0,2,23,-17651385883425,15,44438191100,35,3,1,2756911014415,0,1,3,26662914660,39,4,1,2748023376195,0,2,35,35550552880,7,35550552880,43,4,1,2748023376195,0,2,35,35550552880,11,35550552880,47,5,1,6278300552880])) ++ ([0,3,43,-17651385883425,39,-17651385883425,15,44438191100,55,5,1,2739135737975,0,2,39,44438191100,23,44438191100,63,6,1,6269412914660,0,3,55,-21181663060110,47,53325829320,31,53325829320,95,6,1,26662914660,0,1,31,37509825829320,127,7,1,17775276440,0,2,95,62213467540,63,43761463467540] ++ ([143,5,1,6685470923070,0,1,15,-1991413659850,159,6,1,6676583284850,0,2,143,53325829320,31,-2389696391820,175,6,1,6676583284850,0,2,143,53325829320,47,-2389696391820,191,7,1,6667695646630,0,3,175,62213467540,159,62213467540,63,-2787979123790,223,7,1,424945646630,0,2,159,43761463467540] ++ [95,-2787979123790,255,8,1,416058008410,0,3,223,71101105760,191,50013101105760,127,-3186261855760,431,7,1,6260525276440,0,1,175,2912406058870,447,8,1,6251637638220,0,2,431,71101105760,191,3328464067280,511,9,1,0,0,2,447,56264738743980,255,3744522075690])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511],29,511,-26852120939377,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2783573929075,0,20567790015565,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,2774686290855,0,20558902377345,[(0, 8887638220)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] [⟨2,2774686290855,0,20558902377345,[(0, 8887638220)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend [⟨3,2765798652635,0,20541127100905,[(2, 17775276440),(1, 17775276440)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2765798652635,0,20541127100905,[(1, 17775276440)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2756911014415,0,20514464186245,[(5, 26662914660),(3, 26662914660)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2765798652635,0,24080291915810,[(1, 17775276440)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2756911014415,0,24053629001150,[(9, 26662914660),(3, 26662914660)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2756911014415,0,24053629001150,[(9, 26662914660),(5, 26662914660)],[13,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6287188191100,0,38174737707890,[(13, -14121108706740),(11, -14121108706740),(7, -14121108706740)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2748023376195,0,20478913633365,[(7, 35550552880)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6278300552880,0,38130299516790,[(23, -17651385883425),(15, 44438191100)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,2756911014415,0,23218049371340,[(3, 26662914660)],[35,39,43,47,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2748023376195,0,23182498818460,[(35, 35550552880),(7, 35550552880)],[39,47,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2748023376195,0,26721663633365,[(35, 35550552880),(11, 35550552880)],[43,47,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6278300552880,0,44373049516790,[(43, -17651385883425),(39, -17651385883425),(15, 44438191100)],[47,63,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2739135737975,0,23138060627360,[(39, 44438191100),(23, 44438191100)],[55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,6269412914660,0,44319723687470,[(55, -21181663060110),(47, 53325829320),(31, 53325829320)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,26662914660,0,620473687470,[(31, 37509825829320)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,17775276440,0,558260219930,[(95, 62213467540),(63, 43761463467540)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,6685470923070,0,47630412478310,[(15, -1991413659850)],[143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6676583284850,0,47577086648990,[(143, 53325829320),(31, -2389696391820)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6676583284850,0,53819836648990,[(143, 53325829320),(47, -2389696391820)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6667695646630,0,53757623181450,[(175, 62213467540),(159, 62213467540),(63, -2787979123790)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,424945646630,0,3815623181450,[(159, 43761463467540),(95, -2787979123790)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,416058008410,0,3744522075690,[(223, 71101105760),(191, 50013101105760),(127, -3186261855760)],[255,511]⟩] (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨26,6260525276440,0,56335839849740,[(175, 2912406058870)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,6251637638220,0,56264738743980,[(431, 71101105760),(191, 3328464067280)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 56264738743980),(255, 3744522075690)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(28, 268, 2302710556826574),(27, 108, -4506360538943746),(26, 26, -1081305940112352),(25, 160, 133355779310080),(24, 30, -76237706499310),(23, 82, -3699837281098114),(22, 26, -1157028497642972),(21, 19, -829398209816018),(20, 8, -343290539813176),(19, 48, -40835987861136),(18, 11, -47639532204862),(17, 37, -1613054952098194),(16, 8, -213750450928616),(15, 18, -771150029411596),(14, 5, -133816222785885),(13, 5, -133816222785885),(12, 2, -53597590220114),(11, 11, -460247616327382),(10, 3, -80289733671531),(9, 8, -327359230534376),(8, 2, -53597590220114),(7, 3, -80396385330171),(6, 1, -26825458024717),(5, 3, -80396385330171),(4, 1, -26825458024717),(3, 2, -53650916049434),(2, 1, -26843233301157),(1, 1, -26843233301157),(0, 1, -26852120939377)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,13,[]⟩,⟨3,12,[]⟩,⟨5,11,[]⟩,⟨7,9,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,9,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩]
def batchB025 : List Choice := [⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB025)⟩
end NOTTKernel.R04983

namespace NOTTKernel.R04983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04983

namespace NOTTKernel.R04983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04983

namespace NOTTKernel.R04983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04983

namespace NOTTKernel.R04983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04983

namespace NOTTKernel.R04983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB025 : batchB025.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04983

namespace NOTTKernel.R04983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB025)
end NOTTKernel.R04983

namespace NOTTKernel.R04983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,15,175],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04983
