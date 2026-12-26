import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,7,11,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨2142751560815880000000000,21433144514539802040653902560,[1,1,1,1,2,1,3,2,5,1,4,9,3,8,7,24],[[427689398922998375193862608000000,0,4,5],[878848932606043318095256416000000,0,5,6],[245889803398769072678423610000000000,10,0],[1216105610561604000000,24,6,1214711769170000,8602688867880647],[8041294830002915219860800000000,1,0],[8041294830002915219860800000000,1,1],[8041294830002915219860800000000,1,2],[8041294830002915219860800000000,1,3],[8041294830002915219860800000000,1,4],[8041294830002915219860800000000,1,5],[8041294830002915219860800000000,1,6],[1,33,0,1,245889803398769072678423610000000000],[1,34,0,1,6639024691766764962317437470000000000],[1,33,1,1,245889803398769072678423610000000000],[1,34,1,0,245889803398769072678423610000000000],[1,33,3,1,245889803398769072678423610000000000],[1,34,3,0,245889803398769072678423610000000000],[1,33,5,1,245889803398769072678423610000000000],[1,34,5,0,245889803398769072678423610000000000],[1,33,7,1,491779606797538145356847220000000000],[1,34,7,0,245889803398769072678423610000000000],[1,33,11,1,245889803398769072678423610000000000],[1,34,11,0,245889803398769072678423610000000000],[1,33,15,1,737669410196307218035270830000000000],[1,34,15,0,245889803398769072678423610000000000],[1,33,23,1,491779606797538145356847220000000000],[1,34,23,0,245889803398769072678423610000000000],[1,33,31,1,1229449016993845363392118050000000000],[1,34,31,0,245889803398769072678423610000000000],[1,33,43,1,245889803398769072678423610000000000],[1,34,43,0,245889803398769072678423610000000000],[1,33,47,1,983559213595076290713694440000000000],[1,34,47,0,245889803398769072678423610000000000],[1,33,63,1,2213008230588921654105812490000000000],[1,34,63,0,245889803398769072678423610000000000],[1,33,79,1,737669410196307218035270830000000000],[1,34,79,0,245889803398769072678423610000000000],[1,33,95,1,1967118427190152581427388880000000000],[1,34,95,0,245889803398769072678423610000000000],[1,33,111,1,1721228623791383508748965270000000000],[1,34,111,0,245889803398769072678423610000000000],[1,33,127,1,5901355281570457744282166640000000000],[1,34,127,0,245889803398769072678423610000000000]]⟩
def wire : List Int := (([7,0,-6931213044801,16,0,0,1,692029225973,-3098364184245,0,1,1,1,691653947057,114754229046,1,0,375278916,3,2,1,691278668141,114754229046,1,1,750557832,5,2,1,691278668141,114754229046,1,1,750557832,7,3,1,690903389225,114754229046,2,5,1125836748,3,1125836748,11,3,1,690903389225] ++ [114754229046,1,3,1125836748,15,4,1,690528110309,114754229046,2,11,1501115664,7,1501115664,23,4,1,690528110309,114754229046,1,7,1501115664,31,5,1,690152831393,114754229046,2,23,1876394580,15,1876394580,43,4,1,690528110309,114754229046,1,11,1997483322580,47,5,1,690152831393,114754229046,2,43,1876394580]) ++ ([15,1997858601496,63,6,1,689777552477,114754229046,2,47,2251673496,31,2251673496,79,5,1,750557832,114754229046,1,15,7550384868617,95,6,1,375278916,114754229046,2,79,2251673496,31,8240162421094,111,6,1,375278916,114754229046,2,79,1998233880412,47,4138665314862,127,7,1,0,114754229046,3,111,2626952412] ++ [95,2626952412,63,4828442867339]))
def view : Image := ⟨[0,1,3,5,7,11,15,23,31,43,47,63,79,95,111,127],16,127,-6931213044801,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,692029225973,-3098364184245,4836323724575,[],[0,1,3,5,7,11,15,23,31,43,47,63,79,95,111,127]⟩] (HAppend.hAppend [⟨1,691653947057,114754229046,4835948445659,[(0, 375278916)],[1,3,5,7,11,15,23,31,43,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,691278668141,114754229046,4835197887827,[(1, 750557832)],[3,7,11,15,23,31,43,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨3,691278668141,114754229046,4835197887827,[(1, 750557832)],[5,7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨4,690903389225,114754229046,4834072051079,[(5, 1125836748),(3, 1125836748)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨5,690903389225,114754229046,4834072051079,[(3, 1125836748)],[11,15,31,43,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,690528110309,114754229046,4832570935415,[(11, 1501115664),(7, 1501115664)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,690528110309,114754229046,4832570935415,[(7, 1501115664)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,690152831393,114754229046,4830694540835,[(23, 1876394580),(15, 1876394580)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨9,690528110309,114754229046,4143168661854,[(11, 1997483322580)],[43,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,690152831393,114754229046,4141292267274,[(43, 1876394580),(15, 1997858601496)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,689777552477,114754229046,4828442867339,[(47, 2251673496),(31, 2251673496)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,750557832,114754229046,4878625908,[(15, 7550384868617)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,375278916,114754229046,2626952412,[(79, 2251673496),(31, 8240162421094)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,375278916,114754229046,2626952412,[(79, 1998233880412),(47, 4138665314862)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,0,114754229046,0,[(111, 2626952412),(95, 2626952412),(63, 4828442867339)],[127]⟩])))))).toArray,[0,1,3,5,7,11,15,23,31,43,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(15, 24, 5071582511527),(14, 7, 5503009726354),(13, 8, 9366455491949),(12, 3, 2213036526066),(11, 9, -53293272799007),(10, 4, -19259389700396),(9, 1, -4816723819679),(8, 5, -34054148160075),(7, 2, -13625412053190),(6, 3, -20438118079785),(5, 1, -6814207142259),(4, 2, -13628414284518),(3, 1, -6815332979007),(2, 1, -6815332979007),(1, 1, -6816083536839),(0, 1, -10029577229046)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,96,[95]⟩]
def batchB001 : List Choice := [⟨1,34,[]⟩,⟨3,15,[]⟩,⟨5,12,[]⟩,⟨7,6,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨23,4,[3]⟩,⟨31,3,[2]⟩,⟨43,3,[]⟩]
def batchB010 : List Choice := [⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB010))⟩
end NOTTKernel.R10932

namespace NOTTKernel.R10932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10932

namespace NOTTKernel.R10932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10932

namespace NOTTKernel.R10932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10932

namespace NOTTKernel.R10932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10932

namespace NOTTKernel.R10932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10932

namespace NOTTKernel.R10932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10932

namespace NOTTKernel.R10932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB010))
end NOTTKernel.R10932

namespace NOTTKernel.R10932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,7,11,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10932
