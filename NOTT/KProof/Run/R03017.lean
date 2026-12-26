import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,13],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004796549668,[],[[737912771341600000,0,2,3],[183528929480600000,0,5,6],[34394624701000000,4,1,2],[372348181300000000,1,4],[3323956092700000000,1,6],[733767601310000,7,5,6],[6852213810000000,1,0],[6852213810000000,1,1],[6852213810000000,1,2],[6852213810000000,1,3],[6852213810000000,1,5]]⟩
def wire : List Int := (([7,2,-5947908586840,21,0,0,0,398095821085,0,0,1,1,0,422449886487,0,1,0,-24354065402,2,1,1,28425065912,0,1,0,369670755173,3,2,1,52779131314,0,2,2,-48708130804,1,739341510346,5,2,1,740671625334,0,1,1,-636443477694,7,3,1,371000870161] ++ [0,2,5,1109012265519,3,-954665216541,9,2,1,421764665106,0,1,1,7380498156178,11,3,1,52093909933,0,2,9,1109012265519,3,7381183377559,13,3,1,758224197684,0,2,9,-1009378597734,5,-52657717050,15,4,1,388553442511,0,3,13,1478683020692,11,-1345838130312,7,-70210289400,19,3]) ++ ([1,15544313184,0,1,3,111704454390,23,4,1,333766052031,0,2,19,-1272886955388,7,148939272520,27,4,1,14859091803,0,2,19,7381868598940,11,148939272520,31,5,1,351318624381,0,3,27,-1682297662890,23,-87762861750,15,186174090650,47,5,1,296253667269,0,1,15,461498876210,63,6] ++ ([1,259018849139,0,2,47,223408908780,31,553798651452,77,4,1,499205348545,0,1,13,2871364691362,79,5,1,129534593372,0,2,77,1848353775865,15,3130383540501,95,6,1,92299775242,0,2,79,223408908780,31,3389402389640,111,6,1,37234818130,0,2,79,553798651452,47,1554113094834,127,7] ++ [1,0,0,3,111,260643726910,95,646098426694,63,1813131943973])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,77,79,95,111,127],21,127,-5947908586840,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,398095821085,0,1438947857046,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,77,79,95,111,127]⟩] [⟨1,422449886487,0,1857326743023,[(0, -24354065402)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,28425065912,0,1069277101873,[(0, 369670755173)],[2,3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩] [⟨3,52779131314,0,1117985232677,[(2, -48708130804),(1, 739341510346)],[3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,740671625334,0,3315057674073,[(1, -636443477694)],[5,7,13,15,23,31,47,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,371000870161,0,2206045408554,[(5, 1109012265519),(3, -954665216541)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,421764665106,0,1942584470574,[(1, 7380498156178)],[9,11,13,15,27,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,52093909933,0,833572205055,[(9, 1109012265519),(3, 7381183377559)],[11,15,27,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,758224197684,0,3754938718646,[(9, -1009378597734),(5, -52657717050)],[13,15,31,47,63,77,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,388553442511,0,2276255697954,[(13, 1478683020692),(11, -1345838130312),(7, -70210289400)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,15544313184,0,1006280778287,[(3, 111704454390)],[19,23,27,31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,333766052031,0,2279167733675,[(19, -1272886955388),(7, 148939272520)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,14859091803,0,684632932535,[(19, 7381868598940),(11, 148939272520)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,351318624381,0,2366930595425,[(27, -1682297662890),(23, -87762861750),(15, 186174090650)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,296253667269,0,1814756821744,[(15, 461498876210)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,259018849139,0,1813131943973,[(47, 223408908780),(31, 553798651452)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,499205348545,0,2662796154227,[(13, 2871364691362)],[77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,129534593372,0,814442378362,[(77, 1848353775865),(15, 3130383540501)],[79,95,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,92299775242,0,646098426694,[(79, 223408908780),(31, 3389402389640)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,37234818130,0,260643726910,[(79, 553798651452),(47, 1554113094834)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(111, 260643726910),(95, 646098426694),(63, 1813131943973)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,47,63,77,79,95,111]⟩
def initial : Sparse.Cells := [(20, 72, 55560299062318),(19, 18, 11078020320158),(18, 28, 25287098789996),(17, 10, 8817568177482),(16, 2, -519777558060),(15, 26, -50728593622946),(14, 8, -15710439130516),(13, 18, -46773801488806),(12, 5, 10993844240059),(11, 5, -31004305690669),(10, 2, -10636458195587),(9, 8, -19402430140196),(8, 2, -6262506940784),(7, 3, 6419747420206),(6, 1, 1408235503936),(5, 3, -18268891401866),(4, 1, -6608706129936),(3, 2, -10859867104367),(2, 1, -5578237831667),(1, 1, -5972262652242),(0, 1, -5947908586840)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,94,[]⟩]
def batchB001 : List Choice := [⟨3,49,[]⟩]
def batchB002 : List Choice := [⟨5,71,[1,26,28,29,41,52,56,57,63,66,70]⟩]
def batchB003 : List Choice := [⟨7,54,[1,2,17,24,30,36,39,40,46,49,53]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,12,[]⟩,⟨23,14,[1,2,8,11]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R03017

namespace NOTTKernel.R03017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03017

namespace NOTTKernel.R03017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03017

namespace NOTTKernel.R03017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03017

namespace NOTTKernel.R03017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03017

namespace NOTTKernel.R03017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03017

namespace NOTTKernel.R03017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03017

namespace NOTTKernel.R03017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03017

namespace NOTTKernel.R03017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R03017

namespace NOTTKernel.R03017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,13],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03017
