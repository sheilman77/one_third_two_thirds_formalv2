import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10094139475912,[],[[50000000000000000,7,4,5],[29700275383610000000,1,7],[2041739896128000000000,5,5,7],[117674344890000000,1,0],[117674344890000000,1,1],[117674344890000000,1,2],[117674344890000000,1,3],[117674344890000000,1,4],[117674344890000000,1,5],[117674344890000000,1,6]]⟩
def wire : List Int := (([8,2,-26575221911181,25,0,0,0,3052399579784,0,0,1,1,0,3040632145295,0,1,0,11767434489,2,1,1,6325122041423,0,1,0,-3272722461639,3,2,1,6313354606934,0,2,2,23534868978,1,-6545444923278,5,2,1,3028864710806,0,1,1,23534868978,7,3,1,6301587172445] ++ ([0,2,5,-9818167384917,3,35302303467,9,2,1,3028864710806,0,1,1,23534868978,11,3,1,6301587172445,0,2,9,-9818167384917,3,35302303467,13,3,1,3017097276317,0,2,9,35302303467,5,35302303467,15,4,1,6289819737956,0,3,13,-13090889846556,11,47069737956,7,47069737956,23,4] ++ [1,47069737956,0,1,7,25018069737956,31,5,1,35302303467,0,2,23,58837172445,15,31272587172445,34,2,1,7229874814678,0,1,2,-1809505546510,35,3,1,7218107380189,0,2,34,35302303467,3,-2714258319765,39,4,1,7206339945700,0,2,35,47069737956,7,-3619011093020,43,4,1,7206339945700])) ++ ([0,2,35,47069737956,11,-3619011093020,47,5,1,7194572511211,0,3,43,58837172445,39,58837172445,15,-4523763866275,55,5,1,951822511211,0,2,39,31272587172445,23,-4523763866275,63,6,1,940055076722,0,3,55,70604606934,47,37527104606934,31,-5428516639530,79,5,1,6278052303467,0,1,15,58837172445] ++ ([95,6,1,23534868978,0,2,79,37527104606934,31,70604606934,111,6,1,7182805076722,0,2,79,-5428516639530,47,70604606934,127,7,1,928287642233,0,3,111,43781622041423,95,-6333269412785,63,82372041423,239,7,1,6254517434489,0,1,111,6498013495631,255,8,1,0,0,2,239,50036139475912] ++ [127,7426301137864])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,239,255],25,255,-26575221911181,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3052399579784,0,16457678160964,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,239,255]⟩] [⟨1,3040632145295,0,16445910726475,[(0, 11767434489)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,6325122041423,0,26299380414859,[(0, -3272722461639)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,6313354606934,0,26275845545881,[(2, 23534868978),(1, -6545444923278)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3028864710806,0,16422375857497,[(1, 23534868978)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6301587172445,0,26240543242414,[(5, -9818167384917),(3, 35302303467)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3028864710806,0,19380635961369,[(1, 23534868978)],[9,11,13,15,31,43,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6301587172445,0,32483293242414,[(9, -9818167384917),(3, 35302303467)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3017097276317,0,19345333657902,[(9, 35302303467),(5, 35302303467)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6289819737956,0,32436223504458,[(13, -13090889846556),(11, 47069737956),(7, 47069737956)],[15,31,47,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,47069737956,0,1222473504458,[(7, 25018069737956)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,35302303467,0,1163636332013,[(23, 58837172445),(15, 31272587172445)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,7229874814678,0,38934237000089,[(2, -1809505546510)],[34,35,39,43,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,7218107380189,0,38898934696622,[(34, 35302303467),(3, -2714258319765)],[35,39,43,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,7206339945700,0,38851864958666,[(35, 47069737956),(7, -3619011093020)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,7206339945700,0,45094614958666,[(35, 47069737956),(11, -3619011093020)],[43,47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,7194572511211,0,45035777786221,[(43, 58837172445),(39, 58837172445),(15, -4523763866275)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,951822511211,0,7579277786221,[(39, 31272587172445),(23, -4523763866275)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,940055076722,0,7508673179287,[(55, 70604606934),(47, 37527104606934),(31, -5428516639530)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6278052303467,0,38620136332013,[(15, 58837172445)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,23534868978,0,1093031725079,[(79, 37527104606934),(31, 70604606934)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,7182805076722,0,51207923179287,[(79, -5428516639530),(47, 70604606934)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,928287642233,0,7426301137864,[(111, 43781622041423),(95, -6333269412785),(63, 82372041423)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨23,6254517434489,0,50036139475912,[(111, 6498013495631)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 50036139475912),(127, 7426301137864)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(24, 115, 1055311171652469),(23, 28, -869626564514780),(22, 87, -122162368152455),(21, 28, -1051570942392448),(20, 19, -27045545173216),(19, 8, -276879481073328),(18, 40, -152394060560640),(17, 9, -60022939153702),(16, 20, -732675420341560),(15, 6, -209920588513906),(14, 6, -209920588513906),(13, 3, -99983973159205),(12, 1, -31657449919330),(11, 11, -51159551631634),(10, 3, -24166582075641),(9, 8, -277350178452888),(8, 2, -53009234608494),(7, 3, -99220791289509),(6, 1, -26539919607714),(5, 3, -99220791289509),(4, 1, -26539919607714),(3, 2, -62933308903812),(2, 1, -29847944372820),(1, 1, -26563454476692),(0, 1, -26575221911181)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨9,5,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩]
def batchB012 : List Choice := [⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R03804

namespace NOTTKernel.R03804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03804

namespace NOTTKernel.R03804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03804

namespace NOTTKernel.R03804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03804

namespace NOTTKernel.R03804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03804

namespace NOTTKernel.R03804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03804

namespace NOTTKernel.R03804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R03804

namespace NOTTKernel.R03804
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03804
