import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,51],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024392802042,[],[[16236555304890000,7,2,3],[214264047167400000,4,3,4],[323576641465700000,4,4,5],[21461251576800000000,1,6],[855297111506000000000,5,5,6],[34846860060000000,1,0],[34846860060000000,1,1],[34846860060000000,1,2],[34846860060000000,1,3],[34846860060000000,1,4],[34846860060000000,1,5]]⟩
def wire : List Int := (([7,2,-15410636494088,27,0,0,0,2167033273713,0,0,1,1,0,2723092396148,0,1,0,-556059122435,2,1,1,2555096609032,0,1,0,-388063335319,3,2,1,4202016637961,0,2,2,-3293840057858,1,-2957848483626,5,2,1,692392597550,0,1,1,4061399597196,7,3,1,2171316839363] ++ ([0,2,5,-4436772725439,3,6092099395794,9,2,1,2044638542620,0,1,1,1356907707056,11,3,1,3523562784433,0,2,9,-4436772725439,3,2035361560584,13,3,1,13938744022,0,2,9,6092099395794,5,2035361560584,15,4,1,1492862985835,0,3,13,-5915696967252,11,8122799194392,7,2713815414112,18,2] ++ [1,1066937958719,0,1,2,2976317300626,19,3,1,2713857987648,0,2,18,-4940760086787,3,4464475950939,23,4,1,683158189050,0,2,19,8122799194392,7,5952634601252,27,4,1,2035404134120,0,2,19,2713815414112,11,5952634601252,31,5,1,4704335522,0,3,27,10153498992990,23,3392269267640,15,7440793251565])) ++ ([35,3,1,5488140348613,0,1,3,-3858371131956,39,4,1,3457440550015,0,2,35,8122799194392,7,-5144494842608,43,4,1,4809686495085,0,2,35,2713815414112,11,-5144494842608,47,5,1,2778986696487,0,3,43,10153498992990,39,3392269267640,15,-6430618553260,51,4,1,3999981698300,0,2,35,5952634601252] ++ ([19,-5144494842608,55,5,1,1969281899702,0,3,51,10153498992990,39,7440793251565,23,-6430618553260,59,5,1,3321527844772,0,3,51,3392269267640,43,7440793251565,27,-6430618553260,63,6,1,1290828046174,0,4,59,12184198791588,55,4070723121168,47,8928951901878,31,-7716742263912,115,5,1,2709153652126,0,1,51,6454140230870] ++ [119,6,1,678453853528,0,2,115,12184198791588,55,7744968277044,123,6,1,2030699798598,0,2,115,4070723121168,59,7744968277044,127,7,1,0,0,3,123,14214898590186,119,4749176974696,63,9035796323218])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127],27,127,-15410636494088,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2167033273713,0,8384852378964,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2723092396148,0,8940911501399,[(0, -556059122435)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] [⟨2,2555096609032,0,10869679735177,[(0, -388063335319)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩])) (HAppend.hAppend [⟨3,4202016637961,0,16756057323992,[(2, -3293840057858),(1, -2957848483626)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,692392597550,0,4879511904203,[(1, 4061399597196)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2171316839363,0,10663957928198,[(5, -4436772725439),(3, 6092099395794)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2044638542620,0,8936249739413,[(1, 1356907707056)],[9,11,13,15,27,31,43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3523562784433,0,16882646505263,[(9, -4436772725439),(3, 2035361560584)],[11,15,27,31,43,47,59,63,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,13938744022,0,2844150343619,[(9, 6092099395794),(5, 2035361560584)],[13,15,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1492862985835,0,8759847310871,[(13, -5915696967252),(11, 8122799194392),(7, 2713815414112)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,1066937958719,0,7893362434551,[(2, 2976317300626)],[18,19,23,27,31,51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,2713857987648,0,12834122521338,[(18, -4940760086787),(3, 4464475950939)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,683158189050,0,4711323326946,[(19, 8122799194392),(7, 5952634601252)],[23,31,55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,2035404134120,0,11472553052296,[(19, 2713815414112),(11, 5952634601252)],[27,31,59,63,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4704335522,0,1319054059306,[(27, 10153498992990),(23, 3392269267640),(15, 7440793251565)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5488140348613,0,28057737697697,[(3, -3858371131956)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,3457440550015,0,19934938503305,[(35, 8122799194392),(7, -5144494842608)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4809686495085,0,28118247218086,[(35, 2713815414112),(11, -5144494842608)],[43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2778986696487,0,17964748225096,[(43, 10153498992990),(39, 3392269267640),(15, -6430618553260)],[47,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,3999981698300,0,22647644244730,[(35, 5952634601252),(19, -5144494842608)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1969281899702,0,12494145251740,[(51, 10153498992990),(39, 7440793251565),(23, -6430618553260)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,3321527844772,0,21219995114806,[(51, 3392269267640),(43, 7440793251565),(27, -6430618553260)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,1290828046174,0,9035796323218,[(59, 12184198791588),(55, 4070723121168),(47, 8928951901878),(31, -7716742263912)],[63,127]⟩] (List.replicate 51 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2709153652126,0,16933375766284,[(51, 6454140230870)],[115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,678453853528,0,4749176974696,[(115, 12184198791588),(55, 7744968277044)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,2030699798598,0,14214898590186,[(115, 4070723121168),(59, 7744968277044)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,0,0,0,[(123, 14214898590186),(119, 4749176974696),(63, 9035796323218)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123]⟩
def initial : Sparse.Cells := [(26, 112, 266038798303364),(25, 21, -182678669694383),(24, 21, -59624288693013),(23, 5, -63842615123400),(22, 70, -522409572797022),(21, 16, -263109162609527),(20, 16, -180622159960257),(19, 5, -96113316277750),(18, 18, -272422423429118),(17, 5, -108732601452078),(16, 5, -87096666330958),(15, 2, -45733826251326),(14, 20, -72720866357780),(13, 6, -73844846156164),(12, 6, -46799927254764),(11, 3, -46851274701104),(10, 1, -12822382528781),(9, 8, -92877048523152),(8, 2, -18387622972416),(7, 3, -52992921501152),(6, 1, -14609787909467),(5, 3, -42174953940592),(4, 1, -11905296019327),(3, 2, -38017083987414),(2, 1, -15798699829407),(1, 1, -15966695616523),(0, 1, -15410636494088)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,8,[]⟩,⟨5,23,[]⟩,⟨7,6,[]⟩,⟨9,11,[]⟩,⟨11,4,[]⟩,⟨13,8,[]⟩,⟨15,2,[]⟩,⟨18,7,[]⟩]
def batchB009 : List Choice := [⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R01875

namespace NOTTKernel.R01875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01875

namespace NOTTKernel.R01875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01875

namespace NOTTKernel.R01875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01875

namespace NOTTKernel.R01875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01875

namespace NOTTKernel.R01875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01875

namespace NOTTKernel.R01875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R01875

namespace NOTTKernel.R01875
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,51],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01875
