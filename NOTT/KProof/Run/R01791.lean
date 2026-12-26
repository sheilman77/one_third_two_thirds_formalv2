import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,183],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024429233898,[],[[25666872396200000,3,5,6,5],[48716656380190000,7,6,7],[44241386708620000000,1,8],[450241326479000000000,5,7,8],[27143593220000000,1,0],[27143593220000000,1,1],[27143593220000000,1,2],[27143593220000000,1,3],[27143593220000000,1,4],[27143593220000000,1,5],[27143593220000000,1,6],[27143593220000000,1,7]]⟩
def wire : List Int := (([9,5,-44224985489363,27,0,0,0,4445853545436,0,0,1,1,0,4443139186114,0,1,0,2714359322,2,1,0,4443139186114,0,1,0,2714359322,3,2,0,4440424826792,0,2,2,5428718644,1,5428718644,5,2,1,4440424826792,0,1,1,5428718644,7,3,1,4461580658799] ++ ([0,2,5,-63467496021,3,-63467496021,9,2,1,4440424826792,0,1,1,5428718644,11,3,1,4437710467470,0,2,9,8143077966,3,8143077966,13,3,1,4437710467470,0,2,9,8143077966,5,8143077966,15,4,1,4458866299477,0,3,13,-84623328028,11,-84623328028,7,10857437288,23,4] ++ [1,6119960120286,0,1,7,-6633517845948,31,5,1,6117245760964,0,2,23,13571796610,15,-8291897307435,39,4,1,4178327384187,0,1,7,1133013098448,47,5,1,4175613024865,0,2,39,13571796610,15,1416266373060,55,5,1,5836706845674,0,2,39,-8291897307435,23,1416266373060,63,6,1,5833992486352])) ++ ([0,3,55,16286155932,47,-9950276768922,31,1699519647672,95,6,1,288681993256,0,1,31,34971382606248,127,7,1,5428718644,0,2,95,1982772922284,63,40799946373956,151,5,1,10088428746025,0,1,23,-19842343128695,159,6,1,10085714386703,0,2,151,16286155932,31,-23810811754434,183,6,1,9805175471413] ++ ([0,2,151,1699519647672,55,-23810811754434,191,7,1,9802461112091,0,3,183,19000515254,159,1982772922284,63,-27779280380173,223,7,1,4257150618995,0,2,159,40799946373956,95,-27779280380173,255,8,1,3973897344383,0,3,223,2266026196896,191,46628510141664,127,-31747749005912,439,7,1,5831278127030,0,1,183,27817281410681] ++ [447,8,1,5828563767708,0,2,439,21714874576,191,31791178755064,511,9,1,0,0,2,447,52457073909372,255,35765076099447])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511],27,511,-44224985489363,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4445853545436,0,32611248142536,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend [⟨1,4443139186114,0,32608533783214,[(0, 2714359322)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] [⟨2,4443139186114,0,32608533783214,[(0, 2714359322)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩])) (HAppend.hAppend [⟨3,4440424826792,0,32603105064570,[(2, 5428718644),(1, 5428718644)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4440424826792,0,32603105064570,[(1, 5428718644)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4461580658799,0,32690442751920,[(5, -63467496021),(3, -63467496021)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4440424826792,0,32603105064570,[(1, 5428718644)],[9,11,13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4437710467470,0,32594961986604,[(9, 8143077966),(3, 8143077966)],[11,15,31,47,63,95,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4437710467470,0,32594961986604,[(9, 8143077966),(5, 8143077966)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4458866299477,0,32679585314632,[(13, -84623328028),(11, -84623328028),(7, 10857437288)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6119960120286,0,40985054418677,[(7, -6633517845948)],[23,31,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6117245760964,0,40971482622067,[(23, 13571796610),(15, -8291897307435)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4178327384187,0,34880568495179,[(7, 1133013098448)],[39,47,55,63,127,183,191,255,439,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4175613024865,0,34866996698569,[(39, 13571796610),(15, 1416266373060)],[47,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5836706845674,0,44833559623423,[(39, -8291897307435),(23, 1416266373060)],[55,63,127,183,191,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5833992486352,0,44817273467491,[(55, 16286155932),(47, -9950276768922),(31, 1699519647672)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,288681993256,0,6000100015819,[(31, 34971382606248)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5428718644,0,4017327093535,[(95, 1982772922284),(63, 40799946373956)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,10088428746025,0,78847334826231,[(23, -19842343128695)],[151,159,183,191,223,255,439,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,10085714386703,0,78831048670299,[(151, 16286155932),(31, -23810811754434)],[159,191,223,255,447,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,9805175471413,0,80296070194629,[(151, 1699519647672),(55, -23810811754434)],[183,191,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,9802461112091,0,82393586241111,[(183, 19000515254),(159, 1982772922284),(63, -27779280380173)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,4257150618995,0,38031102296343,[(159, 40799946373956),(95, -27779280380173)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3973897344383,0,35765076099447,[(223, 2266026196896),(191, 46628510141664),(127, -31747749005912)],[255,511]⟩] (HAppend.hAppend (List.replicate 183 (default : Site)) [⟨24,5831278127030,0,52478788783948,[(183, 27817281410681)],[439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,5828563767708,0,52457073909372,[(439, 21714874576),(191, 31791178755064)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 52457073909372),(255, 35765076099447)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,439,447]⟩
def initial : Sparse.Cells := [(26, 175, 463389225860276),(25, 60, -2670256433690416),(24, 9, -402489558023775),(23, 115, -4126762526448033),(22, 25, -970448043849818),(21, 51, -3889312426046089),(20, 9, -652845090719904),(19, 14, -1047449500524594),(18, 3, -212268512646183),(17, 39, -463544517468822),(16, 11, -188625708378705),(15, 28, -1439127809706009),(14, 6, -302810266490133),(13, 11, -472346014770285),(12, 3, -129441890426910),(11, 11, -573310917047433),(10, 3, -152741483260098),(9, 8, -354274970717685),(8, 2, -88417398666862),(7, 3, -132626098000293),(6, 1, -44216842411397),(5, 3, -132840929722254),(4, 1, -44216842411397),(3, 2, -88433684822794),(2, 1, -44222271130041),(1, 1, -44222271130041),(0, 1, -44224985489363)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,41,[]⟩,⟨7,20,[]⟩]
def batchB002 : List Choice := [⟨9,36,[]⟩,⟨11,20,[]⟩,⟨13,20,[]⟩,⟨15,13,[]⟩]
def batchB006 : List Choice := [⟨23,8,[]⟩,⟨31,6,[]⟩,⟨39,5,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R01791

namespace NOTTKernel.R01791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01791

namespace NOTTKernel.R01791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01791

namespace NOTTKernel.R01791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01791

namespace NOTTKernel.R01791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01791

namespace NOTTKernel.R01791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01791

namespace NOTTKernel.R01791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01791

namespace NOTTKernel.R01791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R01791

namespace NOTTKernel.R01791
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,183],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01791
