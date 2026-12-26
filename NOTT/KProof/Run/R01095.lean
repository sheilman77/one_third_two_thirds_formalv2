import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,95],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014263422600,[],[[332662727984600000,0,5,6],[22897006303220000,7,4,5],[219183604491600000,4,5,6],[80549974651000000000,5,3,6],[105564303513250000000,25,7,20,173],[17829278250000000,1,0],[17829278250000000,1,1],[17829278250000000,1,2],[17829278250000000,1,3],[17829278250000000,1,4],[17829278250000000,1,5],[17829278250000000,1,6],[17829278250000000,1,7]]⟩
def wire : List Int := (([8,4,-17841084894668,22,0,0,0,2125549492862,0,0,1,1,1,2204316539688,0,1,0,-78767046826,2,1,1,2123766565037,0,1,0,1782927825,3,2,1,2202533611863,0,2,2,-157534093652,1,3565855650,5,2,1,2202533611863,0,1,1,3565855650,7,3,1,2929421439775] ++ [0,2,5,-2180663483736,3,-2180663483736,9,2,1,2041433662561,0,1,1,325765754254,11,3,1,2039650734736,0,2,9,5348783475,3,488648631381,13,3,1,2039650734736,0,2,9,5348783475,5,488648631381,15,4,1,2926104226718,0,3,13,-3545813967928,11,-3545813967928,7,13268852228,23,4]) ++ ([1,68832789962,0,1,7,11442354599252,31,5,1,65515576905,0,2,23,16586065285,15,14302943249065,39,4,1,2865937433287,0,1,7,253936025952,47,5,1,2862620220230,0,2,39,16586065285,15,317420032440,55,5,1,5348783474,0,2,39,14302943249065,23,317420032440,63,6,1,2031570417] ++ ([0,3,55,19903278342,47,17163531898878,31,380904038928,79,5,1,5037141654391,0,1,15,-7228559858519,95,6,1,2176553004578,0,2,79,17163531898878,31,-9339597286192,111,6,1,4973657647903,0,2,79,380904038928,47,-12666224566038,127,7,1,2113068998090,0,3,111,20024120548691,95,444388045416,63,-14777261993711] ++ [223,7,1,63484006488,0,1,95,14791482986630,255,8,1,0,0,2,223,507872051904,127,16904551984720])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,223,255],22,255,-17841084894668,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2125549492862,0,11570553251480,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] [⟨1,2204316539688,0,11729870272957,[(0, -78767046826)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2123766565037,0,11568770323655,[(0, 1782927825)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,2202533611863,0,11726304417307,[(2, -157534093652),(1, 3565855650)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2202533611863,0,11726304417307,[(1, 3565855650)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2929421439775,0,13906967901043,[(5, -2180663483736),(3, -2180663483736)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2041433662561,0,13270672094549,[(1, 325765754254)],[9,11,13,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2039650734736,0,13265323311074,[(9, 5348783475),(3, 488648631381)],[11,15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2039650734736,0,13265323311074,[(9, 5348783475),(5, 488648631381)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2926104226718,0,16811137279002,[(13, -3545813967928),(11, -3545813967928),(7, 13268852228)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,68832789962,0,2464613301791,[(7, 11442354599252)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,65515576905,0,2508194029937,[(23, 16586065285),(15, 14302943249065)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2865937433287,0,16450136518416,[(7, 253936025952)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,2862620220230,0,19290821889887,[(39, 16586065285),(15, 317420032440)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5348783474,0,2147193269351,[(39, 14302943249065),(23, 317420032440)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2031570417,0,2127289991009,[(55, 19903278342),(47, 17163531898878),(31, 380904038928)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5037141654391,0,32462886937412,[(15, -7228559858519)],[79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2176553004578,0,15299355038534,[(79, 17163531898878),(31, -9339597286192)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,4973657647903,0,36928672533411,[(79, 380904038928),(47, -12666224566038)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2113068998090,0,16904551984720,[(111, 20024120548691),(95, 444388045416),(63, -14777261993711)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,63484006488,0,507872051904,[(95, 14791482986630)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 507872051904),(127, 16904551984720)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(21, 85, 118653749805992),(20, 19, 15008153999636),(19, 66, -1021704404171340),(18, 19, -582333387157140),(17, 19, -266030022746334),(16, 8, -223430077980069),(15, 28, -148479321731991),(14, 6, -41792835646655),(13, 11, -222622071262077),(12, 3, -59609590605535),(11, 11, -77172629809177),(10, 3, -26044334885635),(9, 8, -165601599111917),(8, 2, -35016374858228),(7, 3, -52524562287342),(6, 1, -17594086187240),(5, 3, -60371398683391),(4, 1, -17916286085844),(3, 2, -35913122146339),(2, 1, -17839301966843),(1, 1, -17919851941494),(0, 1, -17841084894668)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,107,[]⟩]
def batchB001 : List Choice := [⟨2,82,[]⟩]
def batchB002 : List Choice := [⟨3,61,[]⟩]
def batchB003 : List Choice := [⟨5,55,[]⟩,⟨7,36,[]⟩]
def batchB005 : List Choice := [⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB005)))⟩
end NOTTKernel.R01095

namespace NOTTKernel.R01095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01095

namespace NOTTKernel.R01095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01095

namespace NOTTKernel.R01095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01095

namespace NOTTKernel.R01095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 20, 493320418632303105001870773919053010578583773172920949787289236159984361672171166567097359028496620999793853371998123493127929079576746183543861055233311902247958705935013065636785378486196204679227798717549689166693460950391390028392540775779738951064103730027371060816283940314008845810117899905799976814634381394877602377870031038871584381294182938909628411920997167647671397941491085999975553414231736156742982000310945750728896969603021890030533057837441017095825443268082373286664155498705771143808372224564190011847433350071802695905169728179200823221227818886533520446832727836676528667185111194526075425713803319064552436757758427711860717831627039660108643843062321783496901057711170614063302086863949845)] 14 702773047234681208663755976564603548229179393)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 4, 77788595307595512525364483046578365225553861866590711978782917652454578217278893874128039557695576988677033705532121316922190939172885)] 1 63),(Sparse.frame 126 [(18014398509481984, 8, 3200030811976637340179596013493079438859920436853459275435511190050511191829005246842851291028367983409207404097929937585357344845147096544513619387304966369355193624498173127948434354278801862644856367905589032309712757705431042353751557270741938595118837183738080785916720036028437)] 1 63),(Sparse.frame 127 [(18014398509481984, 20, 493320418632303105001870773919053010578583773172920949787289236159984361672171166567097359028496620999793853371998123493127929079576746183543861055233311902247958705935013065636785378486196204679227798717549689166693460950391390028392540775779738951064103730027371060816283940314008845810117899905799976814634381394877602377870031038871584381294182938909628411920997167647671397941491085999975553414231736156742982000310945750728896969603021890030533057837441017095825443268082373286664155498705771143808372224564190011847433350071802695905169728179200823221227818886533520446832727836676528667185111194526075425713803319064552436757758427711860717831627039660108643843062321783496901057711170614063302086863949845)] 5 1108780364412959)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 107 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 11 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01095

namespace NOTTKernel.R01095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01095

namespace NOTTKernel.R01095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01095

namespace NOTTKernel.R01095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01095

namespace NOTTKernel.R01095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01095

namespace NOTTKernel.R01095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01095

namespace NOTTKernel.R01095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB005)))
end NOTTKernel.R01095

namespace NOTTKernel.R01095
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,95],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01095
