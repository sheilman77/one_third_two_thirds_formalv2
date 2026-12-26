import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031862172016,[],[[50000000000000000,7,4,5],[2187324885157000000000,5,5,7],[140633755742150000000,25,7,20,173],[39827715020000000,1,0],[39827715020000000,1,1],[39827715020000000,1,2],[39827715020000000,1,3],[39827715020000000,1,4],[39827715020000000,1,5],[39827715020000000,1,6],[39827715020000000,1,7]]⟩
def wire : List Int := (([8,4,-22850602081438,22,0,0,0,2844537286859,0,0,1,1,1,2840554515357,0,1,0,3982771502,2,1,1,2840554515357,0,1,0,3982771502,3,2,1,6266646629012,0,2,2,-6852184227310,1,-6852184227310,5,2,1,2836571743855,0,1,1,7965543004,7,3,1,6262663857510] ++ [0,2,5,-10278276340965,3,11948314506,9,2,1,2836571743855,0,1,1,7965543004,11,3,1,6262663857510,0,2,9,-10278276340965,3,11948314506,13,3,1,2832588972353,0,2,9,11948314506,5,11948314506,15,4,1,6258681086008,0,3,13,-13704368454620,11,15931086008,7,15931086008,23,4]) ++ ([1,15931086008,0,1,7,24986931086008,31,5,1,11948314506,0,2,23,19913857510,15,31233663857510,35,3,1,6888014087196,0,1,3,-1864102374552,39,4,1,6884031315694,0,2,35,15931086008,7,-2485469832736,43,4,1,6884031315694,0,2,35,15931086008,11,-2485469832736,47,5,1,6880048544192] ++ ([0,3,43,19913857510,39,19913857510,15,-3106837290920,55,5,1,637298544192,0,2,39,31233663857510,23,-3106837290920,63,6,1,633315772690,0,3,55,23896629012,47,37480396629012,31,-3728204749104,95,6,1,7965543004,0,1,31,23896629012,127,7,1,629333001188,0,2,95,-4349572207288,63,27879400514] ++ [191,7,1,3982771502,0,1,63,4405331008316,255,8,1,0,0,2,191,31862172016,127,5034664009504])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,191,255],22,255,-22850602081438,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2844537286859,0,15449505348287,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,191,255]⟩] [⟨1,2840554515357,0,15445522576785,[(0, 3982771502)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,2840554515357,0,18875597461942,[(0, 3982771502)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,191,255]⟩] (HAppend.hAppend [⟨3,6266646629012,0,25727781689252,[(2, -6852184227310),(1, -6852184227310)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2836571743855,0,15437557033781,[(1, 7965543004)],[5,7,13,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6262663857510,0,25715833374746,[(5, -10278276340965),(3, 11948314506)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2836571743855,0,18250232148624,[(1, 7965543004)],[9,11,13,15,31,43,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6262663857510,0,31958583374746,[(9, -10278276340965),(3, 11948314506)],[11,15,31,43,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2832588972353,0,18238283834118,[(9, 11948314506),(5, 11948314506)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6258681086008,0,31942652288738,[(13, -13704368454620),(11, 15931086008),(7, 15931086008)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,15931086008,0,728902288738,[(7, 24986931086008)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,11948314506,0,708988431228,[(23, 19913857510),(15, 31233663857510)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6888014087196,0,35710684752862,[(3, -1864102374552)],[35,39,43,47,55,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,6884031315694,0,35694753666854,[(35, 15931086008),(7, -2485469832736)],[39,47,55,63,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6884031315694,0,41937503666854,[(35, 15931086008),(11, -2485469832736)],[43,47,63,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,6880048544192,0,41917589809344,[(43, 19913857510),(39, 19913857510),(15, -3106837290920)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,637298544192,0,4461089809344,[(39, 31233663857510),(23, -3106837290920)],[55,63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,633315772690,0,4437193180332,[(55, 23896629012),(47, 37480396629012),(31, -3728204749104)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,7965543004,0,685091802216,[(31, 23896629012)],[95,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,629333001188,0,5034664009504,[(95, -4349572207288),(63, 27879400514)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,3982771502,0,31862172016,[(63, 4405331008316)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 31862172016),(127, 5034664009504)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(21, 85, 265482452717939),(20, 37, 128868229007203),(19, 48, -106228549110048),(18, 11, -25285774348409),(17, 37, -34129018300489),(16, 8, -33723039583728),(15, 18, -608685401563388),(14, 5, -163040999703165),(13, 5, -163040999703165),(12, 2, -63125811823596),(11, 11, -25548637267541),(10, 3, -17529847295353),(9, 8, -257947842404798),(8, 2, -45653410904852),(7, 3, -92490640553377),(6, 1, -22838653766932),(5, 3, -92490640553377),(4, 1, -22838653766932),(3, 2, -59397607074492),(2, 1, -22846619309936),(1, 1, -22846619309936),(0, 1, -22850602081438)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,11,[]⟩,⟨7,9,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩]
def batchB009 : List Choice := [⟨23,34,[1,2,3]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R00968

namespace NOTTKernel.R00968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00968

namespace NOTTKernel.R00968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00968

namespace NOTTKernel.R00968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00968

namespace NOTTKernel.R00968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00968

namespace NOTTKernel.R00968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00968

namespace NOTTKernel.R00968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R00968

namespace NOTTKernel.R00968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00968
