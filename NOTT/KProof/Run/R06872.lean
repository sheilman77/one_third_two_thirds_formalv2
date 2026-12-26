import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021786476992,[],[[246504331396000000,4,3,4],[37125275954610000,7,4,5],[1357385776619000000000,5,5,7],[5495074755950000,25,6,20000,159707],[117757090942050000000,25,7,20,173],[27233096240000000,1,0],[27233096240000000,1,1],[27233096240000000,1,2],[27233096240000000,1,3],[27233096240000000,1,4],[27233096240000000,1,5],[27233096240000000,1,6],[27233096240000000,1,7]]⟩
def wire : List Int := (([8,1,-19181763488992,25,0,0,0,2486829790950,0,0,1,1,1,2484106481326,0,1,0,2723309624,2,1,1,2484106481326,0,1,0,2723309624,3,2,1,2660838324959,0,2,2,-353463687266,1,-353463687266,5,2,1,4940972835430,0,1,1,-4913732708208,7,3,1,5117704679063] ++ ([0,2,5,-530195530899,3,-7370599062312,11,3,1,13616548119,0,1,3,7941665330520,15,4,1,2470482902223,0,2,11,-9827465416416,7,10588887107360,21,3,1,2588561357197,0,1,5,7057234434699,23,4,1,2765293200830,0,2,21,-706927374532,7,9409645912932,31,5,1,118071423990,0,2] ++ [23,13236108884200,15,11762057391165,37,3,1,5936005568029,0,1,5,-2985098197797,39,4,1,6112737411662,0,2,37,-706927374532,7,-3980130930396,47,5,1,3465515634822,0,2,39,13236108884200,15,-4975163662995,53,4,1,3583594089796,0,2,37,9409645912932,21,-3980130930396,55,5,1,3760325933429,0,3])) ++ ([53,-883659218165,39,11762057391165,23,-4975163662995,63,6,1,1113104156589,0,3,55,15883330661040,47,14114468869398,31,-5970196395594,79,5,1,2357858097480,0,1,15,563124023715,95,6,1,5446619247,0,2,79,14114468869398,31,675748828458,111,6,1,3352890830079,0,2,79,-5970196395594,47,675748828458,127,7] ++ ([1,1000479351846,0,3,111,16466880347631,95,-6965229128193,63,788373633201,175,6,1,2465036282976,0,1,47,6002876111076,191,7,1,112624804743,0,2,175,16466880347631,63,7003355462922,239,7,1,2352411478233,0,2,175,788373633201,111,7003355462922,255,8,1,0,0,3,239,18819291825864,191,900998437944] ++ [127,8003834814768])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,175,191,239,255],25,255,-19181763488992,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2486829790950,0,11239871442660,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,175,191,239,255]⟩] [⟨1,2484106481326,0,11237148133036,[(0, 2723309624)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,2484106481326,0,11237148133036,[(0, 2723309624)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨3,2660838324959,0,11590611820302,[(2, -353463687266),(1, -353463687266)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4940972835430,0,21300770459400,[(1, -4913732708208)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5117704679063,0,24065299013558,[(5, -530195530899),(3, -7370599062312)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,13616548119,0,3648946489782,[(3, 7941665330520)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2470482902223,0,13476411906198,[(11, -9827465416416),(7, 10588887107360)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2588561357197,0,14243536024701,[(5, 7057234434699)],[21,23,31,53,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2765293200830,0,14950463399233,[(21, -706927374532),(7, 9409645912932)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,118071423990,0,1714354515033,[(23, 13236108884200),(15, 11762057391165)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,5936005568029,0,32313671256673,[(5, -2985098197797)],[37,39,47,53,55,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,6112737411662,0,35254931654464,[(37, -706927374532),(7, -3980130930396)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3465515634822,0,22018822770264,[(39, 13236108884200),(15, -4975163662995)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,3583594089796,0,22904025343741,[(37, 9409645912932),(21, -3980130930396)],[53,55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3760325933429,0,23787684561906,[(53, -883659218165),(39, 11762057391165),(23, -4975163662995)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1113104156589,0,7904353900866,[(55, 15883330661040),(47, 14114468869398),(31, -5970196395594)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,2357858097480,0,15153074555973,[(15, 563124023715)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,5446619247,0,1038605686575,[(79, 14114468869398),(31, 675748828458)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3352890830079,0,24470715162399,[(79, -5970196395594),(47, 675748828458)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,1000479351846,0,8003834814768,[(111, 16466880347631),(95, -6965229128193),(63, 788373633201)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,2465036282976,0,17367878785575,[(47, 6002876111076)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,112624804743,0,900998437944,[(175, 16466880347631),(63, 7003355462922)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨23,2352411478233,0,18819291825864,[(175, 788373633201),(111, 7003355462922)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 18819291825864),(191, 900998437944),(127, 8003834814768)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(24, 116, 246939653054914),(23, 23, -310454257413183),(22, 37, 26195974931345),(21, 9, -125558984165298),(20, 56, -383197468289056),(19, 14, -290037612427602),(18, 14, -55716517669362),(17, 5, -86683500740772),(16, 28, -192540916993852),(15, 10, -199400705971804),(14, 2, -38683894555714),(13, 9, -179584869164982),(12, 4, -118154365527460),(11, 1, -27077871085373),(10, 9, -45687100731702),(9, 4, -67942702364980),(8, 1, -17035538452877),(7, 5, -89499120859347),(6, 2, -23181677072228),(5, 3, -78429174276367),(4, 1, -24092772887576),(3, 2, -39065007733268),(2, 1, -19179040179368),(1, 1, -19179040179368),(0, 1, -19181763488992)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,23,[]⟩,⟨2,24,[]⟩,⟨3,20,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩]
def batchB005 : List Choice := [⟨11,20,[]⟩,⟨15,6,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R06872

namespace NOTTKernel.R06872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06872

namespace NOTTKernel.R06872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06872

namespace NOTTKernel.R06872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06872

namespace NOTTKernel.R06872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06872

namespace NOTTKernel.R06872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06872

namespace NOTTKernel.R06872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R06872

namespace NOTTKernel.R06872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06872
