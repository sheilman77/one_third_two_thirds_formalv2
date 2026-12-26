import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008404306758,[],[[243401364577400000,4,5,6],[37829931771130000,7,6,7],[1348979531339000000000,5,7,8],[24340136457740000000,32,8,100,997,9970,5],[9338118620000000,1,0],[9338118620000000,1,1],[9338118620000000,1,2],[9338118620000000,1,3],[9338118620000000,1,4],[9338118620000000,1,5],[9338118620000000,1,6],[9338118620000000,1,7],[9338118620000000,1,8]]⟩
def wire : List Int := (([9,7,-22113675365560,21,0,0,0,2442417952529,0,0,1,1,0,2441484140667,0,1,0,933811862,2,1,0,2441484140667,0,1,0,933811862,3,2,1,2440550328805,0,2,2,1867623724,1,1867623724,5,2,1,2440550328805,0,1,1,1867623724,7,3,1,2439616516943] ++ [0,2,5,2801435586,3,2801435586,11,3,1,2616812710356,0,1,3,-528787144653,15,4,1,2615878898494,0,2,11,3735247448,7,-705049526204,21,3,1,2439616516943,0,1,5,2801435586,23,4,1,2438682705081,0,2,21,3735247448,7,3735247448,31,5,1,5081383765556,0,2]) ++ ([23,-13213505302375,15,-12327524335310,43,4,1,4669059308,0,1,11,10448574604192,47,5,1,3735247446,0,2,43,4669059310,15,13060718255240,63,6,1,2469240114508,0,2,47,-14793029202372,31,15672861906288,95,6,1,2614011274772,0,1,31,14804234944704,127,7,1,1867623724,0,2,95,18285005557336] ++ ([63,17271607435488,159,6,1,6165484068129,0,1,31,-6504601815438,191,7,1,3553340417081,0,2,159,18285005557336,63,-7588702118011,223,7,1,3698111577345,0,2,159,17271607435488,95,-7588702118011,255,8,1,1085967926297,0,3,223,20897149208384,191,19738979926272,127,-8672802420584,511,9,1,0,0,1] ++ [255,9773711336673])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,511],21,511,-22113675365560,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2442417952529,0,13506745103640,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,511]⟩] [⟨1,2441484140667,0,13505811291778,[(0, 933811862)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,2441484140667,0,13505811291778,[(0, 933811862)],[2,3,7,11,15,23,31,43,47,63,95,127,159,191,223,255,511]⟩] [⟨3,2440550328805,0,13503943668054,[(2, 1867623724),(1, 1867623724)],[3,7,11,15,23,31,43,47,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2440550328805,0,15937957313827,[(1, 1867623724)],[5,7,15,21,23,31,47,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2439616516943,0,15935155878241,[(5, 2801435586),(3, 2801435586)],[7,15,23,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2616812710356,0,14032730812707,[(3, -528787144653)],[11,15,31,43,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,2615878898494,0,16640205404445,[(11, 3735247448),(7, -705049526204)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2439616516943,0,20835608202938,[(5, 2801435586)],[21,23,31,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2438682705081,0,20831872955490,[(21, 3735247448),(7, 3735247448)],[23,31,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5081383765556,0,34045378257865,[(23, -13213505302375),(15, -12327524335310)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4669059308,0,3584156208515,[(11, 10448574604192)],[43,47,63,127,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,3735247446,0,3579487149205,[(43, 4669059310),(15, 13060718255240)],[47,63,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2469240114508,0,18372516351577,[(47, -14793029202372),(31, 15672861906288)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,2614011274772,0,19385914473425,[(31, 14804234944704)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,1867623724,0,1100908916089,[(95, 18285005557336),(63, 17271607435488)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6165484068129,0,47797696820281,[(31, -6504601815438)],[159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,3553340417081,0,29512691262945,[(159, 18285005557336),(63, -7588702118011)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3698111577345,0,30670860545057,[(159, 17271607435488),(95, -7588702118011)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1085967926297,0,9773711336673,[(223, 20897149208384),(191, 19738979926272),(127, -8672802420584)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨20,0,0,0,[(255, 9773711336673)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,95,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(20, 68, 67738548998581),(19, 68, -596873821895183),(18, 18, -471397573159201),(17, 25, -683911927913178),(16, 9, -375161625928886),(15, 25, -94367444215916),(14, 9, -183382095087608),(13, 16, -351896118112140),(12, 7, -72780461262184),(11, 2, -24382172940870),(10, 9, -316620209589944),(9, 4, -88417348987760),(8, 1, -22108072494388),(7, 5, -113711217716134),(6, 2, -45279322149254),(5, 3, -66324217483164),(4, 1, -22110873929974),(3, 2, -44221747859948),(2, 1, -22112741553698),(1, 1, -22112741553698),(0, 1, -22113675365560)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,37,[]⟩,⟨5,19,[]⟩,⟨7,13,[]⟩,⟨11,23,[]⟩]
def batchB004 : List Choice := [⟨15,11,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,20,[]⟩,⟨47,8,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R08906

namespace NOTTKernel.R08906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08906

namespace NOTTKernel.R08906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08906

namespace NOTTKernel.R08906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08906

namespace NOTTKernel.R08906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08906

namespace NOTTKernel.R08906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08906

namespace NOTTKernel.R08906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R08906

namespace NOTTKernel.R08906
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08906
