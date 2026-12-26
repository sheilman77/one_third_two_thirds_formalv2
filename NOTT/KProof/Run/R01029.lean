import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007006510255,[],[[501132464756800000,0,6,7],[23084296116180000,7,4,5],[134012287040650000000,25,7,20,173],[8758137820000000,1,0],[8758137820000000,1,1],[8758137820000000,1,2],[8758137820000000,1,3],[8758137820000000,1,4],[8758137820000000,1,5],[8758137820000000,1,6],[8758137820000000,1,7]]⟩
def wire : List Int := (([8,4,-24128409527923,27,0,0,0,2687252251068,0,0,1,1,1,2686376437286,0,1,0,875813782,2,1,1,2686376437286,0,1,0,875813782,3,2,1,2685500623504,0,2,2,1751627564,1,1751627564,5,2,1,2685500623504,0,1,1,1751627564,7,3,1,3258384989690] ++ ([0,2,5,-1718653098558,3,-1718653098558,9,2,1,2685500623504,0,1,1,1751627564,11,3,1,2684624809722,0,2,9,2627441346,3,2627441346,13,3,1,2684624809722,0,2,9,2627441346,5,2627441346,15,4,1,3257509175908,0,3,13,-2291537464744,11,-2291537464744,7,3503255128,23,4] ++ [1,375319384323,0,1,7,11532262421468,31,5,1,374443570541,0,2,23,4379068910,15,14415328026835,39,4,1,5565938787526,0,1,7,-9230215191344,47,5,1,5565062973744,0,2,39,4379068910,15,-11537768989180,55,5,1,2682873182159,0,2,39,14415328026835,23,-11537768989180,63,6,1,2681997368377])) ++ ([0,3,55,5254882692,47,17298393632202,31,-13845322787016,73,3,1,2684624809722,0,1,9,2627441346,75,4,1,2683748995940,0,2,73,3503255128,11,3503255128,77,4,1,2683748995940,0,2,73,3503255128,13,3503255128,79,5,1,3256633362126,0,3,77,-2864421830930,75,-2864421830930,15,4379068910] ++ ([95,6,1,373567756759,0,2,79,17298393632202,31,5254882692,111,6,1,5564187159962,0,2,79,-13845322787016,47,5254882692,127,7,1,2681121554595,0,3,111,20181459237569,95,-16152876584852,63,6130696474,175,6,1,2883941419149,0,1,47,21098053975138,191,7,1,875813782,0,2,175,20181459237569] ++ [63,23779175529733,239,7,1,2883065605367,0,2,175,6130696474,111,18767850882165,255,8,1,0,0,3,239,23064524842936,191,7006510256,127,21448972436760])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,175,191,239,255],27,255,-24128409527923,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2687252251068,0,15121966567766,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,2686376437286,0,15121090753984,[(0, 875813782)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,175,191,239,255]⟩] [⟨2,2686376437286,0,15121090753984,[(0, 875813782)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,2685500623504,0,15119339126420,[(2, 1751627564),(1, 1751627564)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2685500623504,0,15119339126420,[(1, 1751627564)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3258384989690,0,16837992224978,[(5, -1718653098558),(3, -1718653098558)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2685500623504,0,17427768738037,[(1, 1751627564)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2684624809722,0,17425141296691,[(9, 2627441346),(3, 2627441346)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2684624809722,0,17425141296691,[(9, 2627441346),(5, 2627441346)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3257509175908,0,19716678761435,[(13, -2291537464744),(11, -2291537464744),(7, 3503255128)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,375319384323,0,5305729803510,[(7, 11532262421468)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,374443570541,0,5301350734600,[(23, 4379068910),(15, 14415328026835)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5565938787526,0,35875686042761,[(7, -9230215191344)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5565062973744,0,38753496765436,[(39, 4379068910),(15, -11537768989180)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2682873182159,0,21460358015926,[(39, 14415328026835),(23, -11537768989180)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2681997368377,0,21455103133234,[(55, 5254882692),(47, 17298393632202),(31, -13845322787016)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨16,2684624809722,0,19733570908308,[(9, 2627441346)],[73,75,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2683748995940,0,19730067653180,[(73, 3503255128),(11, 3503255128)],[75,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,2683748995940,0,19730067653180,[(73, 3503255128),(13, 3503255128)],[77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,3256633362126,0,22594489484110,[(77, -2864421830930),(75, -2864421830930),(15, 4379068910)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,373567756759,0,5296095851908,[(79, 17298393632202),(31, 5254882692)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5564187159962,0,41630431674329,[(79, -13845322787016),(47, 5254882692)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2681121554595,0,21448972436760,[(111, 20181459237569),(95, -16152876584852),(63, 6130696474)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2883941419149,0,20188465747825,[(47, 21098053975138)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,875813782,0,7006510256,[(175, 20181459237569),(63, 23779175529733)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,2883065605367,0,23064524842936,[(175, 6130696474),(111, 18767850882165)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 23064524842936),(191, 7006510256),(127, 21448972436760)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(26, 156, 106164073878229),(25, 37, -700180064459539),(24, 39, 66963618896453),(23, 11, -175030628449525),(22, 80, -1830197948588101),(21, 26, -1013180996607518),(20, 26, -276113041352692),(19, 15, -398449736335847),(18, 3, -72358954170309),(17, 4, -96478605560412),(16, 1, -24123154645231),(15, 28, -645818719099805),(14, 6, -139527792307473),(13, 11, -407109222176043),(12, 3, -105223951129437),(11, 11, -137197013209487),(10, 3, -42936518291001),(9, 8, -209596256339896),(8, 2, -48246309290462),(7, 3, -72369463935693),(6, 1, -24125782086577),(5, 3, -77533305555405),(4, 1, -24125782086577),(3, 2, -48251564173154),(2, 1, -24127533714141),(1, 1, -24127533714141),(0, 1, -24128409527923)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,76,[]⟩]
def batchB001 : List Choice := [⟨2,54,[]⟩,⟨3,37,[]⟩]
def batchB003 : List Choice := [⟨5,34,[]⟩,⟨7,26,[]⟩,⟨9,20,[]⟩,⟨11,8,[]⟩]
def batchB007 : List Choice := [⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,16,[]⟩,⟨31,6,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨73,5,[]⟩,⟨75,3,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R01029

namespace NOTTKernel.R01029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01029

namespace NOTTKernel.R01029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01029

namespace NOTTKernel.R01029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01029

namespace NOTTKernel.R01029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01029

namespace NOTTKernel.R01029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01029

namespace NOTTKernel.R01029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01029

namespace NOTTKernel.R01029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01029

namespace NOTTKernel.R01029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R01029

namespace NOTTKernel.R01029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01029
