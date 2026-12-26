import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,21,87],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031878342263,[],[[334620454778800000,4,1,2],[52851495603400000,4,3,4],[249650702661700000,4,5,6],[3628773469560000000,27,8688],[39847927830000000,1,0],[39847927830000000,1,1],[39847927830000000,1,2],[39847927830000000,1,3],[39847927830000000,1,4],[39847927830000000,1,5],[39847927830000000,1,6],[39847927830000000,1,7]]⟩
def wire : List Int := (([8,6,-29235821001549,28,0,0,0,3904255502897,-21772640817360,0,1,1,0,4182350289993,-21772640817360,1,0,-278094787096,2,1,1,310462471248,0,1,0,3593793031649,3,2,1,588557258344,0,2,2,-556189574192,1,7187586063298,5,2,1,7319442242720,-21772640817360,1,1,-6274183905454,7,3,1,3907394922609] ++ ([0,2,5,10236141960333,3,-9956512992795,9,2,1,3611374652377,-21772640817360,1,1,1141951275232,11,3,1,17581620728,0,2,9,10781379094947,3,1712926912848,13,3,1,6748466605104,-21772640817360,2,9,-9411275858181,5,1712926912848,15,4,1,3336419284993,0,3,13,13648189280444,11,-13275350657060,7,2283902550464,21,3] ++ [1,7987242228710,-21772640817360,1,5,-2003399957970,23,4,1,4575194908599,0,2,21,13648189280444,7,-2671199943960,29,4,1,7416266591094,-21772640817360,2,21,2283902550464,13,-2671199943960,31,5,1,4004219270983,0,3,29,17060236600555,23,2854878188080,15,-3338999929950,39,4,1,1225157391672,0,1,7,10728950123748,47,5])) ++ ([1,654181754056,0,2,39,2854878188080,15,13411187654685,55,5,1,1892957377662,0,2,39,-3338999929950,23,13411187654685,63,6,1,1321981740046,0,3,55,3425853825696,47,-4006799915940,31,16093425185622,85,4,1,10298018751007,-21772640817360,1,21,-9243106089188,87,5,1,6885971430896,0,2,85,17060236600555,23,-11553882611485] ++ ([93,5,1,9727043113391,-21772640817360,2,85,2854878188080,29,-11553882611485,95,6,1,6314995793280,0,3,93,20472283920666,87,3425853825696,31,-13864659133782,119,6,1,4203733899959,0,2,87,16093425185622,55,-13864659133782,127,7,1,3632758262343,0,3,119,3996829463312,95,18775662716559,63,-16175435656079,215,6,1,3253213168553] ++ [0,1,87,21796549574058,223,7,1,2682237530937,0,2,215,3996829463312,95,25429307836401,247,7,1,570975637616,0,2,215,18775662716559,119,25429307836401,255,8,1,0,0,3,247,4567805100928,223,21457900247496,127,29062066098744])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,215,223,247,255],28,255,-29235821001549,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3904255502897,-21772640817360,13766197894655,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,4182350289993,-21772640817360,17916180500496,[(0, -278094787096)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,215,223,247,255]⟩] [⟨2,310462471248,0,10172404863006,[(0, 3593793031649)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend [⟨3,588557258344,0,10728594437198,[(2, -556189574192),(1, 7187586063298)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7319442242720,-21772640817360,32699800798886,[(1, -6274183905454)],[5,7,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3907394922609,0,22463658838553,[(5, 10236141960333),(3, -9956512992795)],[7,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3611374652377,-21772640817360,19797046619297,[(1, 1141951275232)],[9,11,13,15,29,31,47,63,93,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,17581620728,0,9015667524350,[(9, 10781379094947),(3, 1712926912848)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6748466605104,-21772640817360,35939207461854,[(9, -9411275858181),(5, 1712926912848)],[13,15,29,31,47,63,93,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3336419284993,0,22291018181410,[(13, 13648189280444),(11, -13275350657060),(7, 2283902550464)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,7987242228710,-21772640817360,43191830738676,[(5, -2003399957970)],[21,23,29,31,55,63,85,87,93,95,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,4575194908599,0,29543641458232,[(21, 13648189280444),(7, -2671199943960)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,7416266591094,-21772640817360,46040292228842,[(21, 2283902550464),(13, -2671199943960)],[29,31,63,93,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,4004219270983,0,28980055628287,[(29, 17060236600555),(23, 2854878188080),(15, -3338999929950)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1225157391672,0,11734708714805,[(7, 10728950123748)],[39,47,55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,654181754056,0,8879830526725,[(39, 2854878188080),(15, 13411187654685)],[47,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,1892957377662,0,16132453803547,[(39, -3338999929950),(23, 13411187654685)],[55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1321981740046,0,12886630442665,[(55, 3425853825696),(47, -4006799915940),(31, 16093425185622)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨18,10298018751007,-21772640817360,62200253992100,[(21, -9243106089188)],[85,87,93,95,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6885971430896,0,45140017391545,[(85, 17060236600555),(23, -11553882611485)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨20,9727043113391,-21772640817360,67359492004563,[(85, 2854878188080),(29, -11553882611485)],[93,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6314995793280,0,46887208083897,[(93, 20472283920666),(87, 3425853825696),(31, -13864659133782)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,4203733899959,0,29997112937329,[(87, 16093425185622),(55, -13864659133782)],[119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3632758262343,0,29062066098744,[(119, 3996829463312),(95, 18775662716559),(63, -16175435656079)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3253213168553,0,23343467817487,[(87, 21796549574058)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2682237530937,0,21457900247496,[(215, 3996829463312),(95, 25429307836401)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,570975637616,0,4567805100928,[(215, 18775662716559),(119, 25429307836401)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 4567805100928),(223, 21457900247496),(127, 29062066098744)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(27, 115, 365728577440161),(26, 17, -57566785057312),(25, 29, -403085483006032),(24, 5, -93353592908652),(23, 69, -1878833509202991),(22, 12, -363243199768267),(21, 24, -940019425487564),(20, 4, -278640348799442),(19, 5, -202336340778942),(18, 1, -68807246558617),(17, 33, -540359366053713),(16, 7, -144321370980961),(15, 11, -180163733578580),(14, 3, -61802680617551),(13, 15, -437181816983034),(12, 3, -178026332594450),(11, 4, -126146441192300),(10, 1, -59564140469429),(9, 8, -234215188762749),(8, 2, -115403694787565),(7, 3, -62689278862209),(6, 1, -50144605330773),(5, 3, -93989530988795),(4, 1, -57560740511459),(3, 2, -48524547269439),(2, 1, -25642027969900),(1, 1, -51286556606005),(0, 1, -51008461818909)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,94,[]⟩]
def batchB001 : List Choice := [⟨3,37,[]⟩,⟨5,39,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,50,[]⟩,⟨11,12,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩]
def batchB010 : List Choice := [⟨29,3,[]⟩,⟨31,2,[]⟩,⟨39,10,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB010))⟩
end NOTTKernel.R03510

namespace NOTTKernel.R03510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03510

namespace NOTTKernel.R03510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03510

namespace NOTTKernel.R03510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03510

namespace NOTTKernel.R03510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03510

namespace NOTTKernel.R03510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03510

namespace NOTTKernel.R03510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03510

namespace NOTTKernel.R03510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03510

namespace NOTTKernel.R03510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB010))
end NOTTKernel.R03510

namespace NOTTKernel.R03510
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,21,87],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03510
