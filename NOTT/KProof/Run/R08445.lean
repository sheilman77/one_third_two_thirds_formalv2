import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004703219063,[],[[347996084519600000,0,3,4],[599429251699100000,0,4,5],[828406671400000000,1,6],[4440817754380000000,1,7],[5879023830000000,1,0],[5879023830000000,1,1],[5879023830000000,1,2],[5879023830000000,1,3],[5879023830000000,1,4],[5879023830000000,1,5]]⟩
def wire : List Int := (([8,7,-8027854985845,29,0,0,0,530449856876,0,0,1,1,0,529861954493,0,1,0,587902383,2,1,0,529861954493,0,1,0,587902383,3,2,1,529274052110,0,2,2,1175804766,1,1175804766,5,2,1,529274052110,0,1,1,1175804766,7,3,1,528686149727] ++ ([0,2,5,1763707149,3,1763707149,11,3,1,528686149727,0,1,3,1763707149,15,4,1,528098247344,0,2,11,2351609532,7,2351609532,21,3,1,528686149727,0,1,5,3481724552345,23,4,1,528098247344,0,2,21,2351609532,7,3482312454728,31,5,1,527510344961,0,2] ++ [23,2939511915,15,2939511915,39,4,1,528098247344,0,1,7,5996644126523,47,5,1,527510344961,0,2,39,2939511915,15,5997232028906,55,5,1,527510344961,0,2,39,3482900357111,23,2939511915,63,6,1,526922442578,0,3,55,3527414298,47,3527414298,31,3527414298,69,3,1,446433384970])) ++ (([0,1,5,248522001420,71,4,1,445845482587,0,2,69,2351609532,7,331362668560,79,5,1,445257580204,0,2,71,2939511915,15,414203335700,85,4,1,445845482587,0,2,69,3482312454728,21,331362668560,87,5,1,445257580204,0,3,85,2939511915,71,3482900357111,23,414203335700,95,6] ++ [1,444669677821,0,3,87,3527414298,79,3527414298,31,497044002840,103,5,1,445257580204,0,2,71,5997232028906,39,414203335700,111,6,1,444669677821,0,3,103,3527414298,79,5997819931289,47,497044002840,119,6,1,444669677821,0,3,103,3483488259494,87,3527414298,55,497044002840,127,7,1,444081775438]) ++ ([0,4,119,4115316681,111,4115316681,95,4115316681,63,579884669980,175,6,1,83428569523,0,1,47,2664490652628,191,7,1,82840667140,0,2,175,4115316681,63,3108572428066,239,7,1,587902383,0,2,175,579884669980,111,3108572428066,255,8,1,0,0,3,239,4703219064,191,662725337120] ++ [127,3552654203504])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,175,191,239,255],29,255,-8027854985845,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,530449856876,0,3783643715229,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,529861954493,0,3783055812846,[(0, 587902383)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,175,191,239,255]⟩] [⟨2,529861954493,0,3783055812846,[(0, 587902383)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,529274052110,0,3781880008080,[(2, 1175804766),(1, 1175804766)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,529274052110,0,3781880008080,[(1, 1175804766)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,528686149727,0,3780116300931,[(5, 1763707149),(3, 1763707149)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,528686149727,0,3780116300931,[(3, 1763707149)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,528098247344,0,3777764691399,[(11, 2351609532),(7, 2351609532)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,528686149727,0,3780116300931,[(5, 3481724552345)],[21,23,31,55,63,85,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,528098247344,0,3777764691399,[(21, 2351609532),(7, 3482312454728)],[23,31,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,527510344961,0,3774825179484,[(23, 2939511915),(15, 2939511915)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,528098247344,0,3252018053587,[(7, 5996644126523)],[39,47,55,63,103,111,119,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,527510344961,0,3249078541672,[(39, 2939511915),(15, 5997232028906)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,527510344961,0,3774825179484,[(39, 3482900357111),(23, 2939511915)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,526922442578,0,3771297765186,[(55, 3527414298),(47, 3527414298),(31, 3527414298)],[63,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,446433384970,0,3565588055930,[(5, 248522001420)],[69,71,79,85,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,445845482587,0,3563236446398,[(69, 2351609532),(7, 331362668560)],[71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,445257580204,0,3560296934483,[(71, 2939511915),(15, 414203335700)],[79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,445845482587,0,3563236446398,[(69, 3482312454728),(21, 331362668560)],[85,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,445257580204,0,3560296934483,[(85, 2939511915),(71, 3482900357111),(23, 414203335700)],[87,95,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,444669677821,0,3556769520185,[(87, 3527414298),(79, 3527414298),(31, 497044002840)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,445257580204,0,3116803061428,[(71, 5997232028906),(39, 414203335700)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,444669677821,0,3113275647130,[(103, 3527414298),(79, 5997819931289),(47, 497044002840)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,444669677821,0,3556769520185,[(103, 3483488259494),(87, 3527414298),(55, 497044002840)],[119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,444081775438,0,3552654203504,[(119, 4115316681),(111, 4115316681),(95, 4115316681),(63, 579884669980)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,83428569523,0,584587889044,[(47, 2664490652628)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,82840667140,0,662725337120,[(175, 4115316681),(63, 3108572428066)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,587902383,0,4703219064,[(175, 579884669980),(111, 3108572428066)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 4703219064),(191, 662725337120),(127, 3552654203504)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,175,191,239]⟩
def initial : Sparse.Cells := [(28, 164, 96993112692570),(27, 32, 45559419179438),(26, 32, -8398795312007),(25, 8, 5117973756152),(24, 100, -316790645323149),(23, 24, -39533416222336),(22, 24, -38803370210138),(21, 7, -11705624589053),(20, 28, -164528425162760),(19, 10, -41936139929246),(18, 2, -8508260880339),(17, 9, -68881217460620),(16, 4, -30854112376705),(15, 1, -7777569277276),(14, 24, -88155429875191),(13, 7, -13790651683355),(12, 8, -16197951464872),(11, 3, -6083050335072),(10, 9, -58251484670116),(9, 4, -18168060467276),(8, 1, -4544366726351),(7, 5, -40109879810075),(6, 2, -16048655143094),(5, 3, -24072982714641),(4, 1, -8026091278696),(3, 2, -16052182557392),(2, 1, -8027267083462),(1, 1, -8027267083462),(0, 1, -8027854985845)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,85,[]⟩]
def batchB001 : List Choice := [⟨5,63,[]⟩,⟨7,26,[]⟩]
def batchB003 : List Choice := [⟨11,31,[]⟩,⟨15,13,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,18,[]⟩,⟨71,10,[]⟩]
def batchB014 : List Choice := [⟨79,4,[]⟩,⟨85,3,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB014))⟩
end NOTTKernel.R08445

namespace NOTTKernel.R08445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08445

namespace NOTTKernel.R08445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08445

namespace NOTTKernel.R08445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08445

namespace NOTTKernel.R08445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08445

namespace NOTTKernel.R08445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08445

namespace NOTTKernel.R08445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08445

namespace NOTTKernel.R08445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08445

namespace NOTTKernel.R08445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB014))
end NOTTKernel.R08445

namespace NOTTKernel.R08445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08445
