import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,7,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064742733272,[],[[25000000000000000,7,5,6],[2500000000000000000000,5,6,7],[2500000000000000,12,4,6],[125000000000000000000,25,7,20,173],[80928416590000000,1,0],[80928416590000000,1,1],[80928416590000000,1,2],[80928416590000000,1,3],[80928416590000000,1,4],[80928416590000000,1,5],[80928416590000000,1,6],[80928416590000000,1,7]]⟩
def wire : List Int := (([8,1,-17760017427039,21,0,0,0,2564742733272,0,0,1,1,1,2556649891613,0,1,0,8092841659,2,1,1,2556649891613,0,1,0,8092841659,3,2,1,2548557049954,0,2,2,16185683318,1,16185683318,5,2,1,2548557049954,0,1,1,16185683318,7,3,1,5661839208295] ++ [0,2,5,-9339846475023,3,-9339846475023,11,3,1,2540464208295,0,1,3,24278524977,15,4,1,5653746366636,0,2,11,-12453128633364,7,32371366636,21,3,1,40464208295,0,1,5,7524278524977,23,4,1,3153746366636,0,2,21,-12453128633364,7,10032371366636,31,5,1,3145653524977,0,2]) ++ ([23,40464208295,15,12540464208295,47,5,1,2524278524977,0,1,15,15647339208295,63,6,1,16185683318,0,2,47,15048557049954,31,18776807049954,71,4,1,5653746366636,0,1,7,32371366636,79,5,1,5645653524977,0,2,71,40464208295,15,40464208295,87,5,1,3145653524977,0,2,71,12540464208295] ++ ([23,40464208295,95,6,1,3137560683318,0,3,87,48557049954,79,15048557049954,31,48557049954,111,6,1,2516185683318,0,2,79,18776807049954,47,48557049954,127,7,1,8092841659,0,3,111,17556649891613,95,21906274891613,63,56649891613,239,7,1,2508092841659,0,1,111,56649891613,255,8,1,0] ++ [0,2,239,20064742733272,127,64742733272])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,239,255],21,255,-17760017427039,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2564742733272,0,14034092299724,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,239,255]⟩] [⟨1,2556649891613,0,14025999458065,[(0, 8092841659)],[1,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2556649891613,0,18404624458065,[(0, 8092841659)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] [⟨3,2548557049954,0,18388438774747,[(2, 16185683318),(1, 16185683318)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2548557049954,0,14009813774747,[(1, 16185683318)],[5,7,15,21,23,31,47,63,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5661839208295,0,28971035249770,[(5, -9339846475023),(3, -9339846475023)],[7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2540464208295,0,18364160249770,[(3, 24278524977)],[11,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5653746366636,0,30817288883134,[(11, -12453128633364),(7, 32371366636)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,40464208295,0,6485535249770,[(5, 7524278524977)],[21,23,31,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3153746366636,0,18938663883134,[(21, -12453128633364),(7, 10032371366636)],[23,31,63,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3145653524977,0,18898199674839,[(23, 40464208295),(15, 12540464208295)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2524278524977,0,15169949674839,[(15, 15647339208295)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,16185683318,0,121392624885,[(47, 15048557049954),(31, 18776807049954)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5653746366636,0,34560038883134,[(7, 32371366636)],[71,79,87,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5645653524977,0,36398199674839,[(71, 40464208295),(15, 40464208295)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3145653524977,0,22019574674839,[(71, 12540464208295),(23, 40464208295)],[87,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3137560683318,0,21971017624885,[(87, 48557049954),(79, 15048557049954),(31, 48557049954)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,2516185683318,0,17621392624885,[(79, 18776807049954),(47, 48557049954)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,8092841659,0,64742733272,[(111, 17556649891613),(95, 21906274891613),(63, 56649891613)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨19,2508092841659,0,20064742733272,[(111, 56649891613)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 20064742733272),(127, 64742733272)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,71,79,87,95,111,127,239]⟩
def initial : Sparse.Cells := [(20, 64, 407595041851840),(19, 13, -134293182187631),(18, 51, 277744689110063),(17, 13, -135029630778600),(16, 24, -370628876052800),(15, 7, -117140623615078),(14, 8, -222264748417232),(13, 3, -81129642031347),(12, 14, 28623051469200),(11, 5, -63222124010770),(10, 9, -152388873219386),(9, 4, -73794231041796),(8, 1, -10211460377085),(7, 5, -141458820052245),(6, 2, -35422920754170),(5, 3, -81226756131255),(4, 1, -17735738902062),(3, 2, -35471477804124),(2, 1, -17751924585380),(1, 1, -17751924585380),(0, 1, -17760017427039)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07119

namespace NOTTKernel.R07119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07119

namespace NOTTKernel.R07119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07119

namespace NOTTKernel.R07119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07119

namespace NOTTKernel.R07119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07119

namespace NOTTKernel.R07119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07119

namespace NOTTKernel.R07119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,7,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07119
