import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,87],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040145578488,[],[[50000000000000000,7,5,6],[2058357281361000000000,5,6,8],[147082135931950000000,26,8,20,177],[44606198320000000,1,0],[44606198320000000,1,1],[44606198320000000,1,2],[44606198320000000,1,3],[44606198320000000,1,4],[44606198320000000,1,5],[44606198320000000,1,6],[44606198320000000,1,7],[44606198320000000,1,8]]⟩
def wire : List Int := (([9,4,-24623113949179,22,0,0,0,2981788297127,0,0,1,1,1,2977327677295,0,1,0,4460619832,2,1,1,2977327677295,0,1,0,4460619832,3,2,1,2972867057463,0,2,2,8921239664,1,8921239664,5,2,1,2972867057463,0,1,1,8921239664,7,3,1,2968406437631] ++ [0,2,5,13381859496,3,13381859496,9,2,1,2972867057463,0,1,1,8921239664,11,3,1,2968406437631,0,2,9,13381859496,3,13381859496,13,3,1,2968406437631,0,2,9,13381859496,5,13381859496,15,4,1,2963945817799,0,3,13,17842479328,11,17842479328,7,17842479328,23,4]) ++ ([1,6265053099160,0,1,7,-13186586646116,31,5,1,6260592479328,0,2,23,22303099160,15,-16483233307645,63,6,1,13381859496,0,1,31,37483263718992,87,5,1,7143877916606,0,1,23,-4394124087230,95,6,1,7139417296774,0,2,87,26763718992,31,-5272948904676,127,7,1,892206676942,0,2] ++ ([95,43730474338824,63,-6151773722122,191,7,1,8921239664,0,1,63,31224338824,255,8,1,887746057110,0,2,191,-7030598539568,127,35684958656,343,6,1,6256131859496,0,1,87,5326476342660,351,7,1,6251671239664,0,2,343,31224338824,95,6214222399770,383,8,1,4460619832,0,2,351,49977684958656] ++ [127,7101968456880,511,9,1,0,0,2,383,40145578488,255,7989714513990])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,343,351,383,511],22,511,-24623113949179,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2981788297127,0,22034976922913,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,343,351,383,511]⟩] [⟨1,2977327677295,0,22030516303081,[(0, 4460619832)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,343,351,383,511]⟩]) (HAppend.hAppend [⟨2,2977327677295,0,22030516303081,[(0, 4460619832)],[2,3,7,11,15,23,31,63,87,95,127,191,255,343,351,383,511]⟩] (HAppend.hAppend [⟨3,2972867057463,0,22021595063417,[(2, 8921239664),(1, 8921239664)],[3,7,11,15,23,31,63,87,95,127,191,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2972867057463,0,22021595063417,[(1, 8921239664)],[5,7,13,15,23,31,63,87,95,127,191,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2968406437631,0,22008213203921,[(5, 13381859496),(3, 13381859496)],[7,15,23,31,63,87,95,127,191,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2972867057463,0,22021595063417,[(1, 8921239664)],[9,11,13,15,31,63,95,127,191,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2968406437631,0,22008213203921,[(9, 13381859496),(3, 13381859496)],[11,15,31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2968406437631,0,22008213203921,[(9, 13381859496),(5, 13381859496)],[13,15,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2963945817799,0,21990370724593,[(13, 17842479328),(11, 17842479328),(7, 17842479328)],[15,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6265053099160,0,38495907131398,[(7, -13186586646116)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6260592479328,0,38473604032238,[(23, 22303099160),(15, -16483233307645)],[31,63,95,127,191,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,13381859496,0,990340313246,[(31, 37483263718992)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨13,7143877916606,0,50899352093184,[(23, -4394124087230)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,7139417296774,0,50872588374192,[(87, 26763718992),(31, -5272948904676)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,892206676942,0,7142114035368,[(95, 43730474338824),(63, -6151773722122)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,8921239664,0,959115974422,[(63, 31224338824)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,887746057110,0,7989714513990,[(191, -7030598539568),(127, 35684958656)],[255,511]⟩]) (HAppend.hAppend (List.replicate 87 (default : Site)) (HAppend.hAppend [⟨18,6256131859496,0,50049054875968,[(87, 5326476342660)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6251671239664,0,50017830537144,[(343, 31224338824),(95, 6214222399770)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,4460619832,0,40145578488,[(351, 49977684958656),(127, 7101968456880)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 40145578488),(255, 7989714513990)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,343,351,383]⟩
def initial : Sparse.Cells := [(21, 78, 338972727503318),(20, 42, 266349770410390),(19, 17, -649688126733887),(18, 3, -110551753862619),(17, 36, -216692879707208),(16, 11, -29116461163485),(15, 25, -111131958574875),(14, 14, -626229159484520),(13, 3, -126531182890599),(12, 11, -29459928890549),(11, 11, -441775829799461),(10, 3, -113348810628909),(9, 8, -196628062006872),(8, 2, -49192700460374),(7, 3, -73789050690561),(6, 1, -24609732089683),(5, 3, -73789050690561),(4, 1, -24609732089683),(3, 2, -49219464179366),(2, 1, -24618653329347),(1, 1, -24618653329347),(0, 1, -24623113949179)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,4,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01343

namespace NOTTKernel.R01343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01343

namespace NOTTKernel.R01343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01343

namespace NOTTKernel.R01343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01343

namespace NOTTKernel.R01343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01343

namespace NOTTKernel.R01343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01343

namespace NOTTKernel.R01343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,87],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01343
