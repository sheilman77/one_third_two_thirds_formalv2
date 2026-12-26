import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,15,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012162218055,[],[[46417315400970000,7,4,5],[7180571970620000000,1,6],[30169112850930000000,1,7],[1626340532261000000000,5,5,7],[15202772570000000,1,0],[15202772570000000,1,1],[15202772570000000,1,2],[15202772570000000,1,3],[15202772570000000,1,4],[15202772570000000,1,5]]⟩
def wire : List Int := (([8,2,-32739186228152,24,0,0,0,3744090145696,0,0,1,1,0,3742569868439,0,1,0,1520277257,2,1,1,3742569868439,0,1,0,1520277257,3,2,1,6521092497735,0,2,2,-5557045258592,1,-5557045258592,5,2,1,3741049591182,0,1,1,3040554514,7,3,1,6519572220478] ++ [0,2,5,-8335567887888,3,4560831771,9,2,1,3741049591182,0,1,1,3040554514,11,3,1,6519572220478,0,2,9,-8335567887888,3,4560831771,13,3,1,3739529313925,0,2,9,4560831771,5,4560831771,15,4,1,6518051943221,0,3,13,-11114090517184,11,6081109028,7,6081109028,23,4]) ++ ([1,722618028833,0,1,7,23187816766580,31,5,1,721097751576,0,2,23,7601386285,15,28984770958225,35,3,1,7908622696053,0,1,3,-4162590594954,39,4,1,7907102418796,0,2,35,6081109028,7,-5550120793272,43,4,1,7907102418796,0,2,35,6081109028,11,-5550120793272,47,5,1,7905582141539] ++ ([0,3,43,7601386285,39,7601386285,15,-6937650991590,55,5,1,2110148227151,0,2,39,28984770958225,23,-6937650991590,63,6,1,2108627949894,0,3,55,9121663542,47,34781725149870,31,-8325181189908,79,5,1,5799994746159,0,1,15,3590285985310,95,6,1,3040554514,0,2,79,34781725149870,31,4308343182372] ++ [111,6,1,7187524944477,0,2,79,-8325181189908,47,4308343182372,127,7,1,1390570752832,0,3,111,40578679341515,95,-9712711388226,63,5026400379434,191,7,1,718057197062,0,1,63,9733995269824,255,8,1,0,0,2,191,5744457576496,127,11124566022656])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,191,255],24,255,-32739186228152,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3744090145696,0,20584608913550,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,191,255]⟩] [⟨1,3742569868439,0,20583088636293,[(0, 1520277257)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,3742569868439,0,23363131542846,[(0, 1520277257)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,6521092497735,0,28920176801438,[(2, -5557045258592),(1, -5557045258592)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3741049591182,0,20580048081779,[(1, 3040554514)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6519572220478,0,28915615969667,[(5, -8335567887888),(3, 4560831771)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3741049591182,0,23595439089614,[(1, 3040554514)],[9,11,13,15,31,43,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6519572220478,0,34711049884055,[(9, -8335567887888),(3, 4560831771)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3739529313925,0,23590878257843,[(9, 4560831771),(5, 4560831771)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6518051943221,0,34704968775027,[(13, -11114090517184),(11, 6081109028),(7, 6081109028)],[15,31,47,63,79,95,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,722618028833,0,5727799203087,[(7, 23187816766580)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,721097751576,0,5720197816802,[(23, 7601386285),(15, 28984770958225)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,7908622696053,0,44478426577115,[(3, -4162590594954)],[35,39,43,47,55,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,7907102418796,0,44472345468087,[(35, 6081109028),(7, -5550120793272)],[39,47,55,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,7907102418796,0,50267779382475,[(35, 6081109028),(11, -5550120793272)],[43,47,63,111,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,7905582141539,0,50260177996190,[(43, 7601386285),(39, 7601386285),(15, -6937650991590)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2110148227151,0,15487574509862,[(39, 28984770958225),(23, -6937650991590)],[55,63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2108627949894,0,15478452846320,[(55, 9121663542),(47, 34781725149870),(31, -8325181189908)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5799994746159,0,36193579784300,[(15, 3590285985310)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3040554514,0,1411854634430,[(79, 34781725149870),(31, 4308343182372)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,7187524944477,0,51703245364171,[(79, -8325181189908),(47, 4308343182372)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,1390570752832,0,11124566022656,[(111, 40578679341515),(95, -9712711388226),(63, 5026400379434)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,718057197062,0,5744457576496,[(63, 9733995269824)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 5744457576496),(127, 11124566022656)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(23, 119, 204536118285186),(22, 37, -204378066616959),(21, 82, -715845159285999),(20, 26, -1100066397222288),(19, 19, -107723831005418),(18, 8, -294230523706342),(17, 37, -564535891600447),(16, 8, -143179439733949),(15, 18, -816784601279378),(14, 5, -219203297810343),(13, 5, -219203297810343),(12, 2, -84914603608882),(11, 11, -139138883504128),(10, 3, -48087043739961),(9, 8, -322952811588822),(8, 2, -65460129129220),(7, 3, -117650494039701),(6, 1, -32734625396381),(5, 3, -117650494039701),(4, 1, -32734625396381),(3, 2, -76589422418974),(2, 1, -32737665950895),(1, 1, -32737665950895),(0, 1, -32739186228152)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,18,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩]
def batchB006 : List Choice := [⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R04437

namespace NOTTKernel.R04437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04437

namespace NOTTKernel.R04437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04437

namespace NOTTKernel.R04437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04437

namespace NOTTKernel.R04437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04437

namespace NOTTKernel.R04437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04437

namespace NOTTKernel.R04437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R04437

namespace NOTTKernel.R04437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,15,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04437
