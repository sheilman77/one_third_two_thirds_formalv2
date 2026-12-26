import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005923985346,[],[[23442375198010000,7,0,1],[143105253947200000,4,4,5],[244941988145300000,3,6,7,6],[188764502963700000000,26,8,20,177],[6582205940000000,1,0],[6582205940000000,1,1],[6582205940000000,1,2],[6582205940000000,1,3],[6582205940000000,1,4],[6582205940000000,1,5],[6582205940000000,1,6],[6582205940000000,1,7],[6582205940000000,1,8]]⟩
def wire : List Int := (([9,1,-31029810699410,21,0,0,0,4363874280163,0,0,1,1,1,1436318304222,0,1,0,2927555975941,2,1,1,6707453579370,0,1,0,-2343579299207,3,2,1,3779897603429,0,2,2,5855111951882,1,-4687158598414,5,2,1,1539840708502,0,1,1,-207044808560,7,3,1,3883420007709] ++ [0,2,5,-7030737897621,3,-310567212840,11,3,1,3779239382835,0,1,3,1974661782,15,4,1,4214738460965,0,2,11,-1741996312520,7,-1325273813024,21,3,1,3949323563,0,1,5,4607674154817,23,4,1,2347528622770,0,2,21,-9374317196828,7,6143565539756,31,5,1,2678847076026,0,2]) ++ ([23,-1656592266280,15,7679456924695,47,5,1,5540952154970,0,1,15,-6631068470025,63,6,1,4005060770031,0,2,47,9215348309634,31,-7957282164030,79,5,1,1536864309943,0,1,15,13389370755110,95,6,1,972925004,0,2,79,9215348309634,31,16067244906132,111,6,1,2863078003948,0,2,79,-7957282164030] ++ ([47,16067244906132,127,7,1,1327186619009,0,3,111,10751239694573,95,-9283495858035,63,18745119057154,191,7,1,6453822430890,0,1,63,-17141331626013,255,8,1,3775948279868,0,2,191,21422993208176,127,-19590093286872,447,8,1,2677874151022,0,1,191,30207586238944,511,9,1,0,0,2,447,24100867359198] ++ [255,33983534518812])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,447,511],21,511,-31029810699410,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4363874280163,0,17474466139127,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,447,511]⟩] [⟨1,1436318304222,0,14546910163186,[(0, 2927555975941)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,6707453579370,0,31208708292555,[(0, -2343579299207)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩] [⟨3,3779897603429,0,25353596340673,[(2, 5855111951882),(1, -4687158598414)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1539840708502,0,14753954971746,[(1, -207044808560)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3883420007709,0,25664163553513,[(5, -7030737897621),(3, -310567212840)],[7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3779239382835,0,25972668126129,[(3, 1974661782)],[11,15,31,47,63,79,95,111,127,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4214738460965,0,27714664438649,[(11, -1741996312520),(7, -1325273813024)],[15,31,47,63,79,95,111,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3949323563,0,10146280816929,[(5, 4607674154817)],[21,23,31,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2347528622770,0,19520598013757,[(21, -9374317196828),(7, 6143565539756)],[23,31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2678847076026,0,21177190280037,[(23, -1656592266280),(15, 7679456924695)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5540952154970,0,41211925832645,[(15, -6631068470025)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,4005060770031,0,33138560289094,[(47, 9215348309634),(31, -7957282164030)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1536864309943,0,14325293683539,[(15, 13389370755110)],[79,95,111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,972925004,0,5109945373905,[(79, 9215348309634),(31, 16067244906132)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,2863078003948,0,25144680926513,[(79, -7957282164030),(47, 16067244906132)],[111,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1327186619009,0,14393441231940,[(111, 10751239694573),(95, -9283495858035),(63, 18745119057154)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,6453822430890,0,54308453598142,[(63, -17141331626013)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3775948279868,0,33983534518812,[(191, 21422993208176),(127, -19590093286872)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨19,2677874151022,0,24100867359198,[(191, 30207586238944)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 24100867359198),(255, 33983534518812)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,447]⟩
def initial : Sparse.Cells := [(20, 66, 41969077538140),(19, 14, -282974607983784),(18, 52, -1779612252485072),(17, 14, -705880815329000),(16, 38, -629229797169400),(15, 10, -253723513530293),(14, 14, -149579232807685),(13, 5, -97085565557564),(12, 14, -465902172564818),(11, 5, -197187761683239),(10, 9, -243175612953479),(9, 4, -110914109178720),(8, 1, -23701625377212),(7, 5, -164032419333114),(6, 2, -60303742045054),(5, 3, -96268863223948),(4, 1, -28309299532029),(3, 2, -60307691368618),(2, 1, -33373389998617),(1, 1, -28102254723469),(0, 1, -31029810699410)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,46,[]⟩,⟨2,9,[]⟩,⟨3,10,[]⟩]
def batchB003 : List Choice := [⟨5,33,[]⟩,⟨7,11,[]⟩,⟨11,7,[]⟩,⟨15,6,[]⟩,⟨21,17,[]⟩,⟨23,12,[]⟩]
def batchB009 : List Choice := [⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,8,[]⟩,⟨95,4,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R07165

namespace NOTTKernel.R07165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07165

namespace NOTTKernel.R07165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07165

namespace NOTTKernel.R07165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07165

namespace NOTTKernel.R07165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07165

namespace NOTTKernel.R07165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07165

namespace NOTTKernel.R07165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07165

namespace NOTTKernel.R07165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB009))
end NOTTKernel.R07165

namespace NOTTKernel.R07165
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07165
