import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,3,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005389865978,[],[[202696076653300000,0,3,4],[308133138901800000,0,4,5],[446239012139600000,0,5,6],[174895876700000,7,4,5],[2499714876400000,4,5,6],[19341549330950000000,25,6,20,157],[7699808540000000,1,0],[7699808540000000,1,1],[7699808540000000,1,2],[7699808540000000,1,3],[7699808540000000,1,4],[7699808540000000,1,5],[7699808540000000,1,6]]⟩
def wire : List Int := (([7,1,-6243701565138,23,0,0,0,392220852595,0,0,1,1,1,391450871741,0,1,0,769980854,2,1,1,391450871741,0,1,0,769980854,3,2,1,396847720333,0,2,2,-10793697184,1,-10793697184,5,2,1,392500683318,0,1,1,-2099623154,7,3,1,397897531910] ++ [0,2,5,-16190545776,3,-3149434731,15,4,1,397127551056,0,1,7,3079923416,23,4,1,375290926371,0,1,7,2117387188689,31,5,1,374520945517,0,2,23,3849904270,15,113033027695,35,3,1,386750385955,0,1,3,3111623392152,39,4,1,387800197532,0,2,35,-4199246308]) ++ ([7,3121720726530,47,5,1,387030216678,0,2,39,3849904270,15,3131818060908,55,5,1,365193591993,0,2,39,2139993794228,23,50486671890,63,6,1,364423611139,0,3,55,4619885124,47,135639633234,31,60584006268,69,3,1,28077072179,0,1,5,5555660954813,71,4,1,33473920771,0,2] ++ ([69,-21587394368,7,5920084565952,79,5,1,32703939917,0,2,71,3849904270,15,6284508177091,87,5,1,10867315232,0,2,71,2139993794228,23,6284508177091,95,6,1,10097334378,0,3,87,4619885124,79,135639633234,31,6648931788230,103,5,1,23376586393,0,2,71,3131818060908,39,1822118055695,111,6] ++ [1,22606605539,0,3,103,4619885124,79,3141915395286,47,2186541666834,119,6,1,769980854,0,3,103,2162600399767,87,60584006268,55,2186541666834,127,7,1,0,0,4,119,5389865978,111,158246238773,95,70681340646,63,2550965277973])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,35,39,47,55,63,69,71,79,87,95,103,111,119,127],23,127,-6243701565138,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,392220852595,0,2710142047276,[],[0,1,2,3,5,7,15,23,31,35,39,47,55,63,69,71,79,87,95,103,111,119,127]⟩] [⟨1,391450871741,0,2709372066422,[(0, 769980854)],[1,3,5,7,15,23,31,35,39,47,55,63,69,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,391450871741,0,2713719103437,[(0, 769980854)],[2,3,7,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,396847720333,0,2724512800621,[(2, -10793697184),(1, -10793697184)],[3,7,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,392500683318,0,2711471689576,[(1, -2099623154)],[5,7,15,23,31,39,47,55,63,69,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,397897531910,0,2727662235352,[(5, -16190545776),(3, -3149434731)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,397127551056,0,2724582311936,[(7, 3079923416)],[15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,375290926371,0,2242418204702,[(7, 2117387188689)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,374520945517,0,2611549284241,[(23, 3849904270),(15, 113033027695)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,386750385955,0,1980784933284,[(3, 3111623392152)],[35,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,387800197532,0,1984984179592,[(35, -4199246308),(7, 3121720726530)],[39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,387030216678,0,2344787905607,[(39, 3849904270),(15, 3131818060908)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,365193591993,0,2191931532812,[(39, 2139993794228),(23, 50486671890)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,364423611139,0,2550965277973,[(55, 4619885124),(47, 135639633234),(31, 60584006268)],[63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,28077072179,0,188583483782,[(5, 5555660954813)],[69,71,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,33473920771,0,210170878150,[(69, -21587394368),(7, 5920084565952)],[71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,32703939917,0,206320973880,[(71, 3849904270),(15, 6284508177091)],[79,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,10867315232,0,65973872246,[(71, 2139993794228),(23, 6284508177091)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,10097334378,0,70681340646,[(87, 4619885124),(79, 135639633234),(31, 6648931788230)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,23376586393,0,162866123897,[(71, 3131818060908),(39, 1822118055695)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,22606605539,0,158246238773,[(103, 4619885124),(79, 3141915395286),(47, 2186541666834)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,769980854,0,5389865978,[(103, 2162600399767),(87, 60584006268),(55, 2186541666834)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(119, 5389865978),(111, 158246238773),(95, 70681340646),(63, 2550965277973)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,35,39,47,55,63,69,71,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(22, 90, 66104633078229),(21, 24, 37580824130425),(20, 24, 17061174787558),(19, 9, 4209776110088),(18, 20, 21680047671003),(17, 7, 13265014953891),(16, 7, -1622482401760),(15, 4, -1725675134749),(14, 1, -689370252625),(13, 22, -71679542953107),(12, 8, -17273791910005),(11, 8, -25053438988560),(10, 5, -15702411277270),(9, 2, -6284203778632),(8, 6, -30837892239014),(7, 3, -12422809619545),(6, 3, -18765731415364),(5, 3, -18774971185612),(4, 1, -6245031207438),(3, 2, -12507450562936),(2, 1, -6242931584284),(1, 1, -6242931584284),(0, 1, -6243701565138)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,96,[84,88]⟩]
def batchB001 : List Choice := [⟨2,69,[60,64]⟩]
def batchB002 : List Choice := [⟨3,41,[32,36]⟩,⟨5,31,[21,26]⟩,⟨7,21,[15,20]⟩]
def batchB005 : List Choice := [⟨15,12,[6,8,11]⟩,⟨23,5,[4]⟩,⟨31,6,[4,5]⟩,⟨35,10,[1,6]⟩,⟨39,4,[1]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,36,[1,2,3,11,16,25,29,33,35]⟩,⟨71,4,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩]
def batchB019 : List Choice := [⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB019)))⟩
end NOTTKernel.R07642

namespace NOTTKernel.R07642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07642

namespace NOTTKernel.R07642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07642

namespace NOTTKernel.R07642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07642

namespace NOTTKernel.R07642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07642

namespace NOTTKernel.R07642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07642

namespace NOTTKernel.R07642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07642

namespace NOTTKernel.R07642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07642

namespace NOTTKernel.R07642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07642

namespace NOTTKernel.R07642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB019)))
end NOTTKernel.R07642

namespace NOTTKernel.R07642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,3,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07642
