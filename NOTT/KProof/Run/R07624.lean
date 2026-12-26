import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,1,2],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006209163668,[],[[267510698895200000,0,5,6],[17515701146740000,7,3,4],[19169362951890000,7,4,5],[178685336986300000,4,5,6],[186953323132300000,6,6],[8870233810000000,1,0],[8870233810000000,1,1],[8870233810000000,1,2],[8870233810000000,1,3],[8870233810000000,1,4],[8870233810000000,1,5],[8870233810000000,1,6]]⟩
def wire : List Int := (([7,3,-15282841483433,27,0,0,0,1875742394987,0,0,1,1,1,2481392813102,0,1,0,-605650418115,2,1,1,2178804887446,0,1,0,-303062492459,3,2,1,2784455305561,0,2,2,-1211300836230,1,-606124984918,5,2,1,2480505789721,0,1,1,1774046762,7,3,1,3218921034183] ++ ([0,2,5,-2215245733386,3,-1303397185866,15,4,1,1031111144126,0,1,7,8751239560228,23,4,1,2576213314118,0,1,7,2570830880260,31,5,1,388403424061,0,2,23,10939049450285,15,3213538600325,33,2,1,2480505789721,0,1,1,1774046762,35,3,1,2783568282180,0,2,33,-909187477377] ++ [3,2661070143,37,3,1,2479618766340,0,2,33,2661070143,5,2661070143,39,4,1,3218034010802,0,3,37,-2953660977848,35,-1737862914488,7,3548093524,47,5,1,1030224120745,0,2,39,10939049450285,15,4435116905,55,5,1,2575326290737,0,2,39,3213538600325,23,4435116905,63,6,1,387516400680])) ++ ([0,3,55,13126859340342,47,3856246320390,31,5322140286,66,2,1,1791288486766,0,1,2,3450139790312,67,3,1,2396938904881,0,2,66,-1816951254345,3,3837656190992,71,4,1,2831404633503,0,2,67,-1737862914488,7,4225172591672,79,5,1,643594743446,0,2,71,10939049450285,15,4612688992352,87,5] ++ ([1,2188696913438,0,2,71,3213538600325,23,4612688992352,95,6,1,887023381,0,3,87,13126859340342,79,3856246320390,31,5000205393032,99,4,1,2396051881500,0,2,67,3548093524,35,1550065602720,103,5,1,2830517610122,0,3,99,-2172328643110,71,4435116905,39,1937582003400,111,6,1,642707720065,0,3] ++ [103,13126859340342,79,5322140286,47,2325098404080,119,6,1,2187809890057,0,3,103,3856246320390,87,5322140286,55,2325098404080,127,7,1,0,0,4,119,15314669230399,111,4498954040455,95,6209163667,63,2712614804760])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,66,67,71,79,87,95,99,103,111,119,127],27,127,-15282841483433,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1875742394987,0,11863593000860,[],[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,66,67,71,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend [⟨1,2481392813102,0,12469243418975,[(0, -605650418115)],[1,3,5,7,15,23,31,33,35,37,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] [⟨2,2178804887446,0,12168017083503,[(0, -303062492459)],[2,3,7,15,23,31,35,39,47,55,63,66,67,71,79,87,95,99,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,2784455305561,0,13379317919733,[(2, -1211300836230),(1, -606124984918)],[3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2480505789721,0,12467469372213,[(1, 1774046762)],[5,7,15,23,31,37,39,47,55,63,71,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3218921034183,0,14682715105599,[(5, -2215245733386),(3, -1303397185866)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,1031111144126,0,5931475545371,[(7, 8751239560228)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2576213314118,0,13656986395331,[(7, 2570830880260)],[23,31,55,63,87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,388403424061,0,2717936945046,[(23, 10939049450285),(15, 3213538600325)],[31,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2480505789721,0,14556910667730,[(1, 1774046762)],[33,35,37,39,47,55,63,99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,2783568282180,0,15770047660947,[(33, -909187477377),(3, 2661070143)],[35,39,47,55,63,99,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,2479618766340,0,14554249597587,[(33, 2661070143),(5, 2661070143)],[37,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,3218034010802,0,17507910575435,[(37, -2953660977848),(35, -1737862914488),(7, 3548093524)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1030224120745,0,6568861125150,[(39, 10939049450285),(15, 4435116905)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,2575326290737,0,15839474145102,[(39, 3213538600325),(23, 4435116905)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,387516400680,0,2712614804760,[(55, 13126859340342),(47, 3856246320390),(31, 5322140286)],[63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨16,1791288486766,0,11246690765509,[(2, 3450139790312)],[66,67,71,79,87,95,99,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨17,2396938904881,0,13063642019854,[(66, -1816951254345),(3, 3837656190992)],[67,71,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2831404633503,0,14801504934342,[(67, -1737862914488),(7, 4225172591672)],[71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,643594743446,0,3862455484057,[(71, 10939049450285),(15, 4612688992352)],[79,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2188696913438,0,13133068504009,[(71, 3213538600325),(23, 4612688992352)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,887023381,0,6209163667,[(87, 13126859340342),(79, 3856246320390),(31, 5000205393032)],[95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,2396051881500,0,15453484737687,[(67, 3548093524),(35, 1550065602720)],[99,103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2830517610122,0,17625813380797,[(99, -2172328643110),(71, 4435116905),(39, 1937582003400)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,642707720065,0,4498954040455,[(103, 13126859340342),(79, 5322140286),(47, 2325098404080)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2187809890057,0,15314669230399,[(103, 3856246320390),(87, 5322140286),(55, 2325098404080)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 15314669230399),(111, 4498954040455),(95, 6209163667),(63, 2712614804760)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,66,67,71,79,87,95,99,103,111,119]⟩
def initial : Sparse.Cells := [(26, 132, 158225888499864),(25, 40, -479622326716741),(24, 40, -148970462338453),(23, 20, -315566733608592),(22, 6, -84990788558262),(21, 24, 17612962956404),(20, 9, -99276663822175),(19, 9, -34382372682511),(18, 6, -86107875383469),(17, 3, -39569224756529),(16, 1, -12135764185580),(15, 28, -99441450696794),(14, 11, -167527837401228),(13, 11, -87182524561644),(12, 8, -146961364536831),(11, 2, -31768113569286),(10, 3, -50082404890465),(9, 1, -15886717854786),(8, 6, -31577183843690),(7, 3, -46288087017712),(6, 3, -27746860977808),(5, 3, -54000579658492),(4, 1, -15886717854786),(3, 2, -33291821698588),(2, 1, -15585903975892),(1, 1, -15888491901548),(0, 1, -15282841483433)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,11,[4,6,9,10]⟩,⟨23,2,[]⟩,⟨31,6,[1,3,5]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,3,[2]⟩,⟨55,0,[]⟩,⟨63,2,[1]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07624

namespace NOTTKernel.R07624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07624

namespace NOTTKernel.R07624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07624

namespace NOTTKernel.R07624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07624

namespace NOTTKernel.R07624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07624

namespace NOTTKernel.R07624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07624

namespace NOTTKernel.R07624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,1,2],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07624
