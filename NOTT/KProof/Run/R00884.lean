import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,34],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10081398904401,[],[[49188720891700000,7,4,5],[2291566202679000000000,5,5,7],[8112791083050000,25,6,20000,159707],[131365294324550000000,25,7,20,173],[101748630500000000,1,0],[101748630500000000,1,1],[101748630500000000,1,2],[101748630500000000,1,3],[101748630500000000,1,4],[101748630500000000,1,5],[101748630500000000,1,6],[101748630500000000,1,7]]⟩
def wire : List Int := (([8,4,-22860140797007,29,0,0,0,2870960612551,0,0,1,1,1,2860785749501,0,1,0,10174863050,2,1,1,6374937609944,0,1,0,-3503976997393,3,2,1,6364762746894,0,2,2,20349726100,1,-7007953994786,5,2,1,2850610886451,0,1,1,20349726100,7,3,1,6354587883844] ++ ([0,2,5,-10511930992179,3,30524589150,9,2,1,2850610886451,0,1,1,20349726100,11,3,1,6354587883844,0,2,9,-10511930992179,3,30524589150,13,3,1,2840436023401,0,2,9,30524589150,5,30524589150,15,4,1,6344413020794,0,3,13,-14015907989572,11,40699452200,7,40699452200,23,4] ++ [1,202955273861,0,1,7,24606530439932,31,5,1,192780410811,0,2,23,50874315250,15,30758163049915,34,2,1,6700502430706,0,1,2,-651129641524,35,3,1,6690327567656,0,2,34,30524589150,3,-976694462286,39,4,1,6680152704606,0,2,35,40699452200,7,-1302259283048,43,4,1,6680152704606])) ++ ([0,2,35,40699452200,11,-1302259283048,47,5,1,6669977841556,0,3,43,50874315250,39,50874315250,15,-1627824103810,55,5,1,528520094623,0,2,39,30758163049915,23,-1627824103810,63,6,1,518345231573,0,3,55,61049178300,47,36909795659898,31,-1953388924572,95,6,1,20349726100,0,1,31,1034584108266] ++ ([127,7,1,345914546862,0,2,95,-2278953745334,63,1207014792977,162,3,1,6354587883844,0,1,34,1037743640586,163,4,1,6344413020794,0,2,162,40699452200,35,1383658187448,167,5,1,6334238157744,0,2,163,50874315250,39,1729572734310,171,5,1,6334238157744,0,2,163,50874315250,43,1729572734310] ++ [175,6,1,6324063294694,0,3,171,61049178300,167,61049178300,47,2075487281172,183,6,1,182605547761,0,2,167,36909795659898,55,2075487281172,191,7,1,172430684711,0,3,183,71224041350,175,43061428269881,63,2421401828034,255,8,1,0,0,2,191,1379445477688,127,2767316374896])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,162,163,167,171,175,183,191,255],29,255,-22860140797007,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2870960612551,0,15698945089981,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,162,163,167,171,175,183,191,255]⟩] (HAppend.hAppend [⟨1,2860785749501,0,15688770226931,[(0, 10174863050)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] [⟨2,6374937609944,0,26231225808260,[(0, -3503976997393)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,162,163,167,171,175,183,191,255]⟩])) (HAppend.hAppend [⟨3,6364762746894,0,26210876082160,[(2, 20349726100),(1, -7007953994786)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2850610886451,0,15668420500831,[(1, 20349726100)],[5,7,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6354587883844,0,26180351493010,[(5, -10511930992179),(3, 30524589150)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2850610886451,0,18295726387321,[(1, 20349726100)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6354587883844,0,32321809239943,[(9, -10511930992179),(3, 30524589150)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2840436023401,0,18265201798171,[(9, 30524589150),(5, 30524589150)],[13,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6344413020794,0,32281109787743,[(13, -14015907989572),(11, 40699452200),(7, 40699452200)],[15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,202955273861,0,1573821053078,[(7, 24606530439932)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,192780410811,0,1522946737828,[(23, 50874315250),(15, 30758163049915)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6700502430706,0,34355543891475,[(2, -651129641524)],[34,35,39,43,47,55,63,127,162,163,167,171,175,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,6690327567656,0,34325019302325,[(34, 30524589150),(3, -976694462286)],[35,39,43,47,55,63,127,163,167,171,175,183,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6680152704606,0,34284319850125,[(35, 40699452200),(7, -1302259283048)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6680152704606,0,40761517280870,[(35, 40699452200),(11, -1302259283048)],[43,47,63,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6669977841556,0,40710642965620,[(43, 50874315250),(39, 50874315250),(15, -1627824103810)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,528520094623,0,3526156800210,[(39, 30758163049915),(23, -1627824103810)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,518345231573,0,3800847305722,[(55, 61049178300),(47, 36909795659898),(31, -1953388924572)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,20349726100,0,488362629562,[(31, 1034584108266)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,345914546862,0,2767316374896,[(95, -2278953745334),(63, 1207014792977)],[127,255]⟩]) (HAppend.hAppend (List.replicate 34 (default : Site)) [⟨21,6354587883844,0,38452038946386,[(34, 1037743640586)],[162,163,167,171,175,183,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,6344413020794,0,38411339494186,[(162, 40699452200),(35, 1383658187448)],[163,167,171,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,6334238157744,0,38360465178936,[(163, 50874315250),(39, 1729572734310)],[167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,6334238157744,0,44501922925869,[(163, 50874315250),(43, 1729572734310)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6324063294694,0,44440873747569,[(171, 61049178300),(167, 61049178300),(47, 2075487281172)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,182605547761,0,1450669519038,[(167, 36909795659898),(55, 2075487281172)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,172430684711,0,1379445477688,[(183, 71224041350),(175, 43061428269881),(63, 2421401828034)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(191, 1379445477688),(127, 2767316374896)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,162,163,167,171,175,183,191]⟩
def initial : Sparse.Cells := [(28, 150, 1200404760822137),(27, 99, 850424963995742),(26, 19, 98622226976858),(25, 40, -1128347599282450),(24, 10, -274751361162035),(23, 10, -274751361162035),(22, 4, -106925629549183),(21, 1, -25977503795338),(20, 51, 72281559415587),(19, 11, -10414416703903),(18, 40, 59483875599084),(17, 9, -14403753990635),(16, 20, -621575606147820),(15, 6, -178406665279712),(14, 6, -178406665279712),(13, 3, -85139799768389),(12, 1, -27015247435924),(11, 11, -21794841894829),(10, 3, -15662594698983),(9, 8, -252350174540916),(8, 2, -45598183237414),(7, 3, -89482186018779),(6, 1, -22829616207857),(5, 3, -89482186018779),(4, 1, -22829616207857),(3, 2, -56201687997043),(2, 1, -26364117794400),(1, 1, -22849965933957),(0, 1, -22860140797007)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨162,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00884

namespace NOTTKernel.R00884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00884

namespace NOTTKernel.R00884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00884

namespace NOTTKernel.R00884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00884

namespace NOTTKernel.R00884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00884

namespace NOTTKernel.R00884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00884

namespace NOTTKernel.R00884
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,34],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00884
