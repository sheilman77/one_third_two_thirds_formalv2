import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022840791984,[],[[35901522260980000,7,4,5],[28196955478040000,7,7,8],[179507611304900000000,26,8,20,177],[25378657760000000,1,0],[25378657760000000,1,1],[25378657760000000,1,2],[25378657760000000,1,3],[25378657760000000,1,4],[25378657760000000,1,5],[25378657760000000,1,6],[25378657760000000,1,7],[25378657760000000,1,8]]⟩
def wire : List Int := (([9,1,-29782673862133,19,0,0,0,3612993018080,0,0,1,1,1,3610455152304,0,1,0,2537865776,2,1,1,3610455152304,0,1,0,2537865776,3,2,1,3607917286528,0,2,2,5075731552,1,5075731552,5,2,1,3607917286528,0,1,1,5075731552,7,3,1,3605379420752] ++ [0,2,5,7613597328,3,7613597328,15,4,1,4495173890773,0,1,7,-3559177880084,31,5,1,10151463103,0,1,15,22425112138350,47,5,1,8783623579502,0,1,15,-21442248443645,63,6,1,4298601151832,0,2,47,26910134566020,31,-25730698132374,95,6,1,7613597327,0,1,31,15227194656]) ++ ([127,7,1,4296063286056,0,2,95,-30019147821103,63,17765060432,191,7,1,775532409846,0,1,63,24661481193902,255,8,1,772994544070,0,2,191,20302926208,127,28184549935888,303,6,1,8010629035432,0,1,47,4637967264420,319,7,1,3525606607762,0,2,303,31395156993690,63,5410961808490,383,8] ++ [1,3523068741986,0,2,319,20302926208,127,6183956352560,447,8,1,2537865776,0,2,319,28184549935888,191,6183956352560,511,9,1,0,0,3,447,22840791984,383,31707618677874,255,6956950896630]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,303,319,383,447,511],19,511,-29782673862133,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3612993018080,0,24018741658993,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,303,319,383,447,511]⟩] [⟨1,3610455152304,0,24016203793217,[(0, 2537865776)],[1,3,5,7,15,31,47,63,95,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3610455152304,0,24016203793217,[(0, 2537865776)],[2,3,7,15,31,47,63,95,127,191,255,303,319,383,447,511]⟩] [⟨3,3607917286528,0,24011128061665,[(2, 5075731552),(1, 5075731552)],[3,7,15,31,47,63,95,127,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3607917286528,0,24011128061665,[(1, 5075731552)],[5,7,15,31,47,63,95,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3605379420752,0,24003514464337,[(5, 7613597328),(3, 7613597328)],[7,15,31,47,63,95,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4495173890773,0,27562692344421,[(7, -3559177880084)],[15,31,47,63,95,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,10151463103,0,5137580206071,[(15, 22425112138350)],[31,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,8783623579502,0,57778412904466,[(15, -21442248443645)],[47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4298601151832,0,30868278338446,[(47, 26910134566020),(31, -25730698132374)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,7613597327,0,5122353011415,[(31, 15227194656)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,4296063286056,0,35141500832518,[(95, -30019147821103),(63, 17765060432)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,775532409846,0,6206797144544,[(63, 24661481193902)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,772994544070,0,6956950896630,[(191, 20302926208),(127, 28184549935888)],[255,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,8010629035432,0,59602547721562,[(47, 4637967264420)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,3525606607762,0,28207390727872,[(303, 31395156993690),(63, 5410961808490)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,3523068741986,0,31707618677874,[(319, 20302926208),(127, 6183956352560)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,2537865776,0,22840791984,[(319, 28184549935888),(191, 6183956352560)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 22840791984),(383, 31707618677874),(255, 6956950896630)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,191,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(18, 48, 118218124297932),(17, 15, 28046405552790),(16, 18, -477458544384444),(15, 9, -217214322248661),(14, 3, -150392717180358),(13, 15, -107803748401356),(12, 6, -45503959736901),(11, 9, -316082555644695),(10, 3, -32658855643665),(9, 6, -193472846900313),(8, 3, -164306618973618),(7, 3, -32704537227633),(6, 3, -99979873642683),(5, 3, -89302340002431),(4, 1, -29775060264805),(3, 2, -59550120529610),(2, 1, -29780135996357),(1, 1, -29780135996357),(0, 1, -29782673862133)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,15,[]⟩,⟨3,19,[]⟩,⟨5,19,[]⟩,⟨7,13,[]⟩,⟨15,8,[]⟩]
def batchB006 : List Choice := [⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R07947

namespace NOTTKernel.R07947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07947

namespace NOTTKernel.R07947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07947

namespace NOTTKernel.R07947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07947

namespace NOTTKernel.R07947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07947

namespace NOTTKernel.R07947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07947

namespace NOTTKernel.R07947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R07947

namespace NOTTKernel.R07947
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07947
