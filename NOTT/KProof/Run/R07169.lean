import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028671549064,[],[[29871426241930000,7,5,6],[2216548381960000000000,5,6,7],[2012857375807000,12,4,6],[139172580902000000000,25,7,20,173],[35839436330000000,1,0],[35839436330000000,1,1],[35839436330000000,1,2],[35839436330000000,1,3],[35839436330000000,1,4],[35839436330000000,1,5],[35839436330000000,1,6],[35839436330000000,1,7]]⟩
def wire : List Int := (([8,1,-20502960043314,19,0,0,0,2812123167103,0,0,1,1,1,2808539223470,0,1,0,3583943633,2,1,1,2808539223470,0,1,0,3583943633,3,2,1,2804955279837,0,2,2,7167887266,1,7167887266,5,2,1,2804955279837,0,1,1,7167887266,7,3,1,2801371336204] ++ [0,2,5,10751830899,3,10751830899,11,3,1,2801371336204,0,1,3,10751830899,15,4,1,5756790073775,0,2,11,-11821674950284,7,-11821674950284,21,3,1,788513960397,0,1,5,6049323958320,23,4,1,784930016764,0,2,21,14335774532,7,8065765277760,31,5,1,3740348754335,0,2]) ++ ([23,-14777093687855,15,10082206597200,47,5,1,2023609206706,0,1,15,18665904335345,63,6,1,7167887266,0,2,47,12098647916640,31,22399085202414,79,5,1,6320109366222,0,1,15,-2816596462235,95,6,1,4303668046782,0,2,79,12098647916640,31,-3379915754682,111,6,1,2586928499153,0,2,79,22399085202414] ++ [47,-3379915754682,127,7,1,570487179713,0,3,111,14115089236080,95,26132266069483,63,-3943235047129,239,7,1,2016441319440,0,1,111,3993410257991,255,8,1,0,0,2,239,16131530555520,127,4563897437704]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,239,255],19,255,-20502960043314,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2812123167103,0,14317065468885,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,239,255]⟩] [⟨1,2808539223470,0,14313481525252,[(0, 3583943633)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2808539223470,0,16326338901059,[(0, 3583943633)],[2,3,7,11,15,23,31,47,63,79,95,111,127,239,255]⟩] [⟨3,2804955279837,0,16319171013793,[(2, 7167887266),(1, 7167887266)],[3,7,11,15,23,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2804955279837,0,14306313637986,[(1, 7167887266)],[5,7,15,21,23,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2801371336204,0,16308419182894,[(5, 10751830899),(3, 10751830899)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2801371336204,0,19563539692276,[(3, 10751830899)],[11,15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5756790073775,0,31385214642560,[(11, -11821674950284),(7, -11821674950284)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,788513960397,0,8256989679666,[(5, 6049323958320)],[21,23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,784930016764,0,8242653905134,[(21, 14335774532),(7, 8065765277760)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3740348754335,0,23019747592989,[(23, -14777093687855),(15, 10082206597200)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,2023609206706,0,12719310307215,[(15, 18665904335345)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,7167887266,0,620662390575,[(47, 12098647916640),(31, 22399085202414)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,6320109366222,0,41078071876198,[(15, -2816596462235)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4303668046782,0,30696163507187,[(79, 12098647916640),(31, -3379915754682)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,2586928499153,0,18678986673784,[(79, 22399085202414),(47, -3379915754682)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,570487179713,0,4563897437704,[(111, 14115089236080),(95, 26132266069483),(63, -3943235047129)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨17,2016441319440,0,16131530555520,[(111, 3993410257991)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(239, 16131530555520),(127, 4563897437704)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(18, 48, 133693973827074),(17, 10, -108754824133880),(16, 38, -92294610226998),(15, 10, -148688926713790),(14, 14, -367413261394364),(13, 5, -175598638970175),(12, 14, -27989748792600),(11, 5, -68186134982275),(10, 9, -221888620215251),(9, 4, -51675621790831),(8, 1, -14442884254095),(7, 5, -161515656659000),(6, 2, -40962912763032),(5, 3, -61444369144548),(4, 1, -20492208212415),(3, 2, -40984416424830),(2, 1, -20499376099681),(1, 1, -20499376099681),(0, 1, -20502960043314)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07169

namespace NOTTKernel.R07169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07169

namespace NOTTKernel.R07169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07169

namespace NOTTKernel.R07169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07169

namespace NOTTKernel.R07169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07169

namespace NOTTKernel.R07169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07169

namespace NOTTKernel.R07169
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07169
