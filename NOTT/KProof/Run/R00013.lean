import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,1,4],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004093938083,[],[[353271005789700000,0,0,1],[577398555100500000,0,1,2],[29133516715800000,0,2,3],[10170245835300000,0,3,4],[3009490886000000000,1,5],[6823230140000000,1,0],[6823230140000000,1,1],[6823230140000000,1,2],[6823230140000000,1,3],[6823230140000000,1,4]]⟩
def wire : List Int := (([6,3,-5466660924129,30,0,0,0,304360703670,0,0,1,1,1,303678380656,0,1,0,682323014,2,1,1,303678380656,0,1,0,3533392380911,3,2,1,302996057642,0,2,2,1364646028,1,1364646028,4,1,1,303678380656,0,1,0,5774667874019,5,2,1,302996057642] ++ ([0,2,4,1364646028,1,5775350197033,6,2,1,302996057642,0,2,4,3534074703925,2,1364646028,7,3,1,302313734628,0,3,6,2046969042,5,2046969042,3,2046969042,9,2,1,302996057642,0,1,1,292699813186,11,3,1,302313734628,0,2,9,2046969042,3,293382136200,13,3] ++ [1,302313734628,0,2,9,5776032520047,5,2046969042,15,4,1,301631411614,0,3,13,2729292056,11,2729292056,7,2729292056,17,2,1,302996057642,0,1,1,103067104381,19,3,1,302313734628,0,2,17,2046969042,3,103749427395,21,3,1,302313734628,0,2,17,5776032520047,5,103749427395])) ++ (([23,4,1,301631411614,0,3,21,2729292056,19,2729292056,7,104431750409,25,3,1,302313734628,0,2,17,293382136200,9,2046969042,27,4,1,301631411614,0,3,25,2729292056,19,294064459214,11,2729292056,29,4,1,301631411614,0,3,25,5776714843061,21,2729292056,13,2729292056,31,5] ++ [1,300949088600,0,4,29,3411615070,27,3411615070,23,3411615070,15,3411615070,36,2,1,2729292056,0,1,4,601898177200,37,3,1,2046969042,0,2,36,2046969042,5,902847265800,38,3,1,2046969042,0,2,36,3534757026939,6,902847265800,39,4,1,1364646028,0,3,38,2729292056]) ++ ([37,2729292056,7,1203796354400,45,4,1,1364646028,0,2,37,2729292056,13,1203796354400,47,5,1,682323014,0,3,45,3411615070,39,3411615070,15,1504745443000,53,4,1,1364646028,0,2,37,104431750409,21,1203796354400,55,5,1,682323014,0,3,53,3411615070,39,105114073423,23,1504745443000] ++ [61,5,1,682323014,0,3,53,3411615070,45,3411615070,29,1504745443000,63,6,1,0,0,4,61,4093938084,55,4093938084,47,4093938084,31,1805694531600])))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,36,37,38,39,45,47,53,55,61,63],30,63,-5466660924129,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,304360703670,0,1215395845638,[],[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,36,37,38,39,45,47,53,55,61,63]⟩] (HAppend.hAppend [⟨1,303678380656,0,1214713522624,[(0, 682323014)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,37,39,45,47,53,55,61,63]⟩] [⟨2,303678380656,0,914446757038,[(0, 3533392380911)],[2,3,6,7,11,15,19,23,27,31,38,39,47,55,63]⟩])) (HAppend.hAppend [⟨3,302996057642,0,1213348876596,[(2, 1364646028),(1, 1364646028)],[3,7,11,15,19,23,27,31,39,47,55,63]⟩] (HAppend.hAppend [⟨4,303678380656,0,614179991452,[(0, 5774667874019)],[4,5,6,7,13,15,21,23,29,31,36,37,38,39,45,47,53,55,61,63]⟩] [⟨5,302996057642,0,913082111010,[(4, 1364646028),(1, 5775350197033)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨6,302996057642,0,913082111010,[(4, 3534074703925),(2, 1364646028)],[6,7,15,23,31,38,39,47,55,63]⟩] (HAppend.hAppend [⟨7,302313734628,0,1211301907554,[(6, 2046969042),(5, 2046969042),(3, 2046969042)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨8,302996057642,0,1513615642182,[(1, 292699813186)],[9,11,13,15,25,27,29,31,45,47,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,302313734628,0,1511568673140,[(9, 2046969042),(3, 293382136200)],[11,15,27,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,302313734628,0,1211301907554,[(9, 5776032520047),(5, 2046969042)],[13,15,29,31,45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,301631411614,0,1508839381084,[(13, 2729292056),(11, 2729292056),(7, 2729292056)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,302996057642,0,1513615642182,[(1, 103067104381)],[17,19,21,23,25,27,29,31,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,302313734628,0,1511568673140,[(17, 2046969042),(3, 103749427395)],[19,23,27,31,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨14,302313734628,0,1211301907554,[(17, 5776032520047),(5, 103749427395)],[21,23,29,31,53,55,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,301631411614,0,1508839381084,[(21, 2729292056),(19, 2729292056),(7, 104431750409)],[23,31,55,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,302313734628,0,1811835438726,[(17, 293382136200),(9, 2046969042)],[25,27,29,31,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,301631411614,0,1809106146670,[(25, 2729292056),(19, 294064459214),(11, 2729292056)],[27,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,301631411614,0,1508839381084,[(25, 5776714843061),(21, 2729292056),(13, 2729292056)],[29,31,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,300949088600,0,1805694531600,[(29, 3411615070),(27, 3411615070),(23, 3411615070),(15, 3411615070)],[31,63]⟩] (List.replicate 4 (default : Site)))) (HAppend.hAppend [⟨20,2729292056,0,12281814252,[(4, 601898177200)],[36,37,38,39,45,47,53,55,61,63]⟩] (HAppend.hAppend [⟨21,2046969042,0,10234845210,[(36, 2046969042),(5, 902847265800)],[37,39,45,47,53,55,61,63]⟩] [⟨22,2046969042,0,10234845210,[(36, 3534757026939),(6, 902847265800)],[38,39,47,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1364646028,0,7505553154,[(38, 2729292056),(37, 2729292056),(7, 1203796354400)],[39,47,55,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨24,1364646028,0,7505553154,[(37, 2729292056),(13, 1203796354400)],[45,47,61,63]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨25,682323014,0,4093938084,[(45, 3411615070),(39, 3411615070),(15, 1504745443000)],[47,63]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1364646028,0,7505553154,[(37, 104431750409),(21, 1203796354400)],[53,55,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,682323014,0,4093938084,[(53, 3411615070),(39, 105114073423),(23, 1504745443000)],[55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨28,682323014,0,4093938084,[(53, 3411615070),(45, 3411615070),(29, 1504745443000)],[61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,0,0,0,[(61, 4093938084),(55, 4093938084),(47, 4093938084),(31, 1805694531600)],[63]⟩]))))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,36,37,38,39,45,47,53,55,61]⟩
def initial : Sparse.Cells := [(29, 120, 94863869158242),(28, 20, 32554895940762),(27, 30, 26197114852410),(26, 6, 8500437203934),(25, 30, 24602716937610),(24, 6, 8181557620974),(23, 12, 13880763050994),(22, 3, 8160534442254),(21, 3, 3336389819568),(20, 1, 909905127090),(19, 40, -61046154883260),(18, 8, 3793998191014),(17, 8, -33875790265442),(16, 2, -10240761179421),(15, 12, -15522869290014),(14, 3, 1239363069939),(13, 3, -12549883525179),(12, 1, -5362911496734),(11, 12, -15577958121618),(10, 3, 1225590862038),(9, 3, -11980985398764),(8, 1, -5173278787929),(7, 6, -4855315089564),(6, 2, 1910177756625),(5, 2, 618743191836),(4, 1, 308006949890),(3, 2, -7396517852277),(2, 1, -1933268543218),(1, 1, -5465978601115),(0, 1, -5466660924129)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,87,[31,32,33,34,54,65,76]⟩]
def batchB001 : List Choice := [⟨2,15,[]⟩,⟨3,36,[1,2,3,16,23,28,29]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨9,17,[6]⟩,⟨11,9,[1,2]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB011 : List Choice := [⟨17,17,[6]⟩,⟨19,12,[1,2,3]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,6,[]⟩,⟨27,3,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨36,0,[]⟩,⟨37,0,[]⟩,⟨38,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB011))⟩
end NOTTKernel.R00013

namespace NOTTKernel.R00013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00013

namespace NOTTKernel.R00013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00013

namespace NOTTKernel.R00013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00013

namespace NOTTKernel.R00013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00013

namespace NOTTKernel.R00013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00013

namespace NOTTKernel.R00013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00013

namespace NOTTKernel.R00013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB011))
end NOTTKernel.R00013

namespace NOTTKernel.R00013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,1,4],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00013
