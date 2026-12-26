import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,15,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001446834775,[],[[401586956819700000,0,1,2],[287933776752700000,0,3,4],[287948288541200000,0,4,5],[67502272220000000,1,6],[2189212603350000000,1,7],[1808543470000000,1,0],[1808543470000000,1,1],[1808543470000000,1,2],[1808543470000000,1,3],[1808543470000000,1,4],[1808543470000000,1,5]]⟩
def wire : List Int := (([8,7,-5372622745865,22,0,0,0,226756613639,0,0,1,1,0,226575759292,0,1,0,180854347,2,1,0,226575759292,0,1,0,180854347,3,2,1,226394904945,0,2,2,361708694,1,361708694,5,2,1,226394904945,0,1,1,4016231276891,7,3,1,226214050598] ++ [0,2,5,542563041,3,542563041,13,3,1,226214050598,0,1,5,542563041,15,4,1,226033196251,0,2,13,723417388,7,723417388,19,3,1,226214050598,0,1,3,2879880330568,23,4,1,226033196251,0,2,19,723417388,7,2880061184915,31,5,1,225852341904,0,2]) ++ ([23,904271735,15,904271735,45,4,1,226033196251,0,1,13,2880206302800,47,5,1,225852341904,0,2,45,904271735,15,2880387157147,63,6,1,225671487557,0,2,47,1085126082,31,1085126082,79,5,1,219282969029,0,1,15,33751136110,95,6,1,219102114682,0,2,79,1085126082] ++ ([31,40501363332,111,6,1,219102114682,0,2,79,2880568011494,47,40501363332,127,7,1,218921260335,0,3,111,1265980429,95,1265980429,63,47251590554,175,6,1,6931081569,0,1,47,1313527562010,191,7,1,6750227222,0,2,175,1265980429,63,1532448822345,239,7,1,180854347,0,2] ++ [175,47251590554,111,1532448822345,255,8,1,0,0,3,239,1446834776,191,54001817776,127,1751370082680])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,175,191,239,255],22,255,-5372622745865,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,226756613639,0,1590248581408,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,175,191,239,255]⟩] [⟨1,226575759292,0,1590067727061,[(0, 180854347)],[1,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,226575759292,0,1590067727061,[(0, 180854347)],[2,3,7,15,19,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨3,226394904945,0,1589706018367,[(2, 361708694),(1, 361708694)],[3,7,15,19,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,226394904945,0,1589706018367,[(1, 4016231276891)],[5,7,13,15,23,31,45,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,226214050598,0,1589163455326,[(5, 542563041),(3, 542563041)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,226214050598,0,1589163455326,[(5, 542563041)],[13,15,31,45,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,226033196251,0,1588440037938,[(13, 723417388),(7, 723417388)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,226214050598,0,1589163455326,[(3, 2879880330568)],[19,23,31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,226033196251,0,1588440037938,[(19, 723417388),(7, 2880061184915)],[23,31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,225852341904,0,1587535766203,[(23, 904271735),(15, 904271735)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨11,226033196251,0,1363130259075,[(13, 2880206302800)],[45,47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,225852341904,0,1362225987340,[(45, 904271735),(15, 2880387157147)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,225671487557,0,1586450640121,[(47, 1085126082),(31, 1085126082)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,219282969029,0,1753721189191,[(15, 33751136110)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,219102114682,0,1752636063109,[(79, 1085126082),(31, 40501363332)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,219102114682,0,1533895657121,[(79, 2880568011494),(47, 40501363332)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,218921260335,0,1751370082680,[(111, 1265980429),(95, 1265980429),(63, 47251590554)],[127,255]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨18,6931081569,0,48698425330,[(47, 1313527562010)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6750227222,0,54001817776,[(175, 1265980429),(63, 1532448822345)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨20,180854347,0,1446834776,[(175, 47251590554),(111, 1532448822345)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 1446834776),(191, 54001817776),(127, 1751370082680)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(21, 69, 29226593439842),(20, 14, 18195147854517),(19, 19, 5349498113161),(18, 5, 6163111288401),(17, 36, -58413665728924),(16, 9, -1996260787759),(15, 13, -34832552188144),(14, 4, -13316513128746),(13, 14, -22274226590215),(12, 5, -404526521649),(11, 1, 1524538251214),(10, 9, -21884891833714),(9, 5, -8441512606143),(8, 2, -4984399704512),(7, 4, -13451517673186),(6, 1, -1355668051586),(5, 3, -12098743291152),(4, 1, -1356210614627),(3, 2, -10744160365648),(2, 1, -5372441891518),(1, 1, -5372441891518),(0, 1, -5372622745865)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,53,59,64]
def hB000P00000_2 : List Nat := [104,110,115,116,120,121]
def batchB000 : List Choice := [⟨3,130,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,28,[]⟩,⟨7,23,[]⟩,⟨13,16,[]⟩,⟨15,12,[]⟩,⟨19,5,[]⟩,⟨23,4,[]⟩]
def batchB007 : List Choice := [⟨31,6,[1]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB007))⟩
end NOTTKernel.R09843

namespace NOTTKernel.R09843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09843

namespace NOTTKernel.R09843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09843

namespace NOTTKernel.R09843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09843

namespace NOTTKernel.R09843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 77853067256359801293800048349478557349047408601115416111560831635166974291444399634033183814508570396995604261583375445622089377418421588651033425749805331520802807072736015724267939009281703749162106827504288890173947872624490327883808592781765788862591318100671995878263271831451932007805143336352862101860932927585762475463757736059112533560208586089171518162619843844927033810709172523560011803876826986468081535525427581303715872105313659910917045227155228748239445767089415468838898684909017940100688027539503713406978080022549)] 10 60237862350376717480075945064451)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 12, 1060734515219630464527167931692812864518073656832130860019486814679662962220223253046931162445026531644398736182244833239346521712613329597678660033896321055183082731499281921321674872782552351330935300157450929814808642556560990704843875694203719831206912292514256722832082300303781922245222727737398643449018590834518367339806169408873658267725867362485875633226697089851413)] 4 816375199759),(Sparse.frame 126 [(1125899906842624, 12, 338765497966609812398562058631115690797700773255177856274168163436468071446665204425058803311480980683451568867104587995489449333634242311672579348994622742970550512171477891517717315194889604961192242469907129867269225349805070521562341891784870248746135473578531280836864375006033394998058074931575641846485141284809691267570176507071287622963295657860294213425313444920105508200330507790824816661)] 3 398620703),(Sparse.frame 127 [(1125899906842624, 16, 77853067256359801293800048349478557349047408601115416111560831635166974291444399634033183814508570396995604261583375445622089377418421588651033425749805331520802807072736015724267939009281703749162106827504288890173947872624490327883808592781765788862591318100671995878263271831451932007805143336352862101860932927585762475463757736059112533560208586089171518162619843844927033810709172523560011803876826986468081535525427581303715872105313659910917045227155228748239445767089415468838898684909017940100688027539503713406978080022549)] 7 7012610131685705562131)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 130 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 34 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09843

namespace NOTTKernel.R09843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09843

namespace NOTTKernel.R09843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09843

namespace NOTTKernel.R09843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09843

namespace NOTTKernel.R09843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB007))
end NOTTKernel.R09843

namespace NOTTKernel.R09843
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,15,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09843
