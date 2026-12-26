import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,21,87],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006540428888,[],[[814361902709700000,0,5,6],[92819048645150000000,25,7,20,173],[8175536110000000,1,0],[8175536110000000,1,1],[8175536110000000,1,2],[8175536110000000,1,3],[8175536110000000,1,4],[8175536110000000,1,5],[8175536110000000,1,6],[8175536110000000,1,7]]⟩
def wire : List Int := (([8,1,-18813548008244,21,0,0,0,1862921401791,0,0,1,1,1,1862103848180,0,1,0,817553611,2,1,1,1862103848180,0,1,0,817553611,3,2,1,1861286294569,0,2,2,1635107222,1,1635107222,5,2,1,1861286294569,0,1,1,1635107222,7,3,1,1860468740958] ++ [0,2,5,2452660833,3,2452660833,11,3,1,1860468740958,0,1,3,2452660833,15,4,1,1859651187347,0,2,11,3270214444,7,3270214444,21,3,1,1860468740958,0,1,5,2452660833,23,4,1,1859651187347,0,2,21,3270214444,7,3270214444,31,5,1,1858833633736,0,2]) ++ ([23,4087768055,15,4087768055,43,4,1,1859651187347,0,1,11,3270214444,47,5,1,1858833633736,0,2,43,4087768055,15,4087768055,63,6,1,1858016080125,0,2,47,4905321666,31,4905321666,85,4,1,1859651187347,0,1,21,8146889241541,87,5,1,1858833633736,0,2,85,4087768055] ++ ([23,8147706795152,95,6,1,1858016080125,0,2,87,4905321666,31,8148524348763,127,7,1,1857198526514,0,2,95,5722875277,63,5722875277,215,6,1,1635107222,0,1,87,11143191159084,223,7,1,817553611,0,2,215,5722875277,95,13000389685598,255,8,1,0,0,2,223,6540428888] ++ [127,14857588212112])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,215,223,255],21,255,-18813548008244,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1862921401791,0,14880479713220,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,215,223,255]⟩] [⟨1,1862103848180,0,14879662159609,[(0, 817553611)],[1,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,1862103848180,0,14879662159609,[(0, 817553611)],[2,3,7,11,15,23,31,43,47,63,87,95,127,215,223,255]⟩] [⟨3,1861286294569,0,14878027052387,[(2, 1635107222),(1, 1635107222)],[3,7,11,15,23,31,43,47,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1861286294569,0,14878027052387,[(1, 1635107222)],[5,7,15,21,23,31,47,63,85,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1860468740958,0,14875574391554,[(5, 2452660833),(3, 2452660833)],[7,15,23,31,47,63,87,95,127,215,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1860468740958,0,14875574391554,[(3, 2452660833)],[11,15,31,43,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,1859651187347,0,14872304177110,[(11, 3270214444),(7, 3270214444)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1860468740958,0,14875574391554,[(5, 2452660833)],[21,23,31,63,85,87,95,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1859651187347,0,14872304177110,[(21, 3270214444),(7, 3270214444)],[23,31,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1858833633736,0,14868216409055,[(23, 4087768055),(15, 4087768055)],[31,63,95,127,223,255]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1859651187347,0,14872304177110,[(11, 3270214444)],[43,47,63,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,1858833633736,0,14868216409055,[(43, 4087768055),(15, 4087768055)],[47,63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1858016080125,0,14863311087389,[(47, 4905321666),(31, 4905321666)],[63,127,255]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨14,1859651187347,0,11159542231304,[(21, 8146889241541)],[85,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1858833633736,0,11155454463249,[(85, 4087768055),(23, 8147706795152)],[87,95,127,215,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1858016080125,0,13006930114486,[(87, 4905321666),(31, 8148524348763)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,1857198526514,0,14857588212112,[(95, 5722875277),(63, 5722875277)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1635107222,0,12263304165,[(87, 11143191159084)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,817553611,0,6540428888,[(215, 5722875277),(95, 13000389685598)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 6540428888),(127, 14857588212112)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,85,87,95,127,215,223]⟩
def initial : Sparse.Cells := [(20, 49, 31465938088353),(19, 19, 35323052410843),(18, 5, 2427627410510),(17, 30, -449709028834722),(16, 14, -149138644974424),(15, 5, -53288328384910),(14, 1, -10661753445037),(13, 16, -300742070118608),(12, 7, -131608992928553),(11, 2, -37610744944268),(10, 9, -169211562336711),(9, 4, -75221489888536),(8, 1, -18808642686578),(7, 5, -94026862360670),(6, 2, -37617285373156),(5, 3, -56425928059734),(4, 1, -18811095347411),(3, 2, -37622190694822),(2, 1, -18812730454633),(1, 1, -18812730454633),(0, 1, -18813548008244)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,4,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07027

namespace NOTTKernel.R07027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07027

namespace NOTTKernel.R07027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07027

namespace NOTTKernel.R07027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07027

namespace NOTTKernel.R07027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07027

namespace NOTTKernel.R07027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07027

namespace NOTTKernel.R07027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,21,87],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07027
