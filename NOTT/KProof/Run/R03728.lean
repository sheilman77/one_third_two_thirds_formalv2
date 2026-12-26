import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049091965825,[],[[49337788543830000,7,4,5],[1385787869630000000,1,6],[26504654988810000000,1,7],[2289449851230000000000,5,5,7],[61364957280000000,1,0],[61364957280000000,1,1],[61364957280000000,1,2],[61364957280000000,1,3],[61364957280000000,1,4],[61364957280000000,1,5]]⟩
def wire : List Int := (([8,2,-24502127528677,27,0,0,0,2825863260211,0,0,1,1,0,2819726764483,0,1,0,6136495728,2,1,1,6335467349970,0,1,0,-3509604089759,3,2,1,6329330854242,0,2,2,12272991456,1,-7019208179518,5,2,1,2813590268755,0,1,1,12272991456,7,3,1,6323194358514] ++ ([0,2,5,-10528812269277,3,18409487184,9,2,1,2813590268755,0,1,1,12272991456,11,3,1,6323194358514,0,2,9,-10528812269277,3,18409487184,13,3,1,2807453773027,0,2,9,18409487184,5,18409487184,15,4,1,6317057862786,0,3,13,-14038416359036,11,24545982912,7,24545982912,23,4] ++ [1,156988274147,0,1,7,24664824337468,31,5,1,150851778419,0,2,23,30682478640,15,30831030421835,34,2,1,6684210006165,0,1,2,-697485312390,35,3,1,6678073510437,0,2,34,18409487184,3,-1046227968585,39,4,1,6671937014709,0,2,35,24545982912,7,-1394970624780,43,4,1,6671937014709])) ++ ([0,2,35,24545982912,11,-1394970624780,47,5,1,6665800518981,0,3,43,30682478640,39,30682478640,15,-1743713280975,55,5,1,505730930342,0,2,39,30831030421835,23,-1743713280975,63,6,1,499594434614,0,3,55,36818974368,47,36997236506202,31,-2092455937170,77,4,1,2668874986064,0,1,13,554315147852] ++ ([79,5,1,6178479075823,0,2,77,-17548020448795,15,692893934815,95,6,1,12272991456,0,2,79,36997236506202,31,831472721778,111,6,1,6527221732018,0,2,79,-2092455937170,47,831472721778,127,7,1,361015647651,0,3,111,43163442590569,95,-2441198593365,63,970051508741,183,6,1,144715282691,0,1] ++ [55,2166093885906,191,7,1,138578786963,0,2,183,42955470096,63,2527109533557,255,8,1,0,0,2,191,1108630295704,127,2888125181208])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,183,191,255],27,255,-24502127528677,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2825863260211,0,15463503343636,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨1,2819726764483,0,15457366847908,[(0, 6136495728)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,183,191,255]⟩] [⟨2,6335467349970,0,26004588604369,[(0, -3509604089759)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend [⟨3,6329330854242,0,25992315612913,[(2, 12272991456),(1, -7019208179518)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2813590268755,0,15445093856452,[(1, 12272991456)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6323194358514,0,25973906125729,[(5, -10528812269277),(3, 18409487184)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2813590268755,0,18089422859604,[(1, 12272991456)],[9,11,13,15,31,43,47,63,77,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6323194358514,0,32133975714368,[(9, -10528812269277),(3, 18409487184)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2807453773027,0,18071013372420,[(9, 18409487184),(5, 18409487184)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6317057862786,0,32109429731456,[(13, -14038416359036),(11, 24545982912),(7, 24545982912)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,156988274147,0,1309081788261,[(7, 24664824337468)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,150851778419,0,1278399309621,[(23, 30682478640),(15, 30831030421835)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨12,6684210006165,0,34191665543637,[(2, -697485312390)],[34,35,39,43,47,55,63,111,127,183,191,255]⟩] (HAppend.hAppend [⟨13,6678073510437,0,34173256056453,[(34, 18409487184),(3, -1046227968585)],[35,39,43,47,55,63,111,127,183,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6671937014709,0,34148710073541,[(35, 24545982912),(7, -1394970624780)],[39,47,55,63,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6671937014709,0,40663658814103,[(35, 24545982912),(11, -1394970624780)],[43,47,63,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6665800518981,0,40632976335463,[(43, 30682478640),(39, 30682478640),(15, -1743713280975)],[47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,505730930342,0,3317679651706,[(39, 30831030421835),(23, -1743713280975)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,499594434614,0,3635739829261,[(55, 36818974368),(47, 36997236506202),(31, -2092455937170)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨19,2668874986064,0,19896142645250,[(13, 554315147852)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6178479075823,0,37444163094045,[(77, -17548020448795),(15, 692893934815)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,12272991456,0,446926587843,[(79, 36997236506202),(31, 831472721778)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6527221732018,0,46051567771777,[(79, -2092455937170),(47, 831472721778)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,361015647651,0,2888125181208,[(111, 43163442590569),(95, -2441198593365),(63, 970051508741)],[127,255]⟩] (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨24,144715282691,0,1151585765800,[(55, 2166093885906)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,138578786963,0,1108630295704,[(183, 42955470096),(63, 2527109533557)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(191, 1108630295704),(127, 2888125181208)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(26, 140, 664082844762490),(25, 49, 82126000474415),(24, 9, -10145572823918),(23, 91, 264814568308651),(22, 30, -1004732450877500),(21, 21, -3693741145083),(20, 10, -343215788512900),(19, 2, -47821986812914),(18, 40, -9199407274811),(17, 9, -29640417797072),(16, 20, -657221557428460),(15, 6, -188899564321712),(14, 6, -188899564321712),(13, 3, -90297921220259),(12, 1, -28709216930826),(11, 11, -39596517633761),(10, 3, -20495896163445),(9, 8, -265840912280916),(8, 2, -48930617108618),(7, 3, -94490369175849),(6, 1, -24483718041493),(5, 3, -94490369175849),(4, 1, -24483718041493),(3, 2, -59514657839447),(2, 1, -28011731618436),(1, 1, -24495991032949),(0, 1, -24502127528677)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,5,[]⟩,⟨5,14,[]⟩,⟨7,9,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,45,[1,2]⟩,⟨31,4,[]⟩]
def batchB010 : List Choice := [⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R03728

namespace NOTTKernel.R03728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03728

namespace NOTTKernel.R03728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03728

namespace NOTTKernel.R03728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03728

namespace NOTTKernel.R03728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03728

namespace NOTTKernel.R03728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03728

namespace NOTTKernel.R03728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R03728

namespace NOTTKernel.R03728
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03728
