import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036287811264,[],[[29948856344210000,7,5,6],[2138352603646000000000,5,6,7],[2005114365579000,12,4,6],[143082369817700000000,25,7,20,173],[45359764080000000,1,0],[45359764080000000,1,1],[45359764080000000,1,2],[45359764080000000,1,3],[45359764080000000,1,4],[45359764080000000,1,5],[45359764080000000,1,6],[45359764080000000,1,7]]⟩
def wire : List Int := (([8,1,-21231971350129,19,0,0,0,2897935207617,0,0,1,1,1,2893399231209,0,1,0,4535976408,2,1,1,2893399231209,0,1,0,4535976408,3,2,1,2888863254801,0,2,2,9071952816,1,9071952816,5,2,1,2888863254801,0,1,1,9071952816,7,3,1,2884327278393] ++ [0,2,5,13607929224,3,13607929224,11,3,1,2884327278393,0,1,3,13607929224,15,4,1,5762522730067,0,2,11,-11512781806696,7,-11512781806696,21,3,1,879212912814,0,1,5,6028951025961,23,4,1,874676936406,0,2,21,18143905632,7,8038601367948,31,5,1,3752872388080,0,2]) ++ ([23,-14390977258370,15,10048251709935,47,5,1,2018722294803,0,1,15,18719002176320,63,6,1,9071952816,0,2,47,12057902051922,31,22462802611584,79,5,1,6481281546367,0,1,15,-3593794081500,95,6,1,4471631204380,0,2,79,12057902051922,31,-4312552897800,111,6,1,2737481111103,0,2,79,22462802611584] ++ [47,-4312552897800,127,7,1,727830769116,0,3,111,14067552393909,95,26206603046848,63,-5031311714100,223,7,1,3743800435264,0,1,95,5094815383812,255,8,1,0,0,2,223,29950403482112,127,5822646152928]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,223,255],19,255,-21231971350129,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2897935207617,0,14923862652859,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,223,255]⟩] [⟨1,2893399231209,0,14919326676451,[(0, 4535976408)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2893399231209,0,16924441042030,[(0, 4535976408)],[2,3,7,11,15,23,31,47,63,79,95,111,127,223,255]⟩] [⟨3,2888863254801,0,16915369089214,[(2, 9071952816),(1, 9071952816)],[3,7,11,15,23,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2888863254801,0,14910254723635,[(1, 9071952816)],[5,7,15,21,23,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2884327278393,0,16901761159990,[(5, 13607929224),(3, 13607929224)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2884327278393,0,20055456860374,[(3, 13607929224)],[11,15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5762522730067,0,31568238667070,[(11, -11512781806696),(7, -11512781806696)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,879212912814,0,8881303697674,[(5, 6028951025961)],[21,23,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,874676936406,0,8863159792042,[(21, 18143905632),(7, 8038601367948)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3752872388080,0,23254137050412,[(23, -14390977258370),(15, 10048251709935)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,2018722294803,0,12849236490750,[(15, 18719002176320)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,9071952816,0,791334438828,[(47, 12057902051922),(31, 22462802611584)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,6481281546367,0,42353001158421,[(15, -3593794081500)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4471631204380,0,32029249199776,[(79, 12057902051922),(31, -4312552897800)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,2737481111103,0,19890198546837,[(79, 22462802611584),(47, -4312552897800)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,727830769116,0,5822646152928,[(111, 14067552393909),(95, 26206603046848),(63, -5031311714100)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,3743800435264,0,29950403482112,[(95, 5094815383812)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 29950403482112),(127, 5822646152928)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(18, 52, 183786745796040),(17, 14, -314332775182808),(16, 38, -142446681581984),(15, 10, -160798083940750),(14, 14, -385660190556176),(13, 5, -181556656899385),(12, 14, -33118009682620),(11, 5, -69992675610285),(10, 9, -225580067836201),(9, 4, -54669730860511),(8, 1, -15189412394944),(7, 5, -163587686491885),(6, 2, -42409510983362),(5, 3, -63614266475043),(4, 1, -21218363420905),(3, 2, -42436726841810),(2, 1, -21227435373721),(1, 1, -21227435373721),(0, 1, -21231971350129)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07168

namespace NOTTKernel.R07168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07168

namespace NOTTKernel.R07168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07168

namespace NOTTKernel.R07168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07168

namespace NOTTKernel.R07168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07168

namespace NOTTKernel.R07168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07168

namespace NOTTKernel.R07168
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07168
