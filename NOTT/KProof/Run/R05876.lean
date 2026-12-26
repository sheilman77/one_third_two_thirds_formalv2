import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,139],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055976138100,[],[[363815334737900000,4,6,7],[1255509443325000000000,5,3,7],[2243614615617000000000,5,7,8],[240039344812000,12,5,7],[2622683248867000000,27,9418],[62195709000000000,1,0],[62195709000000000,1,1],[62195709000000000,1,2],[62195709000000000,1,3],[62195709000000000,1,4],[62195709000000000,1,5],[62195709000000000,1,6],[62195709000000000,1,7],[62195709000000000,1,8]]⟩
def wire : List Int := (([9,6,-23314003559476,34,0,0,0,2678659386965,-15736099493202,0,1,1,0,3927949259390,-15736099493202,1,0,-1249289872425,2,1,1,2672439816065,0,1,0,6219570900,3,2,1,3921729688490,0,2,2,-2498579744850,1,12439141800,5,2,1,3921729688490,-15736099493202,1,1,12439141800,7,3,1,3915510117590] ++ ([0,2,5,18658712700,3,18658712700,9,2,1,1410710801840,-15736099493202,1,1,5034476915100,11,3,1,3912963410247,0,2,9,-7506757825221,3,26298834729,13,3,1,1404491230940,-15736099493202,2,9,18658712700,5,7551715372650,15,4,1,3906743839347,0,3,13,-10009010433628,11,24878283600,7,35065112972,23,4] ++ [1,4174148110380,0,1,7,-1034551971160,31,5,1,4165381832137,0,2,23,43831391215,15,-1293189963950,39,4,1,3669251201878,0,1,7,985035662848,47,5,1,3660484923635,0,2,39,43831391215,15,1231294578560,55,5,1,3927889194668,0,2,39,-1293189963950,23,1231294578560,63,6,1,3919122916425])) ++ (([0,3,55,52597669458,47,-1551827956740,31,1477553494272,87,5,1,264917628412,0,1,23,19546152409840,95,6,1,256151350169,0,2,87,52597669458,31,23455382891808,119,6,1,18658712700,0,2,87,1477553494272,55,23455382891808,127,7,1,9892434457,0,3,119,61363947701,95,1723812409984,63,27364613373776] ++ [139,4,1,4288359179940,0,1,11,-1501583078772,143,5,1,4282139609040,0,2,139,31097854500,15,-1876978848465,159,6,1,4540777601830,0,2,143,-1551827956740,31,-2252374618158,175,6,1,4035880693328,0,2,143,1477553494272,47,-2252374618158,191,7,1,4294518686118,0,3,175,-1810465949530,159,1723812409984]) ++ ([63,-2627770387851,223,7,1,631547119862,0,2,159,27364613373776,95,-2627770387851,255,8,1,385288204150,0,3,223,1970071325696,191,31273843855744,127,-3003166157544,395,5,1,3903070975790,0,1,139,1926441020750,399,6,1,3896851404890,0,2,395,37317425400,143,2311729224900,415,7,1,4155489397680,0,2] ++ [399,-1810465949530,159,2697017429050,431,7,1,3650592489178,0,2,399,1723812409984,175,2697017429050,447,8,1,3909230481968,0,3,431,-2069103942320,415,1970071325696,191,3082305633200,479,8,1,246258915712,0,2,415,31273843855744,223,3082305633200,511,9,1,0,0,3,479,2216330241408,447,35183074337712,255,3467593837350])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511],34,511,-23314003559476,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2678659386965,-15736099493202,18041244099209,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] [⟨1,3927949259390,-15736099493202,19394558211820,[(0, -1249289872425)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,2672439816065,0,18035024528309,[(0, 6219570900)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] [⟨3,3921729688490,0,20533604273159,[(2, -2498579744850),(1, 12439141800)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3921729688490,-15736099493202,20533604273159,[(1, 12439141800)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3915510117590,0,20514945560459,[(5, 18658712700),(3, 18658712700)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1410710801840,-15736099493202,14360081296720,[(1, 5034476915100)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3912963410247,0,24375311301248,[(9, -7506757825221),(3, 26298834729)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1404491230940,-15736099493202,14341422584020,[(9, 18658712700),(5, 7551715372650)],[13,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3906743839347,0,24350433017648,[(13, -10009010433628),(11, 24878283600),(7, 35065112972)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4174148110380,0,21549497531619,[(7, -1034551971160)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4165381832137,0,25643622981598,[(23, 43831391215),(15, -1293189963950)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3669251201878,0,22687984555365,[(7, 985035662848)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3660484923635,0,26277213096842,[(39, 43831391215),(15, 1231294578560)],[47,63,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3927889194668,0,23981174519315,[(39, -1293189963950),(23, 1231294578560)],[55,63,119,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3919122916425,0,27829041053582,[(55, 52597669458),(47, -1551827956740),(31, 1477553494272)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,264917628412,0,2003345121779,[(23, 19546152409840)],[87,95,119,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,256151350169,0,2188240089790,[(87, 52597669458),(31, 23455382891808)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,18658712700,0,525791627507,[(87, 1477553494272),(55, 23455382891808)],[119,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,9892434457,0,464427679806,[(119, 61363947701),(95, 1723812409984),(63, 27364613373776)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,4288359179940,0,31142519146144,[(11, -1501583078772)],[139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,4282139609040,0,31111421291644,[(139, 31097854500),(15, -1876978848465)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4540777601830,0,32663249248384,[(143, -1551827956740),(31, -2252374618158)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,4035880693328,0,32930971743564,[(143, 1477553494272),(47, -2252374618158)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4294518686118,0,34741437693094,[(175, -1810465949530),(159, 1723812409984),(63, -2627770387851)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,631547119862,0,5298635874608,[(159, 27364613373776),(95, -2627770387851)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,385288204150,0,3467593837350,[(223, 1970071325696),(191, 31273843855744),(127, -3003166157544)],[255,511]⟩]) (HAppend.hAppend (List.replicate 139 (default : Site)) [⟨27,3903070975790,0,31717025573022,[(139, 1926441020750)],[395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,3896851404890,0,31679708147622,[(395, 37317425400),(143, 2311729224900)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,4155489397680,0,33490174097152,[(399, -1810465949530),(159, 2697017429050)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,3650592489178,0,33113970395392,[(399, 1723812409984),(175, 2697017429050)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,3909230481968,0,35183074337712,[(431, -2069103942320),(415, 1970071325696),(191, 3082305633200)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,246258915712,0,2216330241408,[(415, 31273843855744),(223, 3082305633200)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 2216330241408),(447, 35183074337712),(255, 3467593837350)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(33, 375, 2289368879465448),(32, 72, 134624110756747),(31, 144, -3625332150353032),(30, 36, -856649357814173),(29, 36, -965707090050605),(28, 14, -355831906547395),(27, 3, -76065620870157),(26, 159, 2791016911179),(25, 36, -136490180794632),(24, 72, -2021336533880190),(23, 22, -584285208445654),(22, 22, -643863043648890),(21, 11, -305307259427338),(20, 3, -81844943932407),(19, 51, -8860119717879),(18, 9, -24190764457986),(17, 14, -57859845938900),(16, 3, -19317294859488),(15, 28, -717704333055806),(14, 6, -150038427432162),(13, 11, -270454916655570),(12, 3, -71896989186984),(11, 11, -296709555897674),(10, 3, -77955752089008),(9, 8, -208539778270711),(8, 2, -67981495707956),(7, 3, -77340194696091),(6, 1, -35264916010003),(5, 3, -74852096175528),(4, 1, -40286953783303),(3, 2, -50357218023527),(2, 1, -23307783988576),(1, 1, -40299392925103),(0, 1, -39050103052678)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,29,[]⟩,⟨7,11,[]⟩,⟨9,12,[]⟩,⟨11,0,[]⟩,⟨13,6,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,16,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,37,[1,2]⟩,⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨395,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R05876

namespace NOTTKernel.R05876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05876

namespace NOTTKernel.R05876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05876

namespace NOTTKernel.R05876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05876

namespace NOTTKernel.R05876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05876

namespace NOTTKernel.R05876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05876

namespace NOTTKernel.R05876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R05876

namespace NOTTKernel.R05876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,139],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05876
