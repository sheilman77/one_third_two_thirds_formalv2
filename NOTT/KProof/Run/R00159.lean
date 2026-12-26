import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,0,2],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003567021265,[],[[110878940359900000,0,1,2],[227326794317600000,0,2,3],[283080954451100000,0,3,4],[318203512553900000,0,4,5],[1453731609320000,7,3,4],[3249121341600000000,1,5],[13540719162800000,4,4,5],[5945035440000000,1,0],[5945035440000000,1,1],[5945035440000000,1,2],[5945035440000000,1,3],[5945035440000000,1,4]]⟩
def wire : List Int := (([6,3,-5408020142885,30,0,0,0,373874794578,0,0,1,1,1,373280291034,0,1,0,594503544,2,1,1,383137934585,0,1,0,-9263140007,3,2,1,382543431041,0,2,2,1189007088,1,-18526280014,5,2,1,372685787490,0,1,1,1109978410687,7,3,1,381948927497] ++ ([0,2,5,-27789420021,3,1783510632,9,2,1,191180127409,0,1,1,2637468270426,11,3,1,200443267416,0,2,9,-27789420021,3,2819568434051,13,3,1,190585623865,0,2,9,1110572914231,5,546300490875,15,4,1,199848763872,0,3,13,-37052560028,11,2378014176,7,728400654500,16,1] ++ [1,373388616788,0,1,0,2831295722301,17,2,1,372794113244,0,2,16,1189007088,1,2831781900091,18,2,1,382651756795,0,2,16,-18526280014,2,2831781900091,19,3,1,382057253251,0,3,18,1783510632,17,-27789420021,3,2832268077881,21,3,1,372199609700,0,2,17,1110572914231,5,2832268077881])) ++ (([23,4,1,381462749707,0,3,21,-37052560028,19,2378014176,7,2832754255671,25,3,1,190693949619,0,2,17,2819568434051,9,1458533370,27,4,1,199957089626,0,3,25,-37052560028,19,3001668597676,11,1944711160,29,4,1,190099446075,0,3,25,1111167417775,21,728400654500,13,1944711160,31,5] ++ [1,199362586082,0,4,29,-46315700035,27,2972517720,23,910500818125,15,2430888950,34,2,1,183775348503,0,1,2,3580760297703,35,3,1,183180844959,0,2,34,1783510632,3,3780122883785,39,4,1,182586341415,0,2,35,2378014176,7,3979485469867,43,4,1,1080681334,0,2,35,3001668597676]) ++ ([11,3979485469867,47,5,1,486177790,0,3,43,2972517720,39,910500818125,15,4178848055949,50,3,1,183289170713,0,2,34,2832268077881,18,598087758246,51,4,1,182694667169,0,3,50,2378014176,35,2832754255671,19,797450344328,55,5,1,182100163625,0,3,51,2972517720,39,2833240433461,23,996812930410] ++ [59,5,1,594503544,0,3,51,3183768761301,43,2430888950,27,996812930410,63,6,1,0,0,4,59,3567021264,55,1092600981750,47,2917066740,31,1196175516492])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,34,35,39,43,47,50,51,55,59,63],30,63,-5408020142885,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,373874794578,0,1910858794104,[],[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,34,35,39,43,47,50,51,55,59,63]⟩] (HAppend.hAppend [⟨1,373280291034,0,1910264290560,[(0, 594503544)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,35,39,43,47,51,55,59,63]⟩] [⟨2,383137934585,0,1929979577662,[(0, -9263140007)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63]⟩])) (HAppend.hAppend [⟨3,382543431041,0,1928790570574,[(2, 1189007088),(1, -18526280014)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,372685787490,0,1698105018492,[(1, 1109978410687)],[5,7,13,15,21,23,29,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,381948927497,0,1927007059942,[(5, -27789420021),(3, 1783510632)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,191180127409,0,964785925016,[(1, 2637468270426)],[9,11,13,15,25,27,29,31,43,47,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,200443267416,0,1002324662834,[(9, -27789420021),(3, 2819568434051)],[11,15,27,31,43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,190585623865,0,1151804527617,[(9, 1110572914231),(5, 546300490875)],[13,15,29,31,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,199848763872,0,1198606405442,[(13, -37052560028),(11, 2378014176),(7, 728400654500)],[15,31,47,63]⟩] (HAppend.hAppend [⟨10,373388616788,0,1677512991878,[(0, 2831295722301)],[16,17,18,19,21,23,25,27,29,31,50,51,55,59,63]⟩] [⟨11,372794113244,0,1865234423777,[(16, 1189007088),(1, 2831781900091)],[17,19,21,23,25,27,29,31,51,55,59,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨12,382651756795,0,1696039271892,[(16, -18526280014),(2, 2831781900091)],[18,19,23,27,31,50,51,55,59,63]⟩] (HAppend.hAppend [⟨13,382057253251,0,1893023843798,[(18, 1783510632),(17, -27789420021),(3, 2832268077881)],[19,23,27,31,51,55,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,372199609700,0,1878260470957,[(17, 1110572914231),(5, 2832268077881)],[21,23,29,31,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,381462749707,0,2089413912160,[(21, -37052560028),(19, 2378014176),(7, 2832754255671)],[23,31,55,63]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,190693949619,0,963327391646,[(17, 2819568434051),(9, 1458533370)],[25,27,29,31,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,199957089626,0,1000379951674,[(25, -37052560028),(19, 3001668597676),(11, 1944711160)],[27,31,59,63]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,190099446075,0,1149859816457,[(25, 1111167417775),(21, 728400654500),(13, 1944711160)],[29,31,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,199362586082,0,1196175516492,[(29, -46315700035),(27, 2972517720),(23, 910500818125),(15, 2430888950)],[31,63]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,183775348503,0,917579409673,[(2, 3580760297703)],[34,35,39,43,47,50,51,55,59,63]⟩])) (HAppend.hAppend [⟨21,183180844959,0,915795899041,[(34, 1783510632),(3, 3780122883785)],[35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,182586341415,0,913417884865,[(35, 2378014176),(7, 3979485469867)],[39,47,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,1080681334,0,5889584460,[(35, 3001668597676),(11, 3979485469867)],[43,47,59,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨24,486177790,0,2917066740,[(43, 2972517720),(39, 910500818125),(15, 4178848055949)],[47,63]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨25,183289170713,0,1097951513646,[(34, 2832268077881),(18, 598087758246)],[50,51,55,59,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨26,182694667169,0,1095573499470,[(50, 2378014176),(35, 2832754255671),(19, 797450344328)],[51,55,59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,182100163625,0,1092600981750,[(51, 2972517720),(39, 2833240433461),(23, 996812930410)],[55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,594503544,0,3567021264,[(51, 3183768761301),(43, 2430888950),(27, 996812930410)],[59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,0,0,0,[(59, 3567021264),(55, 1092600981750),(47, 2917066740),(31, 1196175516492)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,34,35,39,43,47,50,51,55,59]⟩
def initial : Sparse.Cells := [(29, 120, 58929835674346),(28, 30, 39693143932500),(27, 30, -16433531109395),(26, 12, -10376725595172),(25, 3, -2988831474215),(24, 20, 11946553129511),(23, 6, 7826266184490),(22, 6, -8334665272587),(21, 3, -5116539902146),(20, 1, -1836522985189),(19, 40, -57066732363170),(18, 8, -6563691148564),(17, 12, -7937962291050),(16, 3, -2280541120189),(15, 12, -26719008219962),(14, 3, -4395212475057),(13, 6, -15561453094320),(12, 2, -5180752083399),(11, 2, -5151179152746),(10, 1, -2576724420584),(9, 8, -26456672245054),(8, 2, -5410531192463),(7, 3, -8000656115993),(6, 1, -2769957368915),(5, 3, -15163715822570),(4, 1, -4297447228654),(3, 2, -10842046195159),(2, 1, -5417283282892),(1, 1, -5407425639341),(0, 1, -5408020142885)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,65,[57]⟩]
def batchB001 : List Choice := [⟨2,47,[34,46]⟩,⟨3,27,[15,19,26]⟩]
def batchB003 : List Choice := [⟨5,35,[9,18,21,23,24,26,28,33]⟩,⟨7,16,[6,7,9,11,14]⟩,⟨9,28,[1,16]⟩,⟨11,12,[1,6,8,11]⟩]
def batchB007 : List Choice := [⟨13,19,[1,4,7,9,13,15,18]⟩,⟨15,8,[1,5,7]⟩,⟨16,5,[]⟩,⟨17,2,[]⟩,⟨18,3,[]⟩,⟨19,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,1,[]⟩,⟨34,8,[6,7]⟩,⟨35,4,[2,3]⟩,⟨39,2,[1]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R00159

namespace NOTTKernel.R00159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00159

namespace NOTTKernel.R00159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00159

namespace NOTTKernel.R00159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00159

namespace NOTTKernel.R00159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00159

namespace NOTTKernel.R00159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00159

namespace NOTTKernel.R00159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00159

namespace NOTTKernel.R00159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00159

namespace NOTTKernel.R00159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R00159

namespace NOTTKernel.R00159
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,0,2],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00159
