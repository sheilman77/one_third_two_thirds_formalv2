import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,27],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003468982545,[],[[382836220753700000,0,2,3],[565071143656600000,0,3,4],[26046317794850000000,25,6,20,157],[4955689350000000,1,0],[4955689350000000,1,1],[4955689350000000,1,2],[4955689350000000,1,3],[4955689350000000,1,4],[4955689350000000,1,5],[4955689350000000,1,6]]⟩
def wire : List Int := (([7,4,-7271032525274,22,0,0,0,524395338442,0,0,1,1,1,523899769507,0,1,0,495568935,2,1,1,523899769507,0,1,0,495568935,3,2,1,523404200572,0,2,2,991137870,1,991137870,5,2,1,523404200572,0,1,1,991137870,7,3,1,522908631637] ++ [0,2,5,1486706805,3,1486706805,9,2,1,523404200572,0,1,1,3829353345407,11,3,1,522908631637,0,2,9,1486706805,3,3829848914342,13,3,1,522908631637,0,2,9,1486706805,5,1486706805,15,4,1,522413062702,0,3,13,1982275740,11,1982275740,7,1982275740,18,2]) ++ ([1,523404200572,0,1,2,5651702574436,19,3,1,522908631637,0,2,18,1486706805,3,5652198143371,23,4,1,522413062702,0,2,19,1982275740,7,5652693712306,27,4,1,522413062702,0,2,19,3830344483277,11,1982275740,31,5,1,521917493767,0,3,27,2477844675,23,2477844675,15,2477844675] ++ ([39,4,1,522413062702,0,1,7,1982275740,47,5,1,521917493767,0,2,39,2477844675,15,2477844675,55,5,1,521917493767,0,2,39,5653189281241,23,2477844675,63,6,1,521421924832,0,3,55,2973413610,47,2973413610,31,2973413610,91,5,1,991137870,0,1,27,2607109624160] ++ [95,6,1,495568935,0,2,91,2973413610,31,3128531548992,127,7,1,0,0,2,95,3468982545,63,3649953473824])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,91,95,127],22,127,-7271032525274,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,524395338442,0,3139434065562,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,91,95,127]⟩] [⟨1,523899769507,0,3138938496627,[(0, 495568935)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127]⟩]) (HAppend.hAppend [⟨2,523899769507,0,3138938496627,[(0, 495568935)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,91,95,127]⟩] [⟨3,523404200572,0,3137947358757,[(2, 991137870),(1, 991137870)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,523404200572,0,3137947358757,[(1, 991137870)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,522908631637,0,3136460651952,[(5, 1486706805),(3, 1486706805)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,523404200572,0,2617021002860,[(1, 3829353345407)],[9,11,13,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,522908631637,0,2615534296055,[(9, 1486706805),(3, 3829848914342)],[11,15,27,31,47,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,522908631637,0,3136460651952,[(9, 1486706805),(5, 1486706805)],[13,15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,522413062702,0,3134478376212,[(13, 1982275740),(11, 1982275740),(7, 1982275740)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,523404200572,0,3137947358757,[(2, 5651702574436)],[18,19,23,27,31,55,63,91,95,127]⟩] [⟨11,522908631637,0,3136460651952,[(18, 1486706805),(3, 5652198143371)],[19,23,27,31,55,63,91,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,522413062702,0,3134478376212,[(19, 1982275740),(7, 5652693712306)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,522413062702,0,2613552020315,[(19, 3830344483277),(11, 1982275740)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,521917493767,0,3132000531537,[(27, 2477844675),(23, 2477844675),(15, 2477844675)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,522413062702,0,3655404732109,[(7, 1982275740)],[39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,521917493767,0,3652926887434,[(39, 2477844675),(15, 2477844675)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,521917493767,0,3652926887434,[(39, 5653189281241),(23, 2477844675)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,521421924832,0,3649953473824,[(55, 2973413610),(47, 2973413610),(31, 2973413610)],[63,127]⟩] (List.replicate 27 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,991137870,0,6442396155,[(27, 2607109624160)],[91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,495568935,0,3468982545,[(91, 2973413610),(31, 3128531548992)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(95, 3468982545),(63, 3649953473824)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,91,95]⟩
def initial : Sparse.Cells := [(21, 66, 29398207082596),(20, 26, 18425020925320),(19, 6, 11968504284336),(18, 40, -135115146341854),(17, 9, -14515987992147),(16, 11, -64586140073591),(15, 3, -21798230507772),(14, 20, -56131954820516),(13, 6, -3674153460624),(12, 6, -9692192396148),(11, 3, -4852043025294),(10, 1, -1618834381903),(9, 8, -42815165857244),(8, 2, -10707756015791),(7, 3, -10319090712381),(6, 1, -3441183610932),(5, 3, -21804177334992),(4, 1, -7269545818469),(3, 2, -14539091636938),(2, 1, -7270536956339),(1, 1, -7270536956339),(0, 1, -7271032525274)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,51,[]⟩,⟨2,29,[]⟩]
def batchB002 : List Choice := [⟨3,18,[]⟩,⟨5,29,[13,14,22]⟩,⟨7,10,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00525

namespace NOTTKernel.R00525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00525

namespace NOTTKernel.R00525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00525

namespace NOTTKernel.R00525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00525

namespace NOTTKernel.R00525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00525

namespace NOTTKernel.R00525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00525

namespace NOTTKernel.R00525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00525

namespace NOTTKernel.R00525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,27],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00525
