import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007465118257,[],[[137999329273900000,4,4,5],[29290949937640000,7,5,6],[284545585674900000,3,6,7,6],[1383456937871000000000,5,7,8],[7309994594390000000,32,8,200,1849,9245,3],[8294575840000000,1,0],[8294575840000000,1,1],[8294575840000000,1,2],[8294575840000000,1,3],[8294575840000000,1,4],[8294575840000000,1,5],[8294575840000000,1,6],[8294575840000000,1,7],[8294575840000000,1,8]]⟩
def wire : List Int := (([9,7,-10184466984883,21,0,0,0,1469464037131,0,0,1,1,0,1468634579547,0,1,0,829457584,2,1,0,1468634579547,0,1,0,829457584,3,2,1,1467805121963,0,2,2,1658915168,1,1658915168,5,2,1,1467805121963,0,1,1,1658915168,7,3,1,2560093131469] ++ [0,2,5,-3276864028518,3,-3276864028518,15,4,1,2659727185597,0,1,7,-398536216512,23,4,1,1078806869435,0,1,7,5925145048136,31,5,1,1178440923563,0,2,23,-498170270640,15,7406431310170,47,5,1,281305954577,0,1,15,11892106155100,63,6,1,183476630414,0,2,47,586975944978]) ++ ([31,5969785758894,71,4,1,2378275416223,0,1,7,727270860984,79,5,1,2477909470351,0,2,71,-498170270640,15,909088576230,87,5,1,896989154189,0,2,71,7406431310170,23,909088576230,95,6,1,996623208317,0,3,87,-597804324768,79,8887717572204,31,1090906291476,111,6,1,99488239331,0,2] ++ ([79,14270527386120,47,1090906291476,127,7,1,1658915168,0,3,111,684805269141,95,6964750052043,63,1272724006722,191,7,1,261189153837,0,1,63,-543987663961,255,8,1,79371438591,0,2,191,1454541721968,127,-621700187384,447,8,1,181817715246,0,1,191,634971508728,511,9,1,0,0,2] ++ [447,1636359437214,255,714342947319])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,447,511],21,511,-10184466984883,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1469464037131,0,9487751647281,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,447,511]⟩] [⟨1,1468634579547,0,9486922189697,[(0, 829457584)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,1468634579547,0,9486922189697,[(0, 829457584)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,447,511]⟩] [⟨3,1467805121963,0,9485263274529,[(2, 1658915168),(1, 1658915168)],[3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1467805121963,0,9485263274529,[(1, 1658915168)],[5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2560093131469,0,12762127303047,[(5, -3276864028518),(3, -3276864028518)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2659727185597,0,13760460475652,[(7, -398536216512)],[15,31,47,63,79,95,111,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,1078806869435,0,6836982254911,[(7, 5925145048136)],[23,31,63,87,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1178440923563,0,7335152525551,[(23, -498170270640),(15, 7406431310170)],[31,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,281305954577,0,1868354320552,[(15, 11892106155100)],[47,63,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,183476630414,0,1365366766657,[(47, 586975944978),(31, 5969785758894)],[63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2378275416223,0,13866019797380,[(7, 727270860984)],[71,79,87,95,111,127,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,2477909470351,0,15047975415196,[(71, -498170270640),(15, 909088576230)],[79,95,111,127,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,896989154189,0,6459588487210,[(71, 7406431310170),(23, 909088576230)],[87,95,127,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,996623208317,0,7057392811978,[(87, -597804324768),(79, 8887717572204),(31, 1090906291476)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,99488239331,0,777448029076,[(79, 14270527386120),(47, 1090906291476)],[111,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1658915168,0,92642759935,[(111, 684805269141),(95, 6964750052043),(63, 1272724006722)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,261189153837,0,2168884669287,[(63, -543987663961)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,79371438591,0,714342947319,[(191, 1454541721968),(127, -621700187384)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨19,181817715246,0,1636359437214,[(191, 634971508728)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 1636359437214),(255, 714342947319)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,447]⟩
def initial : Sparse.Cells := [(20, 54, 44113794161268),(19, 9, -10945767345414),(18, 45, 8186893942401),(17, 9, -16660510923966),(16, 36, 34137736114479),(15, 9, 4465968091257),(14, 18, -101546874448002),(13, 6, -35849248457334),(12, 6, -78534096993708),(11, 3, -38194715338995),(10, 9, -11764621948317),(9, 3, -5895818106183),(8, 6, -43448446230432),(7, 3, -22601092777539),(6, 3, -41572136571483),(5, 3, -40376527921947),(4, 1, -10181978612131),(3, 2, -20363957224262),(2, 1, -10183637527299),(1, 1, -10183637527299),(0, 1, -10184466984883)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10236

namespace NOTTKernel.R10236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10236

namespace NOTTKernel.R10236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10236

namespace NOTTKernel.R10236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10236

namespace NOTTKernel.R10236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10236

namespace NOTTKernel.R10236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10236

namespace NOTTKernel.R10236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10236
