import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,3,19],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009722763429,[],[[887861561173100000,0,3,4],[14034017766700000,4,5,6],[49052210530150000000,25,6,20,157],[13889662040000000,1,0],[13889662040000000,1,1],[13889662040000000,1,2],[13889662040000000,1,3],[13889662040000000,1,4],[13889662040000000,1,5],[13889662040000000,1,6]]⟩
def wire : List Int := (([7,1,-10661526809758,23,0,0,0,990766974029,0,0,1,1,1,989378007825,0,1,0,1388966204,2,1,1,989378007825,0,1,0,1388966204,3,2,1,998205806556,0,2,2,-17655597462,1,-17655597462,5,2,1,987989041621,0,1,1,2777932408,7,3,1,996816840352] ++ [0,2,5,-26483396193,3,4166898612,13,3,1,986600075417,0,1,5,4166898612,15,4,1,995427874148,0,2,13,-35311194924,7,5555864816,19,3,1,1007033605287,0,1,3,8852132215538,23,4,1,1005644639083,0,2,19,5555864816,7,8843304416807,31,5,1,1004255672879,0,2]) ++ ([23,6944831020,15,-44138993655,35,3,1,846259897751,0,1,3,455837726415,39,4,1,844870931547,0,2,35,5555864816,7,607783635220,47,5,1,843481965343,0,2,39,6944831020,15,759729544025,51,4,1,855087696482,0,2,35,8843304416807,19,607783635220,55,5,1,853698730278,0,3] ++ ([51,6944831020,39,8834476618076,23,759729544025,63,6,1,852309764074,0,3,55,8333797224,47,-52966792386,31,911675452830,83,4,1,154723841213,0,1,19,3409239056296,87,5,1,153334875009,0,2,83,6944831020,23,4261548820370,95,6,1,151945908805,0,2,87,8333797224,31,5113858584444,115,5] ++ [1,2777932408,0,2,83,759729544025,51,4261548820370,119,6,1,1388966204,0,3,115,8333797224,87,911675452830,55,5113858584444,127,7,1,0,0,3,119,9722763428,95,1063621361635,63,5966168348518])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,83,87,95,115,119,127],23,127,-10661526809758,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,990766974029,0,6106363554724,[],[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,83,87,95,115,119,127]⟩] [⟨1,989378007825,0,6104974588520,[(0, 1388966204)],[1,3,5,7,13,15,19,23,31,35,39,47,51,55,63,83,87,95,115,119,127]⟩]) (HAppend.hAppend [⟨2,989378007825,0,6125408118390,[(0, 1388966204)],[2,3,7,15,19,23,31,35,39,47,51,55,63,83,87,95,115,119,127]⟩] (HAppend.hAppend [⟨3,998205806556,0,6143063715852,[(2, -17655597462),(1, -17655597462)],[3,7,15,19,23,31,35,39,47,51,55,63,83,87,95,115,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,987989041621,0,6102196656112,[(1, 2777932408)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,996816840352,0,6138896817240,[(5, -26483396193),(3, 4166898612)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,986600075417,0,6098029757500,[(5, 4166898612)],[13,15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,995427874148,0,6133340952424,[(13, -35311194924),(7, 5555864816)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,1007033605287,0,4187025160973,[(3, 8852132215538)],[19,23,31,51,55,63,83,87,95,115,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1005644639083,0,5182947036628,[(19, 5555864816),(7, 8843304416807)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1004255672879,0,6177479946079,[(23, 6944831020),(15, -44138993655)],[31,63,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,846259897751,0,5925702251968,[(3, 455837726415)],[35,39,47,51,55,63,115,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,844870931547,0,5920146387152,[(35, 5555864816),(7, 607783635220)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,843481965343,0,5913201556132,[(39, 6944831020),(15, 759729544025)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,855087696482,0,4279605381022,[(35, 8843304416807),(19, 607783635220)],[51,55,63,115,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,853698730278,0,5123581347872,[(51, 6944831020),(39, 8834476618076),(23, 759729544025)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,852309764074,0,5966168348518,[(55, 8333797224),(47, -52966792386),(31, 911675452830)],[63,127]⟩] (List.replicate 19 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,154723841213,0,777786104677,[(19, 3409239056296)],[83,87,95,115,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,153334875009,0,921398216258,[(83, 6944831020),(23, 4261548820370)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,151945908805,0,1063621361635,[(87, 8333797224),(31, 5113858584444)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) (HAppend.hAppend [⟨20,2777932408,0,18056560652,[(83, 759729544025),(51, 4261548820370)],[115,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,1388966204,0,9722763428,[(115, 8333797224),(87, 911675452830),(55, 5113858584444)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(119, 9722763428),(95, 1063621361635),(63, 5966168348518)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,83,87,95,115,119]⟩
def initial : Sparse.Cells := [(22, 75, 159191726395652),(21, 27, 92936712262282),(20, 6, 16539752255062),(19, 16, 9444300715313),(18, 7, 15347395562476),(17, 2, 3167155661636),(16, 32, -151387130133235),(15, 14, -16976186690626),(14, 4, -5193057776104),(13, 9, -90269835860014),(12, 5, -50640545186057),(11, 2, -20443911429202),(10, 9, -51986158687727),(9, 5, -9141393863050),(8, 2, -3651322450956),(7, 4, -42702933005157),(6, 1, -10653193012534),(5, 3, -32031096392147),(4, 1, -10657359911146),(3, 2, -21355586882032),(2, 1, -10660137843554),(1, 1, -10660137843554),(0, 1, -10661526809758)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,43,[]⟩,⟨2,29,[]⟩,⟨3,21,[]⟩]
def batchB003 : List Choice := [⟨5,20,[]⟩,⟨7,8,[]⟩,⟨13,9,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,8,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07435

namespace NOTTKernel.R07435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07435

namespace NOTTKernel.R07435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07435

namespace NOTTKernel.R07435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07435

namespace NOTTKernel.R07435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07435

namespace NOTTKernel.R07435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07435

namespace NOTTKernel.R07435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07435

namespace NOTTKernel.R07435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,3,19],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07435
