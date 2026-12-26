import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,31,31,319],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036785848200,[],[[31223275476680000,7,6,7],[34388362261660000,7,7,8],[26446397583430000000,1,9],[797875052643000000000,5,8,9],[36785848200000000,1,0],[36785848200000000,1,1],[36785848200000000,1,2],[36785848200000000,1,3],[36785848200000000,1,4],[36785848200000000,1,5],[36785848200000000,1,6],[36785848200000000,1,7],[36785848200000000,1,8]]⟩
def wire : List Int := ((([10,2,-28067818148658,37,0,0,0,2677747021721,0,0,1,1,0,2674068436901,0,1,0,3678584820,2,1,1,2674068436901,0,1,0,3678584820,3,2,1,2670389852081,0,2,2,7357169640,1,7357169640,5,2,1,2670389852081,0,1,1,7357169640,7,3,1,2666711267261] ++ [0,2,5,11035754460,3,11035754460,9,2,1,2670389852081,0,1,1,7357169640,11,3,1,2666711267261,0,2,9,11035754460,3,11035754460,13,3,1,2666711267261,0,2,9,11035754460,5,11035754460,15,4,1,2663032682441,0,3,13,14714339280,11,14714339280,7,14714339280,23,4]) ++ ([1,2663032682441,0,1,7,14714339280,31,5,1,5088006406251,0,2,23,-12124868619050,15,-12124868619050,34,2,1,2670389852081,0,1,2,7357169640,35,3,1,2666711267261,0,2,34,11035754460,3,11035754460,39,4,1,2663032682441,0,2,35,14714339280,7,14714339280,43,4,1,2663032682441] ++ [0,2,35,14714339280,11,14714339280,47,5,1,2659354097621,0,3,43,18392924100,39,18392924100,15,18392924100,55,5,1,2659354097621,0,2,39,18392924100,23,18392924100,63,6,1,5084327821431,0,3,55,-14549842342860,47,-14549842342860,31,22071508920,95,6,1,1185945761791,0,1,31,23412363866760])) ++ (([127,7,1,1182267176971,0,2,95,25750093740,63,27314424511220,159,6,1,3913096398920,0,1,31,7049460043986,191,7,1,3909417814100,0,2,159,25750093740,63,8224370051317,223,7,1,11035754460,0,2,159,27314424511220,95,8224370051317,255,8,1,7357169640,0,3,223,29428678560,191,31216485155680] ++ [127,9399280058648,287,6,1,6927413942311,0,1,31,-11036445216360,319,7,1,6923735357491,0,2,287,25750093740,63,-12875852752420,351,7,1,3025353297851,0,2,287,27314424511220,95,-12875852752420,383,8,1,3021674713031,0,3,351,29428678560,319,31216485155680,127,-14715260288480,415,7,1,5752503934980,0,2]) ++ ([287,8224370051317,159,-12875852752420,447,8,1,5748825350160,0,3,415,29428678560,319,9399280058648,191,-14715260288480,479,8,1,1850443290520,0,3,415,31216485155680,351,9399280058648,223,-14715260288480,511,9,1,1846764705700,0,4,479,33107263380,447,35118545800140,383,10574190065979,255,-16554667824540,831,8,1,5076970651791,0,1] ++ [319,14774117645600,895,9,1,1174910007331,0,2,831,35118545800140,383,16620882351300,959,9,1,3902060644460,0,2,831,10574190065979,447,16620882351300,1023,10,1,0,0,3,959,39020606444600,895,11749100073310,511,18467647057000])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023],37,1023,-28067818148658,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2677747021721,0,21491059058247,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] [⟨1,2674068436901,0,21487380473427,[(0, 3678584820)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend [⟨2,2674068436901,0,21487380473427,[(0, 3678584820)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] [⟨3,2670389852081,0,21480023303787,[(2, 7357169640),(1, 7357169640)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2670389852081,0,21480023303787,[(1, 7357169640)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2666711267261,0,21468987549327,[(5, 11035754460),(3, 11035754460)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2670389852081,0,21480023303787,[(1, 7357169640)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2666711267261,0,21468987549327,[(9, 11035754460),(3, 11035754460)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2666711267261,0,21468987549327,[(9, 11035754460),(5, 11035754460)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2663032682441,0,21454273210047,[(13, 14714339280),(11, 14714339280),(7, 14714339280)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2663032682441,0,21454273210047,[(7, 14714339280)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5088006406251,0,33579141829097,[(23, -12124868619050),(15, -12124868619050)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2670389852081,0,24120984477308,[(2, 7357169640)],[34,35,39,43,47,55,63,127,191,255,319,383,447,511,831,895,959,1023]⟩] [⟨13,2666711267261,0,24109948722848,[(34, 11035754460),(3, 11035754460)],[35,39,43,47,55,63,127,191,255,319,383,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2663032682441,0,24095234383568,[(35, 14714339280),(7, 14714339280)],[39,47,55,63,127,191,255,319,383,447,511,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2663032682441,0,24095234383568,[(35, 14714339280),(11, 14714339280)],[43,47,63,127,191,255,319,383,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2659354097621,0,24076841459468,[(43, 18392924100),(39, 18392924100),(15, 18392924100)],[47,63,127,191,255,319,383,447,511,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2659354097621,0,24076841459468,[(39, 18392924100),(23, 18392924100)],[55,63,127,191,255,319,383,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,5084327821431,0,38626683802328,[(55, -14549842342860),(47, -14549842342860),(31, 22071508920)],[63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,1185945761791,0,10166777962337,[(31, 23412363866760)],[95,127,223,255,351,383,479,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,1182267176971,0,11312259291108,[(95, 25750093740),(63, 27314424511220)],[127,255,383,511,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,3913096398920,0,29256832422240,[(31, 7049460043986)],[159,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨22,3909417814100,0,33129464388140,[(159, 25750093740),(63, 8224370051317)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,11035754460,0,1942407911020,[(159, 27314424511220),(95, 8224370051317)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,7357169640,0,1912979232460,[(223, 29428678560),(191, 31216485155680),(127, 9399280058648)],[255,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,6927413942311,0,55214458890248,[(31, -11036445216360)],[287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨26,6923735357491,0,59586467580290,[(287, 25750093740),(63, -12875852752420)],[319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,3025353297851,0,27900034379028,[(287, 27314424511220),(95, -12875852752420)],[351,383,479,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,3021674713031,0,28369982424610,[(351, 29428678560),(319, 31216485155680),(127, -14715260288480)],[383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,5752503934980,0,49717239476060,[(287, 8224370051317),(159, -12875852752420)],[415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,5748825350160,0,53586192857140,[(415, 29428678560),(319, 9399280058648),(191, -14715260288480)],[447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨31,1850443290520,0,18500754320380,[(415, 31216485155680),(351, 9399280058648),(223, -14715260288480)],[479,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,1846764705700,0,18467647057000,[(479, 33107263380),(447, 35118545800140),(383, 10574190065979),(255, -16554667824540)],[511,1023]⟩] (List.replicate 319 (default : Site))) (HAppend.hAppend [⟨33,5076970651791,0,46867645873450,[(319, 14774117645600)],[831,895,959,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,1174910007331,0,11749100073310,[(831, 35118545800140),(383, 16620882351300)],[895,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨35,3902060644460,0,39020606444600,[(831, 10574190065979),(447, 16620882351300)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨36,0,0,0,[(959, 39020606444600),(895, 11749100073310),(511, 18467647057000)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959]⟩
def initial : Sparse.Cells := [(36, 788, 3362529412706634),(35, 175, -5113165832567514),(34, 175, -1415149568620590),(33, 51, -2000170760008398),(32, 438, -7082683237705512),(31, 66, -1154535301219806),(30, 124, -5713268177485245),(29, 22, -978452966837423),(28, 124, -3267014055980532),(27, 22, -588470425727976),(26, 51, -2753650759933998),(25, 11, -563115807494548),(24, 124, -563171219558805),(23, 22, -157423017023063),(22, 51, -1710696889920712),(21, 11, -364170849630742),(20, 51, -767102769474078),(19, 11, -184178907580228),(18, 40, -1675784093373790),(17, 9, -252113754387222),(16, 20, -560252787527160),(15, 6, -168186193802748),(14, 6, -168186193802748),(13, 3, -84137239919214),(12, 1, -28056782394198),(11, 11, -441714910114588),(10, 3, -84093096901374),(9, 8, -224248258403664),(8, 2, -56091493279476),(7, 3, -84137239919214),(6, 1, -28056782394198),(5, 3, -84137239919214),(4, 1, -28056782394198),(3, 2, -56113564788396),(2, 1, -28064139563838),(1, 1, -28064139563838),(0, 1, -28067818148658)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,28,[]⟩,⟨3,26,[]⟩,⟨5,24,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,22,[]⟩,⟨11,20,[]⟩,⟨13,19,[]⟩]
def batchB007 : List Choice := [⟨15,18,[]⟩,⟨23,18,[]⟩,⟨31,16,[]⟩,⟨34,10,[]⟩,⟨35,9,[]⟩,⟨39,7,[]⟩,⟨43,6,[]⟩]
def batchB014 : List Choice := [⟨47,5,[]⟩,⟨55,5,[]⟩,⟨63,4,[]⟩,⟨95,14,[]⟩,⟨127,4,[]⟩,⟨159,6,[]⟩,⟨191,2,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB007 batchB014))⟩
end NOTTKernel.R04143

namespace NOTTKernel.R04143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04143

namespace NOTTKernel.R04143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04143

namespace NOTTKernel.R04143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04143

namespace NOTTKernel.R04143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04143

namespace NOTTKernel.R04143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04143

namespace NOTTKernel.R04143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04143

namespace NOTTKernel.R04143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04143

namespace NOTTKernel.R04143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB007 passB014))
end NOTTKernel.R04143

namespace NOTTKernel.R04143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,31,31,319],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04143
