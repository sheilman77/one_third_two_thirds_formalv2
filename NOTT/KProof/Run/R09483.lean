import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,31,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039835919268,[],[[5000000000000000,28,5,7,5],[50000000000000000000,32,8,100,953,9530,5],[44262132520000000,1,0],[44262132520000000,1,1],[44262132520000000,1,2],[44262132520000000,1,3],[44262132520000000,1,4],[44262132520000000,1,5],[44262132520000000,1,6],[44262132520000000,1,7],[44262132520000000,1,8]]⟩
def wire : List Int := (([9,7,-41080356456585,21,0,0,0,5039835919268,0,0,1,1,0,5035409706016,0,1,0,4426213252,2,1,0,5035409706016,0,1,0,4426213252,3,2,1,5030983492764,0,2,2,8852426504,1,8852426504,5,2,1,5030983492764,0,1,1,8852426504,7,3,1,5026557279512] ++ [0,2,5,13278639756,3,13278639756,11,3,1,5026557279512,0,1,3,13278639756,15,4,1,5022131066260,0,2,11,17704853008,7,17704853008,21,3,1,5026557279512,0,1,5,13278639756,23,4,1,5022131066260,0,2,21,17704853008,7,17704853008,31,5,1,5017704853008,0,2]) ++ ([23,22131066260,15,22131066260,47,5,1,17704853008,0,1,15,25022131066260,63,6,1,13278639756,0,2,47,26557279512,31,30026557279512,95,6,1,5013278639756,0,1,31,26557279512,127,7,1,8852426504,0,2,95,35030983492764,63,30983492764,159,6,1,10013278639756,0,1,31,-29973442720488] ++ ([191,7,1,5008852426504,0,2,159,35030983492764,63,-34969016507236,223,7,1,10008852426504,0,2,159,30983492764,95,-34969016507236,255,8,1,5004426213252,0,3,223,40035409706016,191,35409706016,127,-39964590293984,479,8,1,5004426213252,0,1,223,40035409706016,511,9,1,0,0,2,479,45039835919268] ++ [255,45039835919268])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,479,511],21,511,-41080356456585,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5039835919268,0,30199179596340,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,479,511]⟩] [⟨1,5035409706016,0,30194753383088,[(0, 4426213252)],[1,3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,5035409706016,0,30194753383088,[(0, 4426213252)],[2,3,7,11,15,23,31,47,63,95,127,159,191,223,255,479,511]⟩] [⟨3,5030983492764,0,30185900956584,[(2, 8852426504),(1, 8852426504)],[3,7,11,15,23,31,47,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5030983492764,0,30185900956584,[(1, 8852426504)],[5,7,15,21,23,31,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5026557279512,0,30172622316828,[(5, 13278639756),(3, 13278639756)],[7,15,23,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5026557279512,0,30172622316828,[(3, 13278639756)],[11,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5022131066260,0,30154917463820,[(11, 17704853008),(7, 17704853008)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5026557279512,0,35172622316828,[(5, 13278639756)],[21,23,31,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5022131066260,0,35154917463820,[(21, 17704853008),(7, 17704853008)],[23,31,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5017704853008,0,35132786397560,[(23, 22131066260),(15, 22131066260)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,17704853008,0,5132786397560,[(15, 25022131066260)],[47,63,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,13278639756,0,5106229118048,[(47, 26557279512),(31, 30026557279512)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5013278639756,0,40106229118048,[(31, 26557279512)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,8852426504,0,5075245625284,[(95, 35030983492764),(63, 30983492764)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,10013278639756,0,80106229118048,[(31, -29973442720488)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,5008852426504,0,45075245625284,[(159, 35030983492764),(63, -34969016507236)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,10008852426504,0,85075245625284,[(159, 30983492764),(95, -34969016507236)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5004426213252,0,45039835919268,[(223, 40035409706016),(191, 35409706016),(127, -39964590293984)],[255,511]⟩] (List.replicate 223 (default : Site))) (HAppend.hAppend [⟨19,5004426213252,0,45039835919268,[(223, 40035409706016)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(479, 45039835919268),(255, 45039835919268)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(20, 82, 347743497459910),(19, 18, -601578230031234),(18, 64, -2743944817888832),(17, 18, -1322215604739522),(16, 23, -991997717167167),(15, 9, -638886653804637),(14, 23, -231997717167167),(13, 9, -368886653804637),(12, 14, -178823683696102),(11, 5, -80069816289025),(10, 9, -369125669320245),(9, 4, -164144377296260),(8, 1, -41053799177073),(7, 5, -205180471620325),(6, 2, -82107598354146),(5, 3, -123161397531219),(4, 1, -41067077816829),(3, 2, -82134155633658),(2, 1, -41075930243333),(1, 1, -41075930243333),(0, 1, -41080356456585)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,61,[]⟩]
def batchB001 : List Choice := [⟨5,50,[]⟩,⟨7,37,[]⟩]
def batchB003 : List Choice := [⟨11,42,[]⟩,⟨15,30,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩]
def batchB007 : List Choice := [⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R09483

namespace NOTTKernel.R09483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09483

namespace NOTTKernel.R09483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09483

namespace NOTTKernel.R09483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09483

namespace NOTTKernel.R09483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09483

namespace NOTTKernel.R09483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09483

namespace NOTTKernel.R09483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09483

namespace NOTTKernel.R09483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09483

namespace NOTTKernel.R09483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R09483

namespace NOTTKernel.R09483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,31,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09483
