import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,15,15,31,5],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1220177881062987482379013,[],[[7407919593252286459632100000,4,5,6],[5343137588370604244028190000,7,6,7],[499146241758100000,24,7,1214711769170000,9492800247880647],[6832639866082514002620000000,1,0],[6832639866082514002620000000,1,1],[6832639866082514002620000000,1,2],[6832639866082514002620000000,1,3],[6832639866082514002620000000,1,4],[6832639866082514002620000000,1,5],[6832639866082514002620000000,1,6],[6832639866082514002620000000,1,7]]⟩
def wire : List Int := (([8,0,-36652426636354,20,0,0,1,5036461667867,0,0,1,1,1,5030836761581,0,1,0,5624906286,3,2,1,5025211855295,0,1,1,11249812572,5,2,1,6118505656587,0,1,1,-2175337790012,7,3,1,6112880750301,0,2,5,16874718858,3,-3263006685018,11,3,1,5019586949009] ++ [0,1,3,16874718858,15,4,1,6151652923230,0,2,11,-4528263896884,7,-155088691716,31,5,1,6190425096159,0,1,15,-193860864645,47,5,1,5491780948517,0,1,15,3299359873565,63,6,1,5530553121446,0,2,47,-232633037574,31,3959231848278,95,6,1,1258271705373,0,1,31,29592920344716]) ++ ([127,7,1,598399730660,0,2,95,4619103822991,63,34525073735502,133,3,1,5520105925927,0,1,5,1795199191980,135,4,1,5514481019641,0,2,133,22499625144,7,2393598922640,143,5,1,5553253192570,0,2,135,-193860864645,15,2991998653300,159,6,1,5592025365499,0,2,143,-232633037574,31,3590398383960] ++ [175,6,1,4893381217857,0,2,143,3959231848278,47,3590398383960,191,7,1,4932153390786,0,3,175,-271405210503,159,4619103822991,63,4188798114620,223,7,1,659871974713,0,2,159,34525073735502,95,4188798114620,255,8,1,0,0,3,223,5278975797704,191,39457227126288,127,4787197845280]))
def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,95,127,133,135,143,159,175,191,223,255],20,255,-36652426636354,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5036461667867,0,34310846689174,[],[0,1,3,5,7,11,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩] [⟨1,5030836761581,0,34305221782888,[(0, 5624906286)],[1,3,5,7,11,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,5025211855295,0,34293971970316,[(1, 11249812572)],[3,7,11,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,6118505656587,0,38667147175484,[(1, -2175337790012)],[5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨4,6112880750301,0,38650272456626,[(5, 16874718858),(3, -3263006685018)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5019586949009,0,34277097251458,[(3, 16874718858)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,6151652923230,0,38805361148342,[(11, -4528263896884),(7, -155088691716)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6190425096159,0,38999222012987,[(15, -193860864645)],[31,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,5491780948517,0,39079638543208,[(15, 3299359873565)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5530553121446,0,39312271580782,[(47, -232633037574),(31, 3959231848278)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1258271705373,0,9406301668271,[(31, 29592920344716)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,598399730660,0,4787197845280,[(95, 4619103822991),(63, 34525073735502)],[127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5520105925927,0,39400055256131,[(5, 1795199191980)],[133,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,5514481019641,0,39377555630987,[(133, 22499625144),(7, 2393598922640)],[135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5553253192570,0,39571416495632,[(135, -193860864645),(15, 2991998653300)],[143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5592025365499,0,39804049533206,[(143, -232633037574),(31, 3590398383960)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,4893381217857,0,39185821915785,[(143, 3959231848278),(47, 3590398383960)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4932153390786,0,39457227126288,[(175, -271405210503),(159, 4619103822991),(63, 4188798114620)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,659871974713,0,5278975797704,[(159, 34525073735502),(95, 4188798114620)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 5278975797704),(191, 39457227126288),(127, 4787197845280)],[255]⟩]))))))).toArray,[0,1,3,5,7,11,15,31,47,63,95,127,133,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(19, 45, 191855806303149),(18, 12, -42726427807425),(17, 24, -788042107233306),(16, 9, -298423870798584),(15, 9, -334054722328326),(14, 6, -222687594778137),(13, 3, -110921066261412),(12, 1, -37026940328100),(11, 9, -30781599867000),(10, 3, -31963763442477),(9, 6, -219825590306508),(8, 3, -110262862261995),(7, 3, -120742524476625),(6, 3, -120160941882690),(5, 1, -36618677198638),(4, 2, -78703823403736),(3, 1, -38822139520080),(2, 1, -36635551917496),(1, 1, -36646801730068),(0, 1, -36652426636354)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10961

namespace NOTTKernel.R10961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10961

namespace NOTTKernel.R10961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10961

namespace NOTTKernel.R10961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10961

namespace NOTTKernel.R10961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10961

namespace NOTTKernel.R10961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10961

namespace NOTTKernel.R10961
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,15,15,31,5],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10961
