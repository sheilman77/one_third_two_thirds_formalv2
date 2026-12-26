import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,13,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050279956209,[],[[390450507577400000,4,5,6],[1238985485761000000000,5,3,6],[2190989848453000000000,5,6,7],[2665519590013000000,27,8688],[62849945260000000,1,0],[62849945260000000,1,1],[62849945260000000,1,2],[62849945260000000,1,3],[62849945260000000,1,4],[62849945260000000,1,5],[62849945260000000,1,6],[62849945260000000,1,7]]⟩
def wire : List Int := (([8,6,-21934212727494,21,0,0,0,2715799546219,-15993117540078,0,1,1,0,3948500037454,-15993117540078,1,0,-1232700491235,2,1,1,2709514551693,0,1,0,6284994526,3,2,1,3942215042928,0,2,2,-2465400982470,1,12569989052,5,2,1,3942215042928,-15993117540078,1,1,12569989052,7,3,1,3935930048402] ++ [0,2,5,18854983578,3,18854983578,9,2,1,1464244071406,-15993117540078,1,1,4968511932096,11,3,1,1457959076880,0,2,9,18854983578,3,7452767898144,13,3,1,3933196894850,-15993117540078,2,9,-7406858470332,5,27054444234,15,4,1,3926911900324,0,3,13,25139978104,11,-9875811293776,7,36072592312,23,4]) ++ ([1,4213893023393,0,1,7,-1111851899964,31,5,1,4204874875315,0,2,23,45090740390,15,-1389814874955,55,5,1,18854983577,0,1,23,20975190199080,63,6,1,9836835499,0,2,55,54108888468,31,25170228238896,77,4,1,4404174795437,-15993117540078,1,13,-1883911602348,79,5,1,4397889800911,0,2] ++ ([77,31424972630,15,-2354889502935,95,6,1,4675852775902,0,2,79,-1667777849946,31,-2825867403522,127,7,1,480814736086,0,2,95,29365266278712,63,-3296845304109,207,6,1,3917075064825,0,1,79,2884888416516,223,7,1,4195038039816,0,2,207,-1945740824937,95,3365703152602,255,8,1,0,0,2] ++ [223,33560304318528,127,3846517888688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,207,223,255],21,255,-21934212727494,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2715799546219,-15993117540078,18026858767797,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,207,223,255]⟩] [⟨1,3948500037454,-15993117540078,19441641570418,[(0, -1232700491235)],[1,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,207,223,255]⟩]) (HAppend.hAppend [⟨2,2709514551693,0,18020573773271,[(0, 6284994526)],[2,3,7,11,15,23,31,55,63,79,95,127,207,223,255]⟩] [⟨3,3942215042928,0,20485974755741,[(2, -2465400982470),(1, 12569989052)],[3,7,11,15,23,31,55,63,79,95,127,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3942215042928,-15993117540078,20485974755741,[(1, 12569989052)],[5,7,13,15,23,31,55,63,77,79,95,127,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3935930048402,0,20467119772163,[(5, 18854983578),(3, 18854983578)],[7,15,23,31,55,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1464244071406,-15993117540078,14473129638322,[(1, 4968511932096)],[9,11,13,15,31,63,77,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1457959076880,0,14454274654744,[(9, 18854983578),(3, 7452767898144)],[11,15,31,63,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3933196894850,-15993117540078,24355225926624,[(9, -7406858470332),(5, 27054444234)],[13,15,31,63,77,79,95,127,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3926911900324,0,24330085948520,[(13, 25139978104),(11, -9875811293776),(7, 36072592312)],[15,31,63,79,95,127,207,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4213893023393,0,21578971672127,[(7, -1111851899964)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4204874875315,0,25719900823475,[(23, 45090740390),(15, -1389814874955)],[31,63,95,127,223,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨12,18854983577,0,603781473047,[(23, 20975190199080)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,9836835499,0,549672584579,[(55, 54108888468),(31, 25170228238896)],[63,127,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨14,4404174795437,-15993117540078,31575431290084,[(13, -1883911602348)],[77,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,4397889800911,0,31544006317454,[(77, 31424972630),(15, -2354889502935)],[79,95,127,207,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4675852775902,0,33211784167400,[(79, -1667777849946),(31, -2825867403522)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,480814736086,0,3846517888688,[(95, 29365266278712),(63, -3296845304109)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3917075064825,0,31614563493591,[(79, 2884888416516)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,4195038039816,0,33560304318528,[(207, -1945740824937),(95, 3365703152602)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 33560304318528),(127, 3846517888688)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,207,223]⟩
def initial : Sparse.Cells := [(20, 66, 329303946002028),(19, 31, -794214458270434),(18, 10, -242096371026696),(17, 35, -51479155705986),(16, 21, -603340445199010),(15, 10, -270945255191856),(14, 2, -84486606827260),(13, 14, -18653468102402),(12, 3, -11055435326710),(11, 11, -284632870068952),(10, 3, -73981005923950),(9, 8, -199668617366532),(8, 2, -80718783622564),(7, 3, -50821682451882),(6, 1, -34191518826711),(5, 3, -70645450224058),(4, 1, -39147460769755),(3, 2, -47547671945115),(2, 1, -21927927732968),(1, 1, -39160030758807),(0, 1, -37927330267572)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,9,[]⟩,⟨7,5,[]⟩,⟨9,11,[]⟩,⟨11,1,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨55,9,[1,2]⟩,⟨63,1,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06404

namespace NOTTKernel.R06404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06404

namespace NOTTKernel.R06404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06404

namespace NOTTKernel.R06404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06404

namespace NOTTKernel.R06404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06404

namespace NOTTKernel.R06404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06404

namespace NOTTKernel.R06404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,13,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06404
