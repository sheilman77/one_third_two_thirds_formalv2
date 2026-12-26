import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028772812281,[],[[32197044504170000,7,4,5],[33901477747920000,7,5,6],[16986704889310000000,1,7],[1695073887396000000000,5,6,7],[35966015350000000,1,0],[35966015350000000,1,1],[35966015350000000,1,2],[35966015350000000,1,3],[35966015350000000,1,4],[35966015350000000,1,5],[35966015350000000,1,6]]⟩
def wire : List Int := (([8,7,-13832428007188,16,0,0,0,1723846699674,0,0,1,1,0,1720250098139,0,1,0,3596601535,2,1,0,1720250098139,0,1,0,3596601535,3,2,1,1716653496604,0,2,2,7193203070,1,7193203070,5,2,1,1716653496604,0,1,1,7193203070,7,3,1,1713056895069] ++ [0,2,5,10789804605,3,10789804605,15,4,1,5047412951507,0,1,7,-13337424225752,31,5,1,1023854358404,0,1,15,20117792965515,47,5,1,4030751796173,0,1,15,5083305776670,63,6,1,7193203070,0,2,47,24141351558618,31,6099966932004,79,5,1,5043816349972,0,1,15,17983007675]) ++ ([95,6,1,1020257756869,0,2,79,24141351558618,31,21579609210,111,6,1,4027155194638,0,2,79,6099966932004,47,21579609210,127,7,1,3596601535,0,3,111,28164910151721,95,7116628087338,63,25176210745,239,7,1,4023558593103,0,1,111,25176210745,255,8,1,0,0,2,239,32188468744824] ++ [127,28772812280]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,239,255],16,255,-13832428007188,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1723846699674,0,12955864304002,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨1,1720250098139,0,12952267702467,[(0, 3596601535)],[1,3,5,7,15,31,47,63,79,95,111,127,239,255]⟩] [⟨2,1720250098139,0,12952267702467,[(0, 3596601535)],[2,3,7,15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1716653496604,0,12945074499397,[(2, 7193203070),(1, 7193203070)],[3,7,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1716653496604,0,12945074499397,[(1, 7193203070)],[5,7,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1713056895069,0,12934284694792,[(5, 10789804605),(3, 10789804605)],[7,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5047412951507,0,26271708920544,[(7, -13337424225752)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1023854358404,0,6153915955029,[(15, 20117792965515)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,4030751796173,0,24195300581643,[(15, 5083305776670)],[47,63,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,7193203070,0,53949023025,[(47, 24141351558618),(31, 6099966932004)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5043816349972,0,31286752458236,[(15, 17983007675)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1020257756869,0,7145400899618,[(79, 24141351558618),(31, 21579609210)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4027155194638,0,28193682964001,[(79, 6099966932004),(47, 21579609210)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3596601535,0,28772812280,[(111, 28164910151721),(95, 7116628087338),(63, 25176210745)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨14,4023558593103,0,32188468744824,[(111, 25176210745)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,0,0,0,[(239, 32188468744824),(127, 28772812280)],[255]⟩])))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(15, 24, 120641909158587),(14, 6, -129070072501233),(13, 18, 56063258569836),(12, 6, -129221129765703),(11, 6, -29993514319326),(10, 3, -81390868848165),(9, 6, 3437615956041),(8, 3, -66194900541180),(7, 3, -21091438974645),(6, 3, -81444817871190),(5, 3, -41432545193934),(4, 1, -13821638202583),(3, 2, -27643276405166),(2, 1, -13828831405653),(1, 1, -13828831405653),(0, 1, -13832428007188)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10601

namespace NOTTKernel.R10601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10601

namespace NOTTKernel.R10601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10601

namespace NOTTKernel.R10601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10601

namespace NOTTKernel.R10601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10601

namespace NOTTKernel.R10601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10601

namespace NOTTKernel.R10601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10601
