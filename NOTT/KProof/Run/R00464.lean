import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,35],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059334205344,[],[[254679740226700000,4,4,5],[2359607793200000000000,5,5,6],[1287532992321000,12,2,5],[1259264409946000,12,3,5],[127339870113350000000,25,6,20,157],[84763150490000000,1,0],[84763150490000000,1,1],[84763150490000000,1,2],[84763150490000000,1,3],[84763150490000000,1,4],[84763150490000000,1,5],[84763150490000000,1,6]]⟩
def wire : List Int := (([7,4,-14697776077359,31,0,0,0,2606131607608,0,0,1,1,1,2597655292559,0,1,0,8476315049,2,1,1,2783062143445,0,1,0,-176930535837,3,2,1,5319600472482,0,2,2,-5073076658074,1,-5443890359846,5,2,1,1301645985189,0,1,1,2592018614740,7,3,1,4023591165112] ++ ([0,2,5,-8165835539769,3,3888027922110,9,2,1,1329914567564,0,1,1,2535481449990,11,3,1,4051859747487,0,2,9,-8165835539769,3,3803222174985,13,3,1,33905260194,0,2,9,3888027922110,5,3803222174985,15,4,1,2755850440117,0,3,13,-10887780719692,11,5184037229480,7,5070962899980,18,2] ++ [1,42381575244,0,1,2,5481361136402,19,3,1,2578919904281,0,2,18,-7609614987111,3,8222041704603,23,4,1,1282910596911,0,2,19,5184037229480,7,10962722272804,27,4,1,1311179179286,0,2,19,5070962899980,11,10962722272804,31,5,1,15169871916,0,3,27,6480046536850,23,6338703624975,15,13703402841005])) ++ (([35,3,1,5500096524682,0,1,3,-541488156600,39,4,1,4204087217312,0,2,35,5184037229480,7,-721984208800,43,4,1,4232355799687,0,2,35,5070962899980,11,-721984208800,47,5,1,2936346492317,0,3,43,6480046536850,39,6338703624975,15,-902480261000,51,4,1,2759415956481,0,2,35,10962722272804] ++ [19,-721984208800,55,5,1,1463406649111,0,3,51,6480046536850,39,13703402841005,23,-902480261000,59,5,1,1491675231486,0,3,51,6338703624975,43,13703402841005,27,-902480261000,63,6,1,195665924116,0,4,59,7776055844220,55,7606444349970,47,16444083409206,31,-1082976313200,99,4,1,5304430600566,0,1,35,782663696464]) ++ ([103,5,1,4008421293196,0,2,99,6480046536850,39,978329620580,107,5,1,4036689875571,0,2,99,6338703624975,43,978329620580,111,6,1,2740680568201,0,3,107,7776055844220,103,7606444349970,47,1173995544696,115,5,1,2563750032365,0,2,99,13703402841005,51,978329620580,119,6,1,1267740724995,0,3] ++ [115,7776055844220,103,16444083409206,55,1173995544696,123,6,1,1296009307370,0,3,115,7606444349970,107,16444083409206,59,1173995544696,127,7,1,0,0,4,123,9072065151590,119,8874185074965,111,19184763977407,63,1369661468812])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127],31,127,-14697776077359,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2606131607608,0,9504241623521,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2597655292559,0,9497548066650,[(0, 8476315049)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] [⟨2,2783062143445,0,9681172159358,[(0, -176930535837)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5319600472482,0,20031467714670,[(2, -5073076658074),(1, -5443890359846)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1301645985189,0,6905529451910,[(1, 2592018614740)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4023591165112,0,17588111053391,[(5, -8165835539769),(3, 3888027922110)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1329914567564,0,6990335199035,[(1, 2535481449990)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4051859747487,0,17729453965266,[(9, -8165835539769),(3, 3803222174985)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,33905260194,0,3102307276925,[(9, 3888027922110),(5, 3803222174985)],[13,15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2755850440117,0,13990087996617,[(13, -10887780719692),(11, 5184037229480),(7, 5070962899980)],[15,31,47,63,111,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,42381575244,0,4199811022956,[(2, 5481361136402)],[18,19,23,27,31,51,55,59,63,115,119,123,127]⟩] [⟨11,2578919904281,0,11809426010067,[(18, -7609614987111),(3, 8222041704603)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1282910596911,0,6625388780587,[(19, 5184037229480),(7, 10962722272804)],[23,31,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,1311179179286,0,6766731692462,[(19, 5070962899980),(11, 10962722272804)],[27,31,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,15169871916,0,286685155612,[(27, 6480046536850),(23, 6338703624975),(15, 13703402841005)],[31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,5500096524682,0,26418874628436,[(3, -541488156600)],[35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,4204087217312,0,22679508659787,[(35, 5184037229480),(7, -721984208800)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,4232355799687,0,22849120154037,[(35, 5070962899980),(11, -721984208800)],[43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2936346492317,0,17813744878018,[(43, 6480046536850),(39, 6338703624975),(15, -902480261000)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,2759415956481,0,15456152355632,[(35, 10962722272804),(19, -721984208800)],[51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,1463406649111,0,8976105818782,[(51, 6480046536850),(39, 13703402841005),(23, -902480261000)],[55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,1491675231486,0,9145717313032,[(51, 6338703624975),(43, 13703402841005),(27, -902480261000)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,195665924116,0,1369661468812,[(59, 7776055844220),(55, 7606444349970),(47, 16444083409206),(31, -1082976313200)],[63,127]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5304430600566,0,30353643760190,[(35, 782663696464)],[99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,4008421293196,0,25318268484171,[(99, 6480046536850),(39, 978329620580)],[103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,4036689875571,0,25516148560796,[(99, 6338703624975),(43, 978329620580)],[107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,2740680568201,0,19184763977407,[(107, 7776055844220),(103, 7606444349970),(47, 1173995544696)],[111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,2563750032365,0,16650240919185,[(99, 13703402841005),(51, 978329620580)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,1267740724995,0,8874185074965,[(115, 7776055844220),(103, 16444083409206),(55, 1173995544696)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,1296009307370,0,9072065151590,[(115, 7606444349970),(107, 16444083409206),(59, 1173995544696)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,0,0,0,[(123, 9072065151590),(119, 8874185074965),(111, 19184763977407),(63, 1369661468812)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123]⟩
def initial : Sparse.Cells := [(30, 162, 841194909548063),(29, 30, -88782374849994),(28, 30, -85135727723619),(27, 7, -69344476764331),(26, 32, -314049788837296),(25, 7, -108011726389459),(24, 7, -107276743247709),(23, 2, -39598622313698),(22, 70, 80986544068458),(21, 16, -98563794725572),(20, 16, -96839411200697),(19, 5, -62044308235543),(18, 18, -227570740363986),(17, 5, -85982159428611),(16, 5, -85529862110611),(15, 2, -41163949706626),(14, 20, -16493487850035),(13, 6, -45332977825318),(12, 6, -44767606177818),(11, 3, -40639850448125),(10, 1, -9393345476794),(9, 8, -112932627545889),(8, 2, -16559849362795),(7, 3, -52794182895545),(6, 1, -12153818312320),(5, 3, -52568034236545),(4, 1, -12097281147570),(3, 2, -40080973393426),(2, 1, -14874706613196),(1, 1, -14689299762310),(0, 1, -14697776077359)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,2,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨18,5,[]⟩,⟨19,0,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00464

namespace NOTTKernel.R00464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00464

namespace NOTTKernel.R00464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00464

namespace NOTTKernel.R00464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00464

namespace NOTTKernel.R00464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00464

namespace NOTTKernel.R00464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00464

namespace NOTTKernel.R00464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,35],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00464
