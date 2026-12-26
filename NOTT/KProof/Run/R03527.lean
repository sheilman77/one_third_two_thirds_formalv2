import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,29,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004071527736,[],[[797569559109200000,0,1,2],[63068191459200000,0,5,6],[69681124715800000,4,6,7],[696811247158000000,27,8688],[5089409670000000,1,0],[5089409670000000,1,1],[5089409670000000,1,2],[5089409670000000,1,3],[5089409670000000,1,4],[5089409670000000,1,5],[5089409670000000,1,6],[5089409670000000,1,7]]⟩
def wire : List Int := (([8,6,-8678713557473,25,0,0,0,700882774892,-4180867482948,0,1,1,0,700373833925,-4180867482948,1,0,508940967,2,1,1,700373833925,0,1,0,508940967,3,2,1,699864892958,0,2,2,1017881934,1,1017881934,5,2,1,699864892958,-4180867482948,1,1,7976713473026,7,3,1,699355951991] ++ ([0,2,5,1526822901,3,1526822901,9,2,1,699864892958,-4180867482948,1,1,1017881934,11,3,1,699355951991,0,2,9,1526822901,3,1526822901,13,3,1,699355951991,-4180867482948,2,9,7977222413993,5,1526822901,15,4,1,698847011024,0,3,13,2035763868,11,2035763868,7,2035763868,21,3] ++ [1,699355951991,-4180867482948,1,5,1526822901,23,4,1,698847011024,0,2,21,2035763868,7,2035763868,29,4,1,749574869818,-4180867482948,2,21,-200875671308,13,-200875671308,31,5,1,799793787645,0,3,29,-251094589135,23,-504733883105,15,-504733883105,39,4,1,698847011024,0,1,7,2035763868,47,5])) ++ ([1,698338070057,0,2,39,2544704835,15,2544704835,55,5,1,698338070057,0,2,39,2544704835,23,2544704835,63,6,1,799284846678,0,3,55,-605680659726,47,-605680659726,31,3053645802,93,5,1,1526822900,-4180867482948,1,29,4370922149182,95,6,1,51745740727,0,2,93,-301313506962,31,5118970196100] ++ ([127,7,1,51236799760,0,2,95,3562586769,63,5236336328426,159,6,1,748556987885,0,1,31,307420798560,191,7,1,748048046918,0,2,159,3562586769,63,358657598320,223,7,1,508940967,0,2,159,5867018243018,95,358657598320,255,8,1,0,0,3,223,4071527736,191,5984384375344] ++ [127,409894398080])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,159,191,223,255],25,255,-8678713557473,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,700882774892,-4180867482948,4982054848721,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,159,191,223,255]⟩] [⟨1,700373833925,-4180867482948,4981545907754,[(0, 508940967)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,700373833925,0,4981545907754,[(0, 508940967)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩] (HAppend.hAppend [⟨3,699864892958,0,4980528025820,[(2, 1017881934),(1, 1017881934)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,699864892958,-4180867482948,4232988919869,[(1, 7976713473026)],[5,7,13,15,21,23,29,31,39,47,55,63,93,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,699355951991,0,4979001202919,[(5, 1526822901),(3, 1526822901)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,699864892958,-4180867482948,4980528025820,[(1, 1017881934)],[9,11,13,15,29,31,47,63,93,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,699355951991,0,4979001202919,[(9, 1526822901),(3, 1526822901)],[11,15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,699355951991,-4180867482948,4231462096968,[(9, 7977222413993),(5, 1526822901)],[13,15,29,31,47,63,93,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,698847011024,0,4976965439051,[(13, 2035763868),(11, 2035763868),(7, 2035763868)],[15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,699355951991,-4180867482948,4231462096968,[(5, 1526822901)],[21,23,29,31,55,63,93,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,698847011024,0,4976965439051,[(21, 2035763868),(7, 2035763868)],[23,31,55,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,749574869818,-4180867482948,4432337768276,[(21, -200875671308),(13, -200875671308)],[29,31,63,93,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,799793787645,0,5481699322156,[(29, -251094589135),(23, -504733883105),(15, -504733883105)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,698847011024,0,5043094771615,[(7, 2035763868)],[39,47,55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,698338070057,0,5040550066780,[(39, 2544704835),(15, 2544704835)],[47,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,698338070057,0,5040550066780,[(39, 2544704835),(23, 2544704835)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,799284846678,0,5646230726506,[(55, -605680659726),(47, -605680659726),(31, 3053645802)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 29 (default : Site)) [⟨18,1526822900,-4180867482948,61415619094,[(29, 4370922149182)],[93,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,51745740727,0,362729126056,[(93, -301313506962),(31, 5118970196100)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,51236799760,0,409894398080,[(95, 3562586769),(63, 5236336328426)],[127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,748556987885,0,5871089770754,[(31, 307420798560)],[159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,748048046918,0,5984384375344,[(159, 3562586769),(63, 358657598320)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,508940967,0,4071527736,[(159, 5867018243018),(95, 358657598320)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 4071527736),(191, 5984384375344),(127, 409894398080)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,159,191,223]⟩
def initial : Sparse.Cells := [(24, 132, 104789492838055),(23, 33, 37928036968925),(22, 48, -242040800816327),(21, 15, -69106310180102),(20, 51, 612831951577),(19, 18, 12573236733997),(18, 3, -2132355976959),(17, 33, -184823630182320),(16, 7, -36770469327500),(15, 11, -63479091508280),(14, 3, -18045176852317),(13, 15, -73717622158502),(12, 3, -15245122424505),(11, 4, -18743105409028),(10, 1, -4880831803527),(9, 8, -45461906409148),(8, 2, -9761663607054),(7, 3, -26026979735013),(6, 1, -12858054217520),(5, 3, -18051284143921),(4, 1, -4882358626428),(3, 2, -17354373469144),(2, 1, -8678204616506),(1, 1, -12859072099454),(0, 1, -12859581040421)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,82,[1,2,13,14,15,17,27,28,29,40,41,42,45,47,65,66,67]⟩]
def batchB001 : List Choice := [⟨3,19,[1]⟩,⟨5,7,[]⟩,⟨7,4,[]⟩,⟨9,13,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,1,[]⟩,⟨21,3,[]⟩,⟨23,0,[]⟩,⟨29,2,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨93,8,[1,2,3,4,5]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R03527

namespace NOTTKernel.R03527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03527

namespace NOTTKernel.R03527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03527

namespace NOTTKernel.R03527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03527

namespace NOTTKernel.R03527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03527

namespace NOTTKernel.R03527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03527

namespace NOTTKernel.R03527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R03527

namespace NOTTKernel.R03527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,29,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03527
