import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,35],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056125955032,[],[[48595732891650000,7,4,5],[2129412692428000000000,5,5,7],[14042671083500000,25,6,20000,159707],[136508029836850000000,25,7,20,173],[70157443790000000,1,0],[70157443790000000,1,1],[70157443790000000,1,2],[70157443790000000,1,3],[70157443790000000,1,4],[70157443790000000,1,5],[70157443790000000,1,6],[70157443790000000,1,7]]⟩
def wire : List Int := (([8,4,-24568533297766,27,0,0,0,3067139973438,0,0,1,1,1,3060124229059,0,1,0,7015744379,2,1,1,3060124229059,0,1,0,7015744379,3,2,1,6390368118130,0,2,2,-6660487778142,1,-6660487778142,5,2,1,3053108484680,0,1,1,14031488758,7,3,1,6383352373751] ++ ([0,2,5,-9990731667213,3,21047233137,9,2,1,3053108484680,0,1,1,14031488758,11,3,1,6383352373751,0,2,9,-9990731667213,3,21047233137,13,3,1,3046092740301,0,2,9,21047233137,5,21047233137,15,4,1,6376336629372,0,3,13,-13320975556284,11,28062977516,7,28062977516,23,4] ++ [1,308916399186,0,1,7,24297743898260,31,5,1,301900654807,0,2,23,35078721895,15,30372179872825,35,3,1,6984100278060,0,1,3,-1781196479790,39,4,1,6977084533681,0,2,35,28062977516,7,-2374928639720,43,4,1,6977084533681,0,2,35,28062977516,11,-2374928639720,47,5,1,6970068789302])) ++ ([0,3,43,35078721895,39,35078721895,15,-2968660799650,55,5,1,902648559116,0,2,39,30372179872825,23,-2968660799650,63,6,1,895632814737,0,3,55,42094466274,47,36446615847390,31,-3562392959580,95,6,1,14031488758,0,1,31,1727214996294,127,7,1,607763648688,0,2,95,-4156125119510,63,2015084162343] ++ ([163,4,1,6376336629372,0,1,35,2431054594752,167,5,1,6369320884993,0,2,163,35078721895,39,3038818243440,171,5,1,6369320884993,0,2,163,35078721895,43,3038818243440,175,6,1,6362305140614,0,3,171,42094466274,167,42094466274,47,3646581892128,183,6,1,294884910428,0,2,167,36446615847390] ++ [55,3646581892128,191,7,1,287869166049,0,3,183,49110210653,175,42521051821955,63,4254345540816,255,8,1,0,0,2,191,2302953328392,127,4862109189504])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255],27,255,-24568533297766,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3067139973438,0,16796337252367,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] (HAppend.hAppend [⟨1,3060124229059,0,16789321507988,[(0, 7015744379)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] [⟨2,3060124229059,0,20126581141438,[(0, 7015744379)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩])) (HAppend.hAppend [⟨3,6390368118130,0,26787068919580,[(2, -6660487778142),(1, -6660487778142)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3053108484680,0,16775290019230,[(1, 14031488758)],[5,7,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6383352373751,0,26766021686443,[(5, -9990731667213),(3, 21047233137)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3053108484680,0,19505450615966,[(1, 14031488758)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6383352373751,0,32833441916629,[(9, -9990731667213),(3, 21047233137)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3046092740301,0,19484403382829,[(9, 21047233137),(5, 21047233137)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6376336629372,0,32805378939113,[(13, -13320975556284),(11, 28062977516),(7, 28062977516)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,308916399186,0,2468277788183,[(7, 24297743898260)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,301900654807,0,2433199066288,[(23, 35078721895),(15, 30372179872825)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6984100278060,0,36398888281514,[(3, -1781196479790)],[35,39,43,47,55,63,127,163,167,171,175,183,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,6977084533681,0,36370825303998,[(35, 28062977516),(7, -2374928639720)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6977084533681,0,43038993438493,[(35, 28062977516),(11, -2374928639720)],[43,47,63,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6970068789302,0,43003914716598,[(43, 35078721895),(39, 35078721895),(15, -2968660799650)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,902648559116,0,5998645431173,[(39, 30372179872825),(23, -2968660799650)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,895632814737,0,6557298869208,[(55, 42094466274),(47, 36446615847390),(31, -3562392959580)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,14031488758,0,705984069994,[(31, 1727214996294)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,607763648688,0,4862109189504,[(95, -4156125119510),(63, 2015084162343)],[127,255]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6376336629372,0,38833758108330,[(35, 2431054594752)],[163,167,171,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,6369320884993,0,38798679386435,[(163, 35078721895),(39, 3038818243440)],[167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,6369320884993,0,44866099616621,[(163, 35078721895),(43, 3038818243440)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6362305140614,0,44824005150347,[(171, 42094466274),(167, 42094466274),(47, 3646581892128)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,294884910428,0,2352063539045,[(167, 36446615847390),(55, 3646581892128)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,287869166049,0,2302953328392,[(183, 49110210653),(175, 42521051821955),(63, 4254345540816)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(191, 2302953328392),(127, 4862109189504)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,163,167,171,175,183,191]⟩
def initial : Sparse.Cells := [(26, 132, 727769364610710),(25, 84, 420595110317786),(24, 15, 17296539997155),(23, 32, -998398302965674),(22, 7, -215895243287536),(21, 7, -215895243287536),(20, 2, -61144294433134),(19, 48, -119655066388196),(18, 11, -31371580894035),(17, 37, -117124223186242),(16, 8, -51107182784063),(15, 18, -632835612976742),(14, 5, -170015197515392),(13, 5, -170015197515392),(12, 2, -66006403622638),(11, 11, -50370945853269),(10, 3, -24046902233846),(9, 8, -269406718767708),(8, 2, -49052877662984),(7, 3, -96940133928626),(6, 1, -24547486064629),(5, 3, -96940133928626),(4, 1, -24547486064629),(3, 2, -62444010663058),(2, 1, -24561517553387),(1, 1, -24561517553387),(0, 1, -24568533297766)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,14,[]⟩,⟨7,6,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨23,16,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00963

namespace NOTTKernel.R00963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00963

namespace NOTTKernel.R00963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00963

namespace NOTTKernel.R00963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00963

namespace NOTTKernel.R00963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00963

namespace NOTTKernel.R00963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00963

namespace NOTTKernel.R00963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,35],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00963
