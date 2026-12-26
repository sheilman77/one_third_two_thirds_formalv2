import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005882004190,[],[[720689599579000000,0,3,4],[39485464136000000,4,1,2],[12021957881830000,7,5,6],[119605357466600000,6,6],[8402863130000000,1,0],[8402863130000000,1,1],[8402863130000000,1,2],[8402863130000000,1,3],[8402863130000000,1,4],[8402863130000000,1,5],[8402863130000000,1,6]]⟩
def wire : List Int := (([7,3,-12048447684351,26,0,0,0,1230680996745,0,0,1,1,1,1668624873921,0,1,0,-437943877176,2,1,1,806240651181,0,1,0,424440345564,3,2,1,1244184528357,0,2,2,-875887754352,1,848880691128,5,2,1,2033893811077,0,1,1,-730537874312,7,3,1,1609453465513] ++ ([0,2,5,1273321036692,3,-1095806811468,9,2,1,1667784587608,0,1,1,1680572626,11,3,1,1243344242044,0,2,9,1273321036692,3,2520858939,13,3,1,2033053524764,0,2,9,-1095806811468,5,2520858939,15,4,1,1608613179200,0,3,13,1697761382256,11,-1461075748624,7,3361145252,23,4] ++ [1,1608613179200,0,1,7,7210257141042,31,5,1,1607772892887,0,2,23,4201431565,15,4201431565,55,5,1,106771341552,0,1,23,7509209188240,63,6,1,105931055239,0,2,55,5041717878,31,9011051025888,65,2,1,1562693818682,0,1,1,211862110478,67,3,1,1138253473118,0,2])) ++ ([65,1273321036692,3,317793165717,69,3,1,1927962755838,0,2,65,-1095806811468,5,317793165717,71,4,1,1503522410274,0,3,69,1697761382256,67,-1461075748624,7,423724220956,73,3,1,1561853532369,0,2,65,2520858939,9,317793165717,75,4,1,1137413186805,0,3,73,1697761382256,67,3361145252,11,423724220956] ++ ([77,4,1,1927122469525,0,3,73,-1461075748624,69,3361145252,13,423724220956,79,5,1,1502682123961,0,4,77,2122201727820,75,-1826344685780,71,4201431565,15,529655276195,87,5,1,1502682123961,0,2,71,7211097427355,23,529655276195,95,6,1,1501841837648,0,3,87,5041717878,79,5041717878,31,635586331434] ++ [119,6,1,840286313,0,2,87,9011051025888,55,635586331434,127,7,1,0,0,3,119,5882004191,95,10512892863536,63,741517386673])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,65,67,69,71,73,75,77,79,87,95,119,127],26,127,-12048447684351,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1230680996745,0,7846767545653,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,65,67,69,71,73,75,77,79,87,95,119,127]⟩] (HAppend.hAppend [⟨1,1668624873921,0,9147095645569,[(0, -437943877176)],[1,3,5,7,9,11,13,15,23,31,55,63,65,67,69,71,73,75,77,79,87,95,119,127]⟩] [⟨2,806240651181,0,7422327200089,[(0, 424440345564)],[2,3,7,11,15,23,31,55,63,67,71,75,79,87,95,119,127]⟩])) (HAppend.hAppend [⟨3,1244184528357,0,8298214954441,[(2, -875887754352),(1, 848880691128)],[3,7,11,15,23,31,55,63,67,71,75,79,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2033893811077,0,11033452026070,[(1, -730537874312)],[5,7,13,15,23,31,55,63,69,71,77,79,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1609453465513,0,9760130989378,[(5, 1273321036692),(3, -1095806811468)],[7,15,23,31,55,63,71,79,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1667784587608,0,9569015132194,[(1, 1680572626)],[9,11,13,15,31,63,73,75,77,79,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1243344242044,0,8295694095502,[(9, 1273321036692),(3, 2520858939)],[11,15,31,63,75,79,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2033053524764,0,11454531226382,[(9, -1095806811468),(5, 2520858939)],[13,15,31,63,77,79,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1608613179200,0,9756769844126,[(13, 1697761382256),(11, -1461075748624),(7, 3361145252)],[15,31,63,79,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1608613179200,0,8150677523865,[(7, 7210257141042)],[23,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1607772892887,0,9752568412561,[(23, 4201431565),(15, 4201431565)],[31,63,95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨12,106771341552,0,641468335625,[(23, 7509209188240)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,105931055239,0,741517386673,[(55, 5041717878),(31, 9011051025888)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,1562693818682,0,9968272077578,[(1, 211862110478)],[65,67,69,71,73,75,77,79,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,1138253473118,0,8694951040886,[(65, 1273321036692),(3, 317793165717)],[67,71,75,79,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,1927962755838,0,12219897395235,[(65, -1095806811468),(5, 317793165717)],[69,71,77,79,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,1503522410274,0,10522136012979,[(69, 1697761382256),(67, -1461075748624),(7, 423724220956)],[71,79,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,1561853532369,0,10389351277890,[(65, 2520858939),(9, 317793165717)],[73,75,77,79,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,1137413186805,0,8691589895634,[(73, 1697761382256),(67, 3361145252),(11, 423724220956)],[75,79,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,1927122469525,0,12640136309234,[(73, -1461075748624),(69, 3361145252),(13, 423724220956)],[77,79,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,1502682123961,0,10517934581414,[(77, 2122201727820),(75, -1826344685780),(71, 4201431565),(15, 529655276195)],[79,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1502682123961,0,9016933030079,[(71, 7211097427355),(23, 529655276195)],[87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1501841837648,0,10512892863536,[(87, 5041717878),(79, 5041717878),(31, 635586331434)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨24,840286313,0,5882004191,[(87, 9011051025888),(55, 635586331434)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 5882004191),(95, 10512892863536),(63, 741517386673)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,65,67,69,71,73,75,77,79,87,95,119]⟩
def initial : Sparse.Cells := [(25, 80, 61110525603472),(24, 14, 50788319583012),(23, 52, -533849701374492),(22, 11, -56125771698283),(21, 30, -366937519333338),(20, 6, -79571306090034),(19, 8, -89608929796488),(18, 2, -24438926415294),(17, 8, -98761660383213),(16, 2, -26269472532639),(15, 3, -34503028046461),(14, 1, -12274529451049),(13, 14, -12962112981016),(12, 3, 5885771002225),(11, 11, -117984570421643),(10, 3, -16641856562495),(9, 8, -101388929606363),(8, 2, -26794926377269),(7, 3, -35343754197869),(6, 1, -12484710988901),(5, 3, -38272627985621),(4, 1, -13216929435839),(3, 2, -24137405963538),(2, 1, -11624007338787),(1, 1, -12486391561527),(0, 1, -12048447684351)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,16,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,4,[]⟩,⟨7,4,[]⟩,⟨9,13,[6,7,8]⟩,⟨11,8,[4,5]⟩,⟨13,5,[4]⟩,⟨15,5,[3]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨65,8,[]⟩]
def batchB014 : List Choice := [⟨67,4,[]⟩,⟨69,2,[]⟩,⟨71,2,[]⟩,⟨73,4,[]⟩,⟨75,2,[]⟩,⟨77,0,[]⟩,⟨79,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R01269

namespace NOTTKernel.R01269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01269

namespace NOTTKernel.R01269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01269

namespace NOTTKernel.R01269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01269

namespace NOTTKernel.R01269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01269

namespace NOTTKernel.R01269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01269

namespace NOTTKernel.R01269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R01269

namespace NOTTKernel.R01269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01269
