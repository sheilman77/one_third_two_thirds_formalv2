import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,15,255],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038244858669,[],[[50000000000000000,7,6,7],[30931586873750000000,1,8],[1911090741366000000000,5,7,8],[42494287410000000,1,0],[42494287410000000,1,1],[42494287410000000,1,2],[42494287410000000,1,3],[42494287410000000,1,4],[42494287410000000,1,5],[42494287410000000,1,6],[42494287410000000,1,7]]⟩
def wire : List Int := (([9,2,-30578587230622,28,0,0,0,3127154117303,0,0,1,1,0,3122904688562,0,1,0,4249428741,2,1,1,3122904688562,0,1,0,4249428741,3,2,1,3118655259821,0,2,2,8498857482,1,8498857482,5,2,1,3118655259821,0,1,1,8498857482,7,3,1,3114405831080] ++ ([0,2,5,12748286223,3,12748286223,9,2,1,3118655259821,0,1,1,8498857482,11,3,1,3114405831080,0,2,9,12748286223,3,12748286223,13,3,1,3114405831080,0,2,9,12748286223,5,12748286223,15,4,1,6263997143705,0,3,13,-12598365250500,11,-12598365250500,7,-12598365250500,23,4] ++ [1,3110156402339,0,1,7,16997714964,31,5,1,6259747714964,0,2,23,-15747956563125,15,21247143705,34,2,1,3118655259821,0,1,2,8498857482,35,3,1,3114405831080,0,2,34,12748286223,3,12748286223,39,4,1,3110156402339,0,2,35,16997714964,7,16997714964,43,4,1,3110156402339])) ++ ([0,2,35,16997714964,11,16997714964,47,5,1,6259747714964,0,3,43,-15747956563125,39,-15747956563125,15,21247143705,55,5,1,3105906973598,0,2,39,21247143705,23,21247143705,63,6,1,6255498286223,0,3,55,-18897547875750,47,25496572446,31,25496572446,95,6,1,12748286223,0,1,31,37481996572446] ++ ([127,7,1,8498857482,0,2,95,29746001187,63,43728996001187,143,5,1,7437566232232,0,1,15,-5867845442635,159,6,1,7433316803491,0,2,143,25496572446,31,-7041414531162,175,6,1,7433316803491,0,2,143,25496572446,47,-7041414531162,191,7,1,7429067374750,0,3,175,29746001187,159,29746001187] ++ [63,-8214983619689,223,7,1,1186317374750,0,2,159,43728996001187,95,-8214983619689,255,8,1,1182067946009,0,3,223,33995429928,191,49975995429928,127,-9388552708216,511,9,1,0,0,1,255,10638611514081])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511],28,511,-30578587230622,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3127154117303,0,23056339103783,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend [⟨1,3122904688562,0,23052089675042,[(0, 4249428741)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511]⟩] [⟨2,3122904688562,0,23052089675042,[(0, 4249428741)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,3118655259821,0,23043590817560,[(2, 8498857482),(1, 8498857482)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3118655259821,0,23043590817560,[(1, 8498857482)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3114405831080,0,23030842531337,[(5, 12748286223),(3, 12748286223)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3118655259821,0,26197431558926,[(1, 8498857482)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3114405831080,0,26184683272703,[(9, 12748286223),(3, 12748286223)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3114405831080,0,26184683272703,[(9, 12748286223),(5, 12748286223)],[13,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6263997143705,0,38783048523203,[(13, -12598365250500),(11, -12598365250500),(7, -12598365250500)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3110156402339,0,23013844816373,[(7, 16997714964)],[23,31,55,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6259747714964,0,38761801379498,[(23, -15747956563125),(15, 21247143705)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3118655259821,0,26132500076194,[(2, 8498857482)],[34,35,39,43,47,55,63,127,175,191,255,511]⟩] [⟨13,3114405831080,0,26119751789971,[(34, 12748286223),(3, 12748286223)],[35,39,43,47,55,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3110156402339,0,26102754075007,[(35, 16997714964),(7, 16997714964)],[39,47,55,63,127,175,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,3110156402339,0,29256594816373,[(35, 16997714964),(11, 16997714964)],[43,47,63,127,175,191,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,6259747714964,0,45004551379498,[(43, -15747956563125),(39, -15747956563125),(15, 21247143705)],[47,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3105906973598,0,26081506931302,[(39, 21247143705),(23, 21247143705)],[55,63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,6255498286223,0,44979054807052,[(55, -18897547875750),(47, 25496572446),(31, 25496572446)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,12748286223,0,1279804807052,[(31, 37481996572446)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,8498857482,0,1250058805865,[(95, 29746001187),(63, 43728996001187)],[127,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,7437566232232,0,54427099517642,[(15, -5867845442635)],[143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,7433316803491,0,54401602945196,[(143, 25496572446),(31, -7041414531162)],[159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,7433316803491,0,60644352945196,[(143, 25496572446),(47, -7041414531162)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,7429067374750,0,60614606944009,[(175, 29746001187),(159, 29746001187),(63, -8214983619689)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1186317374750,0,10672606944009,[(159, 43728996001187),(95, -8214983619689)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1182067946009,0,10638611514081,[(223, 33995429928),(191, 49975995429928),(127, -9388552708216)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨27,0,0,0,[(255, 10638611514081)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(27, 168, 680631075592072),(26, 168, -1106655658773536),(25, 30, -284405568848380),(24, 87, -4541995324660302),(23, 28, -1433228993049972),(22, 19, -953299816712481),(21, 8, -392154410810488),(20, 51, -150370042447414),(19, 11, -71591856341873),(18, 40, -1828265232166078),(17, 9, -274633612195563),(16, 20, -900450264195812),(15, 6, -183216557659272),(14, 6, -183216557659272),(13, 3, -91659271974528),(12, 1, -30565838944399),(11, 11, -483893818638779),(10, 3, -91608278829636),(9, 8, -345211647269408),(8, 2, -61106181316352),(7, 3, -91659271974528),(6, 1, -30565838944399),(5, 3, -91659271974528),(4, 1, -30565838944399),(3, 2, -61131677888798),(2, 1, -30574337801881),(1, 1, -30574337801881),(0, 1, -30578587230622)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,14,[]⟩,⟨3,12,[]⟩,⟨5,11,[]⟩,⟨7,9,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨34,4,[]⟩]
def batchB011 : List Choice := [⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB011)⟩
end NOTTKernel.R04020

namespace NOTTKernel.R04020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04020

namespace NOTTKernel.R04020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04020

namespace NOTTKernel.R04020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04020

namespace NOTTKernel.R04020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04020

namespace NOTTKernel.R04020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04020

namespace NOTTKernel.R04020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB011)
end NOTTKernel.R04020

namespace NOTTKernel.R04020
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,15,255],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04020
