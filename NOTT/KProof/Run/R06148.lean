import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,159],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072958042656,[],[[47366923636110000,7,6,7],[2297479684770000000000,5,7,8],[263307636389000,12,5,7],[2702520315230000000,27,9418],[81064491840000000,1,0],[81064491840000000,1,1],[81064491840000000,1,2],[81064491840000000,1,3],[81064491840000000,1,4],[81064491840000000,1,5],[81064491840000000,1,6],[81064491840000000,1,7],[81064491840000000,1,8]]⟩
def wire : List Int := (([9,6,-23979010828648,28,0,0,0,2775478357885,-16215121891380,0,1,1,0,2767371908701,-16215121891380,1,0,8106449184,2,1,1,2767371908701,0,1,0,8106449184,3,2,1,2759265459517,0,2,2,16212898368,1,16212898368,5,2,1,2759265459517,-16215121891380,1,1,16212898368,7,3,1,2751159010333] ++ ([0,2,5,24319347552,3,24319347552,9,2,1,2759265459517,-16215121891380,1,1,16212898368,11,3,1,2751159010333,0,2,9,24319347552,3,24319347552,13,3,1,2751159010333,-16215121891380,2,9,24319347552,5,24319347552,15,4,1,2743052561149,0,3,13,32425796736,11,32425796736,7,32425796736,23,4] ++ [1,6217837132895,0,1,7,-13866712490248,31,5,1,6209730683711,0,2,23,40532245920,15,-17333390612810,39,4,1,2479744924760,0,1,7,1085656342292,47,5,1,2471638475576,0,2,39,40532245920,15,1357070427865,55,5,1,5946423047322,0,2,39,-17333390612810,23,1357070427865,63,6,1,5938316598138])) ++ ([0,3,55,48638695104,47,-20800068735372,31,1628484513438,95,6,1,287626983941,0,1,31,35532622198620,127,7,1,16212898368,0,2,95,1899898599011,63,41454725898390,151,5,1,6614771314171,0,1,23,-1984670906380,159,6,1,6606664864987,0,2,151,48638695104,31,-2381605087656,183,6,1,6343357228598] ++ ([0,2,151,1628484513438,55,-2381605087656,191,7,1,6335250779414,0,3,183,56745144288,159,1899898599011,63,-2778539268932,223,7,1,684561165217,0,2,159,41454725898390,95,-2778539268932,255,8,1,413147079644,0,3,223,2171312684584,191,47376829598160,127,-3175473450208,415,7,1,6193517785343,0,1,159,2892029557508] ++ [447,8,1,5922103699770,0,2,415,2171312684584,191,3305176637152,479,8,1,271414085573,0,2,415,47376829598160,223,3305176637152,511,9,1,0,0,3,479,2442726770157,447,53298933297930,255,3718323716796])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511],28,511,-23979010828648,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2775478357885,-16215121891380,20723044943249,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2767371908701,-16215121891380,20714938494065,[(0, 8106449184)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] [⟨2,2767371908701,0,20714938494065,[(0, 8106449184)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2759265459517,0,20698725595697,[(2, 16212898368),(1, 16212898368)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2759265459517,-16215121891380,20698725595697,[(1, 16212898368)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2751159010333,0,20674406248145,[(5, 24319347552),(3, 24319347552)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2759265459517,-16215121891380,20698725595697,[(1, 16212898368)],[9,11,13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2751159010333,0,20674406248145,[(9, 24319347552),(3, 24319347552)],[11,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2751159010333,-16215121891380,20674406248145,[(9, 24319347552),(5, 24319347552)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2743052561149,0,20641980451409,[(13, 32425796736),(11, 32425796736),(7, 32425796736)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6217837132895,0,38015903310139,[(7, -13866712490248)],[23,31,55,63,95,127,151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6209730683711,0,37975371064219,[(23, 40532245920),(15, -17333390612810)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2479744924760,0,21238039675526,[(7, 1085656342292)],[39,47,55,63,127,183,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2471638475576,0,21197507429606,[(39, 40532245920),(15, 1357070427865)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5946423047322,0,42046214860082,[(39, -17333390612810),(23, 1357070427865)],[55,63,127,183,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,5938316598138,0,41997576164978,[(55, 48638695104),(47, -20800068735372),(31, 1628484513438)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,287626983941,0,2442748865599,[(31, 35532622198620)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,16212898368,0,542850266588,[(95, 1899898599011),(63, 41454725898390)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,6614771314171,0,47251268000803,[(23, -1984670906380)],[151,159,183,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6606664864987,0,47202629305699,[(151, 48638695104),(31, -2381605087656)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,6343357228598,0,51151898459244,[(151, 1628484513438),(55, -2381605087656)],[183,191,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6335250779414,0,51095153314956,[(183, 56745144288),(159, 1899898599011),(63, -2778539268932)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,684561165217,0,5747903407309,[(159, 41454725898390),(95, -2778539268932)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,413147079644,0,3718323716796,[(223, 2171312684584),(191, 47376829598160),(127, -3175473450208)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6193517785343,0,49819556368317,[(159, 2892029557508)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,5922103699770,0,53298933297930,[(415, 2171312684584),(191, 3305176637152)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,271414085573,0,2442726770157,[(415, 47376829598160),(223, 3305176637152)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 2442726770157),(447, 53298933297930),(255, 3718323716796)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(27, 219, 1737636295464249),(26, 39, 106899447781660),(25, 65, -2479187403446092),(24, 14, -548028945394868),(23, 115, 122620015295568),(22, 25, -90976637126512),(21, 51, -2130120844130152),(20, 9, -358603805376105),(19, 14, -588517359199980),(18, 3, -119345266590516),(17, 39, -2940165510416),(16, 11, -52261508545740),(15, 28, -1132309866708717),(14, 6, -229854361799967),(13, 11, -248739557907540),(12, 3, -68534147373756),(11, 11, -443120352730560),(10, 3, -113391253871376),(9, 8, -191183570694464),(8, 2, -80290988049848),(7, 3, -71791116400632),(6, 1, -40169813372476),(5, 3, -71791116400632),(4, 1, -40169813372476),(3, 2, -47909382962192),(2, 1, -23970904379464),(1, 1, -40186026270844),(0, 1, -40194132720028)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,17,[]⟩,⟨7,2,[]⟩,⟨9,15,[]⟩,⟨11,2,[]⟩,⟨13,9,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06148

namespace NOTTKernel.R06148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06148

namespace NOTTKernel.R06148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06148

namespace NOTTKernel.R06148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06148

namespace NOTTKernel.R06148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06148

namespace NOTTKernel.R06148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06148

namespace NOTTKernel.R06148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,159],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06148
