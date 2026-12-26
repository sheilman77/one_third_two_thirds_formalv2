import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050037165063,[],[[384596449121500000,3,4,5,4],[30770177543920000,7,6,7],[153850887719600000000,25,7,20,173],[62546456330000000,1,0],[62546456330000000,1,1],[62546456330000000,1,2],[62546456330000000,1,3],[62546456330000000,1,4],[62546456330000000,1,5],[62546456330000000,1,6],[62546456330000000,1,7]]⟩
def wire : List Int := (([8,1,-22904049392140,21,0,0,0,3127054919454,0,0,1,1,1,3120800273821,0,1,0,6254645633,2,1,1,3120800273821,0,1,0,6254645633,3,2,1,3114545628188,0,2,2,12509291266,1,12509291266,5,2,1,3114545628188,0,1,1,12509291266,7,3,1,4230758443093] ++ [0,2,5,-3348638444715,3,-3348638444715,15,4,1,4224503797460,0,1,7,25018582532,23,4,1,20864608563,0,1,7,16839575338120,31,5,1,14609962930,0,2,23,31273228165,15,21049469172650,47,5,1,8064213643042,0,1,15,-19198549227910,63,6,1,3854319808512,0,2,47,25259363007180]) ++ ([31,-23038259073492,111,6,1,4216148480163,0,1,47,23088390977274,127,7,1,6254645633,0,2,111,29469256841710,63,26936456140153,135,4,1,4224503797460,0,1,7,25018582532,143,5,1,4218249151827,0,2,135,31273228165,15,31273228165,151,5,1,14609962930,0,2,135,21049469172650,23,31273228165] ++ ([159,6,1,8355317297,0,3,151,37527873798,143,25259363007180,31,37527873798,175,6,1,8057958997409,0,2,143,-23038259073492,47,37527873798,191,7,1,3848065162879,0,3,175,29469256841710,159,-26877968919074,63,43782519431,239,7,1,4209893834530,0,2,175,26936456140153,111,43782519431,255,8,1,0] ++ [0,3,239,33679150676240,191,30784521303032,127,50037165064])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255],21,255,-22904049392140,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3127054919454,0,17485054316225,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] [⟨1,3120800273821,0,17478799670592,[(0, 6254645633)],[1,3,5,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3120800273821,0,17478799670592,[(0, 6254645633)],[2,3,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] [⟨3,3114545628188,0,17466290379326,[(2, 12509291266),(1, 12509291266)],[3,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3114545628188,0,17466290379326,[(1, 12509291266)],[5,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4230758443093,0,20814928824041,[(5, -3348638444715),(3, -3348638444715)],[7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4224503797460,0,24993549430406,[(7, 25018582532)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,20864608563,0,3975353485921,[(7, 16839575338120)],[23,31,63,127,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,14609962930,0,3944080257756,[(23, 31273228165),(15, 21049469172650)],[31,63,127,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,8064213643042,0,52245856312397,[(15, -19198549227910)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,3854319808512,0,26986493305217,[(47, 25259363007180),(31, -23038259073492)],[63,127,191,255]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4216148480163,0,29519294006774,[(47, 23088390977274)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,6254645633,0,50037165064,[(111, 29469256841710),(63, 26936456140153)],[127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4224503797460,0,24993549430406,[(7, 25018582532)],[135,143,151,159,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,4218249151827,0,29165915391138,[(135, 31273228165),(15, 31273228165)],[143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,14609962930,0,3944080257756,[(135, 21049469172650),(23, 31273228165)],[151,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,8355317297,0,3906552383958,[(151, 37527873798),(143, 25259363007180),(31, 37527873798)],[159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,8057958997409,0,60253778144742,[(143, -23038259073492),(47, 37527873798)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3848065162879,0,30784521303032,[(175, 29469256841710),(159, -26877968919074),(63, 43782519431)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨19,4209893834530,0,33679150676240,[(175, 26936456140153),(111, 43782519431)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 33679150676240),(191, 30784521303032),(127, 50037165064)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239]⟩
def initial : Sparse.Cells := [(20, 60, 294800552068260),(19, 12, -255802864875624),(18, 36, -984026925652494),(17, 9, -431405126991114),(16, 18, -92194348877568),(15, 6, -43567534435335),(14, 6, -157065792535554),(13, 3, -78626715952272),(12, 12, 21637321591578),(11, 3, -66957190704180),(10, 9, -242241363490749),(9, 3, -136222363636002),(8, 6, -43567534435335),(7, 3, -28183045685508),(6, 3, -78626715952272),(5, 3, -78701771699868),(4, 1, -22885285455241),(3, 2, -45770570910482),(2, 1, -22897794746507),(1, 1, -22897794746507),(0, 1, -22904049392140)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,25,[]⟩,⟨2,24,[]⟩,⟨3,23,[]⟩]
def batchB003 : List Choice := [⟨5,23,[]⟩,⟨7,22,[]⟩,⟨15,4,[]⟩,⟨23,21,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨135,4,[]⟩,⟨143,0,[]⟩,⟨151,4,[]⟩,⟨159,1,[]⟩]
def batchB016 : List Choice := [⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB016))⟩
end NOTTKernel.R07822

namespace NOTTKernel.R07822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07822

namespace NOTTKernel.R07822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07822

namespace NOTTKernel.R07822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07822

namespace NOTTKernel.R07822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07822

namespace NOTTKernel.R07822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07822

namespace NOTTKernel.R07822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07822

namespace NOTTKernel.R07822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB016))
end NOTTKernel.R07822

namespace NOTTKernel.R07822
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07822
