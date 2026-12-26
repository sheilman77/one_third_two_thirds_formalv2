import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,13,159],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10081558383067,[],[[50000000000000000,7,6,7],[26883862371440000000,1,8],[2320675805419000000000,5,7,8],[90620425630000000,1,0],[90620425630000000,1,1],[90620425630000000,1,2],[90620425630000000,1,3],[90620425630000000,1,4],[90620425630000000,1,5],[90620425630000000,1,6],[90620425630000000,1,7]]⟩
def wire : List Int := (([9,2,-26610759982247,31,0,0,0,2760882577648,0,0,1,1,0,2751820535085,0,1,0,9062042563,2,1,1,2751820535085,0,1,0,9062042563,3,2,1,2742758492522,0,2,2,18124085126,1,18124085126,5,2,1,2742758492522,0,1,1,18124085126,7,3,1,2733696449959] ++ ([0,2,5,27186127689,3,27186127689,9,2,1,2742758492522,0,1,1,18124085126,11,3,1,2733696449959,0,2,9,27186127689,3,27186127689,13,3,1,6297122255378,0,2,9,-10663091288568,5,-10663091288568,15,4,1,6288060212815,0,3,13,36248170252,11,-14217455051424,7,-14217455051424,23,4] ++ [1,2724634407396,0,1,7,36248170252,31,5,1,6278998170252,0,2,23,-17771818814280,15,45310212815,35,3,1,2733696449959,0,1,3,27186127689,39,4,1,2724634407396,0,2,35,36248170252,7,36248170252,43,4,1,2724634407396,0,2,35,36248170252,11,36248170252,47,5,1,6278998170252])) ++ (([0,3,43,-17771818814280,39,-17771818814280,15,45310212815,55,5,1,2715572364833,0,2,39,45310212815,23,45310212815,63,6,1,6269936127689,0,3,55,-21326182577136,47,54372255378,31,54372255378,95,6,1,27186127689,0,1,31,37510872255378,127,7,1,18124085126,0,2,95,63434297941,63,43762684297941] ++ [141,4,1,6646708601977,0,1,13,-1398345386396,143,5,1,6637646559414,0,2,141,45310212815,15,-1747931732995,159,6,1,6628584516851,0,2,143,54372255378,31,-2097518079594,175,6,1,6628584516851,0,2,143,54372255378,47,-2097518079594,191,7,1,6619522474288,0,3,175,63434297941,159,63434297941]) ++ ([63,-2447104426193,223,7,1,376772474288,0,2,159,43762684297941,95,-2447104426193,255,8,1,367710431725,0,3,223,72496340504,191,50014496340504,127,-2796690772792,415,7,1,6260874085126,0,1,159,2573973022075,447,8,1,6251812042563,0,2,415,72496340504,191,2941683453800,479,8,1,9062042563,0,2] ++ [415,50014496340504,223,2941683453800,511,9,1,0,0,3,479,81558383067,447,56266308383067,255,3309393885525])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479,511],31,511,-26610759982247,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2760882577648,0,20405811277402,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2751820535085,0,20396749234839,[(0, 9062042563)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩] [⟨2,2751820535085,0,20396749234839,[(0, 9062042563)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2742758492522,0,20378625149713,[(2, 18124085126),(1, 18124085126)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2742758492522,0,20378625149713,[(1, 18124085126)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2733696449959,0,20351439022024,[(5, 27186127689),(3, 27186127689)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2742758492522,0,23942050955132,[(1, 18124085126)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2733696449959,0,23914864827443,[(9, 27186127689),(3, 27186127689)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,6297122255378,0,38168568049119,[(9, -10663091288568),(5, -10663091288568)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6288060212815,0,38132319878867,[(13, 36248170252),(11, -14217455051424),(7, -14217455051424)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2724634407396,0,20315190851772,[(7, 36248170252)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6278998170252,0,38087009666052,[(23, -17771818814280),(15, 45310212815)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2733696449959,0,23030763216605,[(3, 27186127689)],[35,39,43,47,55,63,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,2724634407396,0,22994515046353,[(35, 36248170252),(7, 36248170252)],[39,47,55,63,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,2724634407396,0,26557940851772,[(35, 36248170252),(11, 36248170252)],[43,47,63,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,6278998170252,0,44329759666052,[(43, -17771818814280),(39, -17771818814280),(15, 45310212815)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2715572364833,0,22949204833538,[(39, 45310212815),(23, 45310212815)],[55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,6269936127689,0,44275387410674,[(55, -21326182577136),(47, 54372255378),(31, 54372255378)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,27186127689,0,576137410674,[(31, 37510872255378)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,18124085126,0,512703112733,[(95, 63434297941),(63, 43762684297941)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨20,6646708601977,0,46885608603001,[(13, -1398345386396)],[141,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,6637646559414,0,46840298390186,[(141, 45310212815),(15, -1747931732995)],[143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,6628584516851,0,46785926134808,[(143, 54372255378),(31, -2097518079594)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6628584516851,0,53387324523970,[(143, 54372255378),(47, -2097518079594)],[175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,6619522474288,0,53323890226029,[(175, 63434297941),(159, 63434297941),(63, -2447104426193)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,376772474288,0,3023241836867,[(159, 43762684297941),(95, -2447104426193)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,367710431725,0,3309393885525,[(223, 72496340504),(191, 50014496340504),(127, -2796690772792)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨27,6260874085126,0,50096054723571,[(159, 2573973022075)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,6251812042563,0,56266308383067,[(415, 72496340504),(191, 2941683453800)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,9062042563,0,81558383067,[(415, 50014496340504),(223, 2941683453800)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 81558383067),(447, 56266308383067),(255, 3309393885525)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(30, 326, 2856560609781980),(29, 53, 282926248567256),(28, 107, -4350688877672618),(27, 21, -830299571996736),(26, 166, 350146262599472),(25, 32, -31212473108192),(24, 86, -3774896505853266),(23, 28, -1209079340613748),(22, 21, -884353005460311),(21, 10, -410246745112880),(20, 2, -77290021059044),(19, 48, -13070169524526),(18, 11, -38957689216519),(17, 37, -1594029576609175),(16, 8, -211798634750416),(15, 18, -761620992621956),(14, 5, -132600697783085),(13, 5, -132600697783085),(12, 2, -53112775453738),(11, 11, -451577284025677),(10, 3, -79560418669851),(9, 8, -319063890615506),(8, 2, -74493330286252),(7, 3, -79669163180607),(6, 1, -26583573854558),(5, 3, -79669163180607),(4, 1, -26583573854558),(3, 2, -53167147709116),(2, 1, -26601697939684),(1, 1, -26601697939684),(0, 1, -26610759982247)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,11,[1,2,3]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04958

namespace NOTTKernel.R04958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04958

namespace NOTTKernel.R04958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04958

namespace NOTTKernel.R04958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04958

namespace NOTTKernel.R04958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04958

namespace NOTTKernel.R04958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04958

namespace NOTTKernel.R04958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,13,159],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04958
