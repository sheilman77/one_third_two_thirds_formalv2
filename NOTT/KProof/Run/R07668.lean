import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007889306964,[],[[50355239670300000,0,4,5],[236352509986800000,0,5,6],[70752227933350000,2,1,2],[15617078671460000,7,3,4],[14707345217740000,7,4,5],[12703909971750000,7,5,6],[70752227933350000000,25,6,20,157],[11270438520000000,1,0],[11270438520000000,1,1],[11270438520000000,1,2],[11270438520000000,1,3],[11270438520000000,1,4],[11270438520000000,1,5],[11270438520000000,1,6]]⟩
def wire : List Int := (([7,1,-9733131932982,22,0,0,0,1422933865628,0,0,1,1,1,1421806821776,0,1,0,1127043852,2,1,1,6762263109,0,1,0,1416171602519,3,2,1,5635219257,0,2,2,2254087704,1,2832343205038,5,2,1,3151480018939,0,1,1,-3459346394326,7,3,1,2489021972187] ++ [0,2,5,1987374140256,3,-7450160258790,15,4,1,538024570810,0,1,7,7803989605508,23,4,1,2213317208321,0,1,7,1102819055464,31,5,1,262319806944,0,2,23,9754987006885,15,1378523819330,39,4,1,2372482770587,0,1,7,969709203103,47,5,1,421485369210,0,2,39,9754987006885]) ++ ([15,1086248404703,55,5,1,2096778006721,0,2,39,1378523819330,23,582696008000,63,6,1,145780605344,0,3,55,11705984408262,47,1654228583196,31,699235209600,69,3,1,3005699413595,0,1,5,2800866915900,71,4,1,2343241366843,0,2,69,2649832187008,7,2946647521244,79,5,1,392243965466,0,2] ++ ([71,9754987006885,15,3092428126588,87,5,1,2067536602977,0,2,71,1378523819330,23,3092428126588,95,6,1,116539201600,0,3,87,11705984408262,79,1654228583196,31,3238208731932,103,5,1,2226702165243,0,2,71,1086248404703,39,728903026720,111,6,1,275704763866,0,3,103,11705984408262,79,1202787606303,47,874683632064] ++ [119,6,1,1950997401377,0,3,103,1654228583196,87,699235209600,55,874683632064,127,7,1,0,0,4,119,13656981809639,111,1929933347062,95,815774411200,63,1020464237408])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,69,71,79,87,95,103,111,119,127],22,127,-9733131932982,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1422933865628,0,4870478303279,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,69,71,79,87,95,103,111,119,127]⟩] [⟨1,1421806821776,0,6284395818094,[(0, 1127043852)],[1,3,5,7,15,23,31,39,47,55,63,69,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,6762263109,0,3454306700760,[(0, 1416171602519)],[2,3,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,5635219257,0,3452052613056,[(2, 2254087704),(1, 2832343205038)],[3,7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3151480018939,0,12889587012102,[(1, -3459346394326)],[5,7,15,23,31,39,47,55,63,69,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2489021972187,0,10902212871846,[(5, 1987374140256),(3, -7450160258790)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,538024570810,0,3098223266338,[(7, 7803989605508)],[15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2213317208321,0,11474686453893,[(7, 1102819055464)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,262319806944,0,1719699447008,[(23, 9754987006885),(15, 1378523819330)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2372482770587,0,12429679827489,[(7, 969709203103)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,421485369210,0,2674692820604,[(39, 9754987006885),(15, 1086248404703)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2096778006721,0,12726448645670,[(39, 1378523819330),(23, 582696008000)],[55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,145780605344,0,1020464237408,[(55, 11705984408262),(47, 1654228583196),(31, 699235209600)],[63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,3005699413595,0,14874822188289,[(5, 2800866915900)],[69,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2343241366843,0,12224990001281,[(69, 2649832187008),(7, 2946647521244)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,392243965466,0,2470002994396,[(71, 9754987006885),(15, 3092428126588)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2067536602977,0,12521758819462,[(71, 1378523819330),(23, 3092428126588)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,116539201600,0,815774411200,[(87, 11705984408262),(79, 1654228583196),(31, 3238208731932)],[95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,2226702165243,0,13635917755324,[(71, 1086248404703),(39, 728903026720)],[103,111,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,275704763866,0,1929933347062,[(103, 11705984408262),(79, 1202787606303),(47, 874683632064)],[111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,1950997401377,0,13656981809639,[(103, 1654228583196),(87, 699235209600),(55, 874683632064)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(119, 13656981809639),(111, 1929933347062),(95, 815774411200),(63, 1020464237408)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,39,47,55,63,69,71,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(21, 78, 136642950072633),(20, 20, -184349153028014),(19, 20, -10109072672373),(18, 7, -72097210483797),(17, 20, 17167327081245),(16, 7, -63438203968602),(15, 7, -9828839568250),(14, 4, -40219375204447),(13, 1, -10390484367556),(12, 18, -32488298939589),(11, 6, -70536086917571),(10, 6, -23792528514665),(9, 3, -38409537978322),(8, 6, -22516372713701),(7, 3, -38010208421239),(6, 3, -17906696771107),(5, 3, -41318665587631),(4, 1, -13191351283456),(3, 2, -15214367926851),(2, 1, -8316960330463),(1, 1, -9732004889130),(0, 1, -9733131932982)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,11,[]⟩,⟨2,45,[15,16,22,23,25,27,28,31,32,35,36,38,40]⟩,⟨3,21,[6,18]⟩,⟨5,5,[]⟩,⟨7,6,[]⟩]
def batchB005 : List Choice := [⟨15,91,(steps [(8,70,0,235075218168556986817226584317887052595063749791593455176423497)])⟩,⟨23,2,[]⟩]
def batchB007 : List Choice := [⟨31,25,[1,2,6,7,8,9,10,12,13,14,15,16,17,19,20,21,22,23,24]⟩,⟨39,0,[]⟩,⟨47,6,[2,3,4,5]⟩,⟨55,0,[]⟩,⟨63,5,[1,2,3,4]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB007))⟩
end NOTTKernel.R07668

namespace NOTTKernel.R07668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07668

namespace NOTTKernel.R07668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07668

namespace NOTTKernel.R07668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07668

namespace NOTTKernel.R07668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07668

namespace NOTTKernel.R07668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07668

namespace NOTTKernel.R07668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07668

namespace NOTTKernel.R07668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB007))
end NOTTKernel.R07668

namespace NOTTKernel.R07668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07668
