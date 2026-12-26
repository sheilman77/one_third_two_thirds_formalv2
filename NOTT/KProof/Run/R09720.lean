import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,5,31,37],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005051325352,[],[[333771654905200000,0,3,4],[625215429737100000,0,4,5],[4107605692460000000,1,7],[6314156690000000,1,0],[6314156690000000,1,1],[6314156690000000,1,2],[6314156690000000,1,3],[6314156690000000,1,4],[6314156690000000,1,5],[6314156690000000,1,6]]⟩
def wire : List Int := (([8,7,-7068549555500,23,0,0,0,415180478929,0,0,1,1,0,414549063260,0,1,0,631415669,2,1,0,414549063260,0,1,0,631415669,3,2,1,413917647591,0,2,2,1262831338,1,1262831338,5,2,1,413917647591,0,1,1,1262831338,7,3,1,413286231922] ++ [0,2,5,1894247007,3,1894247007,11,3,1,413286231922,0,1,3,1894247007,15,4,1,412654816253,0,2,11,2525662676,7,2525662676,23,4,1,412654816253,0,1,7,3340242211728,31,5,1,412023400584,0,2,23,3157078345,15,3157078345,37,3,1,413286231922,0,1]) ++ ([5,6254048544378,39,4,1,412654816253,0,2,37,2525662676,7,6254679960047,47,5,1,412023400584,0,2,39,3157078345,15,6255311375716,55,5,1,412023400584,0,2,39,3340873627397,23,3157078345,63,6,1,411391984915,0,3,55,3788494014,47,3788494014,31,3788494014,95,6,1,411391984915] ++ ([0,1,31,3788494014,127,7,1,410760569246,0,2,95,4419909683,63,4419909683,165,4,1,2525662676,0,1,37,1643042276984,167,5,1,1894247007,0,2,165,3157078345,39,2053802846230,175,6,1,1262831338,0,2,167,3788494014,47,2464563415476,183,6,1,1262831338,0,2] ++ [167,3341505043066,55,2464563415476,191,7,1,631415669,0,3,183,4419909683,175,4419909683,63,2875323984722,255,8,1,0,0,2,191,5051325352,127,3286084553968])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,95,127,165,167,175,183,191,255],23,255,-7068549555500,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,415180478929,0,2893635039123,[],[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,95,127,165,167,175,183,191,255]⟩] [⟨1,414549063260,0,2893003623454,[(0, 631415669)],[1,3,5,7,11,15,23,31,37,39,47,55,63,95,127,165,167,175,183,191,255]⟩]) (HAppend.hAppend [⟨2,414549063260,0,2893003623454,[(0, 631415669)],[2,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend [⟨3,413917647591,0,2891740792116,[(2, 1262831338),(1, 1262831338)],[3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,413917647591,0,2891740792116,[(1, 1262831338)],[5,7,15,23,31,37,39,47,55,63,95,127,165,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,413286231922,0,2889846545109,[(5, 1894247007),(3, 1894247007)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,413286231922,0,2889846545109,[(3, 1894247007)],[11,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,412654816253,0,2887320882433,[(11, 2525662676),(7, 2525662676)],[15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,412654816253,0,2477191728856,[(7, 3340242211728)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,412023400584,0,2884163804088,[(23, 3157078345),(15, 3157078345)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,413286231922,0,1659459084378,[(5, 6254048544378)],[37,39,47,55,63,127,165,167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,412654816253,0,2067062575279,[(37, 2525662676),(7, 6254679960047)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,412023400584,0,2474034650511,[(39, 3157078345),(15, 6255311375716)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,412023400584,0,2474034650511,[(39, 3340873627397),(23, 3157078345)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,411391984915,0,2880375310074,[(55, 3788494014),(47, 3788494014),(31, 3788494014)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,411391984915,0,3290504463651,[(31, 3788494014)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,410760569246,0,3286084553968,[(95, 4419909683),(63, 4419909683)],[127,255]⟩] (List.replicate 37 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2525662676,0,16416807394,[(37, 1643042276984)],[165,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,1894247007,0,13259729049,[(165, 3157078345),(39, 2053802846230)],[167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1262831338,0,9471235035,[(167, 3788494014),(47, 2464563415476)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,1262831338,0,9471235035,[(167, 3341505043066),(55, 2464563415476)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,631415669,0,5051325352,[(183, 4419909683),(175, 4419909683),(63, 2875323984722)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 5051325352),(127, 3286084553968)],[255]⟩]))))))).toArray,[3,5,7,11,15,23,31,37,39,47,55,63,95,127,165,167,175,183,191]⟩
def initial : Sparse.Cells := [(22, 82, 78371874523623),(21, 50, 73924118862124),(20, 12, 38727033483633),(19, 14, 20746176571886),(18, 5, 5808479570378),(17, 1, 830435512869),(16, 32, -100959516333077),(15, 8, -46429168964452),(14, 24, -54671784478481),(13, 7, -1040915210407),(12, 9, -7262316207846),(11, 4, -3240324405756),(10, 1, -812606764115),(9, 8, -46459476916564),(8, 3, -11173556549274),(7, 5, -35311176994050),(6, 2, -14129522122972),(5, 3, -21194283184458),(4, 1, -7066655308493),(3, 2, -14133310616986),(2, 1, -7067918139831),(1, 1, -7067918139831),(0, 1, -7068549555500)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,72,[67]⟩]
def batchB001 : List Choice := [⟨5,32,[]⟩,⟨7,19,[]⟩,⟨11,32,[22,23,30]⟩]
def batchB004 : List Choice := [⟨15,11,[5]⟩,⟨23,8,[]⟩,⟨31,6,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨165,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R09720

namespace NOTTKernel.R09720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09720

namespace NOTTKernel.R09720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09720

namespace NOTTKernel.R09720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09720

namespace NOTTKernel.R09720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09720

namespace NOTTKernel.R09720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09720

namespace NOTTKernel.R09720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09720

namespace NOTTKernel.R09720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R09720

namespace NOTTKernel.R09720
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,5,31,37],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09720
