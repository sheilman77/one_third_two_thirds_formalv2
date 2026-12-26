import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,7],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022831422792,[],[[31435839549190000,7,5,6],[32824947998330000,7,6,7],[178696062262400000000,25,7,20,173],[28539278490000000,1,0],[28539278490000000,1,1],[28539278490000000,1,2],[28539278490000000,1,3],[28539278490000000,1,4],[28539278490000000,1,5],[28539278490000000,1,6],[28539278490000000,1,7]]⟩
def wire : List Int := (([8,4,-28223619115029,24,0,0,0,3596752668038,0,0,1,1,1,3593898740189,0,1,0,2853927849,2,1,1,3593898740189,0,1,0,2853927849,3,2,1,3591044812340,0,2,2,5707855698,1,5707855698,5,2,1,3591044812340,0,1,1,5707855698,7,3,1,4404054966990] ++ [0,2,5,-2439030463950,3,-2439030463950,9,2,1,3591044812340,0,1,1,5707855698,11,3,1,3588190884491,0,2,9,8561783547,3,8561783547,13,3,1,3588190884491,0,2,9,8561783547,5,8561783547,15,4,1,4401201039141,0,3,13,-3252040618600,11,-3252040618600,7,11415711396,23,4]) ++ ([1,5182538831137,0,1,7,-3113935456588,31,5,1,5179684903288,0,2,23,14269639245,15,-3892419320735,63,6,1,1251909228525,0,1,31,23566654048578,87,5,1,4224909975876,0,1,23,4788144276305,95,6,1,4222056048027,0,2,87,17123567094,31,5745773131566,127,7,1,294280373264,0,2] ++ ([95,27494429723341,63,6703401986827,135,4,1,4109774593726,0,1,7,1177121493056,143,5,1,4106920665877,0,2,135,14269639245,15,1471401866320,151,5,1,4888258457873,0,2,135,-3892419320735,23,1471401866320,159,6,1,4885404530024,0,3,151,17123567094,143,-4670903184882,31,1765682239584,191,7,1,957628855261] ++ [0,2,159,27494429723341,63,2059962612848,215,6,1,3930629602612,0,2,151,5745773131566,87,1765682239584,223,7,1,3927775674763,0,3,215,19977494943,159,6703401986827,95,2059962612848,255,8,1,0,0,3,223,31422205398104,191,7661030842088,127,2354242986112])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255],24,255,-28223619115029,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3596752668038,0,25496962649276,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩] [⟨1,3593898740189,0,25494108721427,[(0, 2853927849)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩]) (HAppend.hAppend [⟨2,3593898740189,0,25494108721427,[(0, 2853927849)],[2,3,7,11,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩] (HAppend.hAppend [⟨3,3591044812340,0,25488400865729,[(2, 5707855698),(1, 5707855698)],[3,7,11,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3591044812340,0,25488400865729,[(1, 5707855698)],[5,7,13,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4404054966990,0,28743295412178,[(5, -2439030463950),(3, -2439030463950)],[7,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3591044812340,0,25488400865729,[(1, 5707855698)],[9,11,13,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3588190884491,0,25479839082182,[(9, 8561783547),(3, 8561783547)],[11,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3588190884491,0,25479839082182,[(9, 8561783547),(5, 8561783547)],[13,15,31,63,95,127,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4401201039141,0,28731879700782,[(13, -3252040618600),(11, -3252040618600),(7, 11415711396)],[15,31,63,95,127,143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5182538831137,0,32638568660762,[(7, -3113935456588)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,5179684903288,0,32624299021517,[(23, 14269639245),(15, -3892419320735)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,1251909228525,0,9057644972939,[(31, 23566654048578)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,4224909975876,0,29865796276547,[(23, 4788144276305)],[87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4222056048027,0,29848672709453,[(87, 17123567094),(31, 5745773131566)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,294280373264,0,2354242986112,[(95, 27494429723341),(63, 6703401986827)],[127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4109774593726,0,30498827019792,[(7, 1177121493056)],[135,143,151,159,191,215,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4106920665877,0,30484557380547,[(135, 14269639245),(15, 1471401866320)],[143,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4888258457873,0,35172584132523,[(135, -3892419320735),(23, 1471401866320)],[151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,4885404530024,0,35155460565429,[(151, 17123567094),(143, -4670903184882),(31, 1765682239584)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,957628855261,0,7661030842088,[(159, 27494429723341),(63, 2059962612848)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨21,3930629602612,0,31442182893047,[(151, 5745773131566),(87, 1765682239584)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,3927775674763,0,31422205398104,[(215, 19977494943),(159, 6703401986827),(95, 2059962612848)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 31422205398104),(191, 7661030842088),(127, 2354242986112)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,135,143,151,159,191,215,223]⟩
def initial : Sparse.Cells := [(23, 115, 255868795240356),(22, 51, -1369069111702291),(21, 9, -244165972445430),(20, 39, -266196091614505),(19, 28, -936311594654751),(18, 6, -196998021026433),(17, 11, -325837572143616),(16, 3, -88430898907128),(15, 25, -69034754240384),(14, 14, -405306074267625),(13, 3, -86939636927145),(12, 11, -122388117954630),(11, 11, -381621312488988),(10, 3, -101304069756060),(9, 8, -249220697084783),(8, 2, -56412991095870),(7, 3, -84619486643805),(6, 1, -28215057331482),(5, 3, -91962263386296),(4, 1, -28215057331482),(3, 2, -56430114662964),(2, 1, -28220765187180),(1, 1, -28220765187180),(0, 1, -28223619115029)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,3,[2]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01324

namespace NOTTKernel.R01324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01324

namespace NOTTKernel.R01324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01324

namespace NOTTKernel.R01324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01324

namespace NOTTKernel.R01324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01324

namespace NOTTKernel.R01324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01324

namespace NOTTKernel.R01324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,7],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01324
