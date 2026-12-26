import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,87],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010695828808,[],[[405218667241200000,4,3,4],[54836559389950000,2,5,6],[798895467377000000000,5,4,6],[202609333620600000000,25,7,20,173],[13369786010000000,1,0],[13369786010000000,1,1],[13369786010000000,1,2],[13369786010000000,1,3],[13369786010000000,1,4],[13369786010000000,1,5],[13369786010000000,1,6],[13369786010000000,1,7]]⟩
def wire : List Int := (([8,1,-32809254502318,19,0,0,0,4062882501218,0,0,1,1,1,4061545522617,0,1,0,1336978601,2,1,1,4061545522617,0,1,0,1336978601,3,2,1,4355207733768,0,2,2,-587324422302,1,-587324422302,5,2,1,5154103201145,0,1,1,-2185115357056,7,3,1,5447765412296] ++ [0,2,5,-880986633453,3,-3277673035584,11,3,1,6684893004,0,1,3,13045568522292,15,4,1,1099242571532,0,2,11,-4370230714112,7,17394091363056,21,3,1,7312162770451,0,1,5,-6474178707918,23,4,1,7605824981602,0,2,21,-1174648844604,7,-8632238277224,31,5,1,3257302140838,0,2]) ++ ([23,21742614203820,15,-10790297846530,47,5,1,1174405132,0,1,15,5490340832000,63,6,1,2159233974438,0,2,47,-12948357415836,31,6588408998400,87,5,1,9500114658177,0,1,23,-9471448382875,95,6,1,5151591817413,0,2,87,26091137044584,31,-11365738059450,127,7,1,4053523651013,0,2,95,7686477164800] ++ [63,-13260027736025,215,6,1,5446591007164,0,1,87,24321141906078,223,7,1,1098068166400,0,2,215,30439659885348,95,28374665557091,255,8,1,0,0,2,223,8784545331200,127,32428189208104]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,215,223,255],19,255,-32809254502318,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4062882501218,0,19799495252722,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,215,223,255]⟩] [⟨1,4061545522617,0,19798158274121,[(0, 1336978601)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,4061545522617,0,19798158274121,[(0, 1336978601)],[2,3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩] [⟨3,4355207733768,0,20385482696423,[(2, -587324422302),(1, -587324422302)],[3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5154103201145,0,28223249617846,[(1, -2185115357056)],[5,7,15,21,23,31,47,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5447765412296,0,29104236251299,[(5, -880986633453),(3, -3277673035584)],[7,15,23,31,47,63,87,95,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6684893004,0,7339914174131,[(3, 13045568522292)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1099242571532,0,11710144888243,[(11, -4370230714112),(7, 17394091363056)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,7312162770451,0,46324535829695,[(5, -6474178707918)],[21,23,31,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,7605824981602,0,47499184674299,[(21, -1174648844604),(7, -8632238277224)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3257302140838,0,25756570470479,[(23, 21742614203820),(15, -10790297846530)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1174405132,0,6219804056243,[(15, 5490340832000)],[47,63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2159233974438,0,19168161472079,[(47, -12948357415836),(31, 6588408998400)],[63,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,9500114658177,0,63250347932875,[(23, -9471448382875)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5151591817413,0,37159210888291,[(87, 26091137044584),(31, -11365738059450)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,4053523651013,0,32428189208104,[(95, 7686477164800),(63, -13260027736025)],[127,255]⟩] (List.replicate 87 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,5446591007164,0,39224205216548,[(87, 24321141906078)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,1098068166400,0,8784545331200,[(215, 30439659885348),(95, 28374665557091)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 8784545331200),(127, 32428189208104)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,215,223]⟩
def initial : Sparse.Cells := [(18, 44, 46186901891365),(17, 17, -92518512320336),(16, 4, -118359650649587),(15, 27, -886192965037507),(14, 13, -464788153454324),(13, 4, -215644218273899),(12, 14, -335688626421233),(11, 5, -79025679503942),(10, 9, -251216840823711),(9, 4, -177758424742399),(8, 1, -41467211588691),(7, 5, -106477383663942),(6, 2, -40699346847454),(5, 3, -109219849477432),(4, 1, -34993032880773),(3, 2, -66790483892038),(2, 1, -32807917523717),(1, 1, -32807917523717),(0, 1, -32809254502318)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,46,[]⟩,⟨2,47,[]⟩]
def batchB002 : List Choice := [⟨3,35,[]⟩,⟨5,17,[]⟩,⟨7,11,[]⟩,⟨11,21,[]⟩]
def batchB006 : List Choice := [⟨15,10,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R07234

namespace NOTTKernel.R07234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07234

namespace NOTTKernel.R07234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07234

namespace NOTTKernel.R07234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07234

namespace NOTTKernel.R07234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07234

namespace NOTTKernel.R07234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07234

namespace NOTTKernel.R07234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07234

namespace NOTTKernel.R07234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R07234

namespace NOTTKernel.R07234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,87],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07234
