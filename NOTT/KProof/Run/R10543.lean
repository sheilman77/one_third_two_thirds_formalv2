import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026255826873,[],[[50000000000000000,7,6,7],[805677777778000000000,5,7,8],[20971611111110000000,32,8,200,1849,9245,3],[29173140970000000,1,0],[29173140970000000,1,1],[29173140970000000,1,2],[29173140970000000,1,3],[29173140970000000,1,4],[29173140970000000,1,5],[29173140970000000,1,6],[29173140970000000,1,7],[29173140970000000,1,8]]⟩
def wire : List Int := (([9,7,-37277746013381,18,0,0,0,4220578049095,0,0,1,1,0,4217660734998,0,1,0,2917314097,2,1,0,4217660734998,0,1,0,2917314097,3,2,1,4214743420901,0,2,2,5834628194,1,5834628194,5,2,1,4214743420901,0,1,1,5834628194,7,3,1,4211826106804] ++ [0,2,5,8751942291,3,8751942291,15,4,1,4208908792707,0,1,7,11669256388,31,5,1,6254419256388,0,1,15,-10227552318405,39,4,1,4208908792707,0,1,7,11669256388,47,5,1,4205991478610,0,2,39,14586570485,15,14586570485,63,6,1,6251501942291,0,2,47,-12273062782086]) ++ ([31,17503884582,95,6,1,8751942291,0,1,31,37474003884582,127,7,1,5834628194,0,2,95,20421198679,63,43719671198679,159,6,1,9640146386735,0,1,31,-20314362782082,191,7,1,9637229072638,0,2,159,20421198679,63,-23700089912429,223,7,1,3394479072638,0,2,159,43719671198679,95,-23700089912429] ++ [255,8,1,3391561758541,0,3,223,23338512776,191,49965338512776,127,-27085817042776,511,9,1,0,0,1,255,30524055826869]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,511],18,511,-37277746013381,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4220578049095,0,30734284689919,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,511]⟩] [⟨1,4217660734998,0,30731367375822,[(0, 2917314097)],[1,3,5,7,15,31,39,47,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,4217660734998,0,30731367375822,[(0, 2917314097)],[2,3,7,15,31,39,47,63,95,127,159,191,223,255,511]⟩] [⟨3,4214743420901,0,30725532747628,[(2, 5834628194),(1, 5834628194)],[3,7,15,31,39,47,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4214743420901,0,30725532747628,[(1, 5834628194)],[5,7,15,31,39,47,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4211826106804,0,30716780805337,[(5, 8751942291),(3, 8751942291)],[7,15,31,39,47,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4208908792707,0,30705111548949,[(7, 11669256388)],[15,31,47,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6254419256388,0,40932663867354,[(15, -10227552318405)],[31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4208908792707,0,34899433771171,[(7, 11669256388)],[39,47,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,4205991478610,0,34884847200686,[(39, 14586570485),(15, 14586570485)],[47,63,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6251501942291,0,47157909982772,[(47, -12273062782086),(31, 17503884582)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,8751942291,0,3458659982772,[(31, 37474003884582)],[95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,5834628194,0,3438238784093,[(95, 20421198679),(63, 43719671198679)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,9640146386735,0,74267065538324,[(31, -20314362782082)],[159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,9637229072638,0,80489394339645,[(159, 20421198679),(63, -23700089912429)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,3394479072638,0,30547394339645,[(159, 43719671198679),(95, -23700089912429)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,3391561758541,0,30524055826869,[(223, 23338512776),(191, 49965338512776),(127, -27085817042776)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨17,0,0,0,[(255, 30524055826869)],[511]⟩])))))).toArray,[3,5,7,15,31,39,47,63,95,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(17, 30, 85181493629460),(16, 30, -830540181176610),(15, 6, -173319083978646),(14, 12, -856029167957292),(13, 3, -203371463918694),(12, 12, -75886217957328),(11, 3, -30006363918702),(10, 9, -439418158422774),(9, 6, -223403917811556),(8, 3, -111745718617233),(7, 3, -142428375572448),(6, 3, -111745718617233),(5, 3, -111780726386397),(4, 1, -37268994071090),(3, 2, -74537988142180),(2, 1, -37274828699284),(1, 1, -37274828699284),(0, 1, -37277746013381)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10543

namespace NOTTKernel.R10543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10543

namespace NOTTKernel.R10543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10543

namespace NOTTKernel.R10543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10543

namespace NOTTKernel.R10543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10543

namespace NOTTKernel.R10543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10543

namespace NOTTKernel.R10543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10543
