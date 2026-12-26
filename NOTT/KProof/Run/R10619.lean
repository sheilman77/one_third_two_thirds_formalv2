import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,15,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10082857190347,[],[[37434615087500000,7,6,7],[1871730754375000000000,5,7,8],[1256538491250000,28,5,7,3],[15641346228125000000,32,8,200,1849,9245,3],[92063544830000000,1,0],[92063544830000000,1,1],[92063544830000000,1,2],[92063544830000000,1,3],[92063544830000000,1,4],[92063544830000000,1,5],[92063544830000000,1,6],[92063544830000000,1,7],[92063544830000000,1,8]]⟩
def wire : List Int := (([9,7,-25706251257421,20,0,0,0,3211126435971,0,0,1,1,0,3201920081488,0,1,0,9206354483,2,1,0,3201920081488,0,1,0,9206354483,3,2,1,3192713727005,0,2,2,18412708966,1,18412708966,5,2,1,3192713727005,0,1,1,18412708966,7,3,1,3183507372522] ++ [0,2,5,27619063449,3,27619063449,15,4,1,5976469130414,0,1,7,-11171847031568,31,5,1,5967262775931,0,1,15,46031772415,47,5,1,4710724284681,0,1,15,6328724228665,63,6,1,4701517930198,0,2,47,55238126898,31,7594469074398,95,6,1,1284157554699,0,1,31,28098631327392]) ++ ([127,7,1,18412708966,0,2,95,8860213920131,63,32781736548624,143,5,1,7223801267181,0,1,15,-6236660683835,159,6,1,7214594912698,0,2,143,55238126898,31,-7483992820602,175,6,1,5958056421448,0,2,143,7594469074398,47,-7483992820602,191,7,1,5948850066965,0,3,175,64444481381,159,8860213920131] ++ [63,-8731324957369,223,7,1,2531489691466,0,2,159,32781736548624,95,-8731324957369,255,8,1,1265744845733,0,3,223,10125958765864,191,37464841769856,127,-9978657094136,479,8,1,1265744845733,0,1,223,10125958765864,511,9,1,0,0,2,479,11391703611597,255,11391703611597]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,479,511],20,511,-25706251257421,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3211126435971,0,27301314632729,[],[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] [⟨1,3201920081488,0,27292108278246,[(0, 9206354483)],[1,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,3201920081488,0,27292108278246,[(0, 9206354483)],[2,3,7,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] [⟨3,3192713727005,0,27273695569280,[(2, 18412708966),(1, 18412708966)],[3,7,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3192713727005,0,27273695569280,[(1, 18412708966)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3183507372522,0,27246076505831,[(5, 27619063449),(3, 27619063449)],[7,15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5976469130414,0,38417923537399,[(7, -11171847031568)],[15,31,47,63,95,127,143,159,175,191,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5967262775931,0,38371891764984,[(15, 46031772415)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4710724284681,0,34250021192983,[(15, 6328724228665)],[47,63,127,175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4701517930198,0,34194783066085,[(47, 55238126898),(31, 7594469074398)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1284157554699,0,10273260437592,[(31, 28098631327392)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,18412708966,0,1413046517461,[(95, 8860213920131),(63, 32781736548624)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,7223801267181,0,54354637052983,[(15, -6236660683835)],[143,159,175,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,7214594912698,0,54299398926085,[(143, 55238126898),(31, -7483992820602)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5958056421448,0,48920989862834,[(143, 7594469074398),(47, -7483992820602)],[175,191,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5948850066965,0,48856545381453,[(175, 64444481381),(159, 8860213920131),(63, -8731324957369)],[191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,2531489691466,0,21517662377461,[(159, 32781736548624),(95, -8731324957369)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1265744845733,0,11391703611597,[(223, 10125958765864),(191, 37464841769856),(127, -9978657094136)],[255,511]⟩] (List.replicate 223 (default : Site))) (HAppend.hAppend [⟨18,1265744845733,0,11391703611597,[(223, 10125958765864)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(479, 11391703611597),(255, 11391703611597)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,479]⟩
def initial : Sparse.Cells := [(19, 45, 403330315642056),(18, 9, -26199829662357),(17, 36, -83096517217452),(16, 9, -117333458555133),(15, 18, -659828624065146),(14, 6, -220329541576668),(13, 6, -261795311787918),(12, 3, -129178562537778),(11, 9, 18372698499867),(10, 3, -26034591186852),(9, 6, -178863771365418),(8, 3, -91482407800278),(7, 3, -110330485169028),(6, 3, -110468580486273),(5, 3, -76953039391569),(4, 1, -25678632193972),(3, 2, -51357264387944),(2, 1, -25697044902938),(1, 1, -25697044902938),(0, 1, -25706251257421)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10619

namespace NOTTKernel.R10619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10619

namespace NOTTKernel.R10619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10619

namespace NOTTKernel.R10619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10619

namespace NOTTKernel.R10619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10619

namespace NOTTKernel.R10619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10619

namespace NOTTKernel.R10619
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,15,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10619
