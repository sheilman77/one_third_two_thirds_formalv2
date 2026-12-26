import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023058179080,[],[[296753119935900000,4,1,2],[33701091144930000,7,4,5],[14612528582700000,4,6,7],[548703200962000000000,5,5,7],[2967531199359000000,27,8688],[28822723850000000,1,0],[28822723850000000,1,1],[28822723850000000,1,2],[28822723850000000,1,3],[28822723850000000,1,4],[28822723850000000,1,5],[28822723850000000,1,6],[28822723850000000,1,7]]⟩
def wire : List Int := (([8,6,-23583379140881,23,0,0,0,3206625649748,-17805187196154,0,1,1,0,3419779648677,-17805187196154,1,0,-213153998929,2,1,1,20175906691,0,1,0,3186449743057,3,2,1,233329905620,0,2,2,-426307997858,1,6372899486114,5,2,1,7554736125708,-17805187196154,1,1,-8269912954062,7,3,1,4368286382651] ++ [0,2,5,9559349229171,3,-12404869431093,9,2,1,3416897376292,-17805187196154,1,1,5764544770,11,3,1,230447633235,0,2,9,9559349229171,3,8646817155,13,3,1,7551853853323,-17805187196154,2,9,-12404869431093,5,8646817155,15,4,1,4365404110266,0,3,13,12745798972228,11,-16539825908124,7,11529089540,23,4]) ++ ([1,157654375366,0,1,7,16842528029140,31,5,1,165410023790,0,2,23,-38778242120,15,20999970432380,37,3,1,9824556565892,-17805187196154,1,5,-6809461320552,39,4,1,6638106822835,0,2,37,12745798972228,7,-9079281760736,45,4,1,9821674293507,-17805187196154,2,37,11529089540,13,-9079281760736,47,5,1,6645862471259] ++ ([0,3,45,15879059111240,39,-38778242120,15,-11402291804965,55,5,1,2427474815550,0,2,39,21053160036425,23,-11349102200920,63,6,1,2445868384783,0,3,55,-110361415398,47,25199964518856,31,-13682750165958,95,6,1,5764544770,0,1,31,957872874120,127,7,1,2286222905763,0,2,95,-15963208526951,63,1117518353140] ++ [175,6,1,4359639565496,0,1,47,13717337434578,191,7,1,159645479020,0,2,175,29399958605332,63,16003560340341,255,8,1,0,0,2,191,1277163832160,127,18289783246104])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,175,191,255],23,255,-23583379140881,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3206625649748,-17805187196154,10443469694399,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,175,191,255]⟩] [⟨1,3419779648677,-17805187196154,14056227435314,[(0, -213153998929)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,20175906691,0,7257019951342,[(0, 3186449743057)],[2,3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨3,233329905620,0,7683327949200,[(2, -426307997858),(1, 6372899486114)],[3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7554736125708,-17805187196154,29647546609464,[(1, -8269912954062)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4368286382651,0,20088197380293,[(5, 9559349229171),(3, -12404869431093)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3416897376292,-17805187196154,17303941346700,[(1, 5764544770)],[9,11,13,15,31,45,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,230447633235,0,7744592117529,[(9, 9559349229171),(3, 8646817155)],[11,15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7551853853323,-17805187196154,37030216997881,[(9, -12404869431093),(5, 8646817155)],[13,15,31,45,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4365404110266,0,24284418025653,[(13, 12745798972228),(11, -16539825908124),(7, 11529089540)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,157654375366,0,3245669351153,[(7, 16842528029140)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,165410023790,0,3284447593273,[(23, -38778242120),(15, 20999970432380)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,9824556565892,-17805187196154,50969321765756,[(5, -6809461320552)],[37,39,45,47,55,63,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,6638106822835,0,38223522793528,[(37, 12745798972228),(7, -9079281760736)],[39,47,55,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,9821674293507,-17805187196154,58359747802597,[(37, 11529089540),(13, -9079281760736)],[45,47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6645862471259,0,42480688691357,[(45, 15879059111240),(39, -38778242120),(15, -11402291804965)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2427474815550,0,17170362757103,[(39, 21053160036425),(23, -11349102200920)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2445868384783,0,17280724172501,[(55, -110361415398),(47, 25199964518856),(31, -13682750165958)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,5764544770,0,2326574719153,[(31, 957872874120)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,2286222905763,0,18289783246104,[(95, -15963208526951),(63, 1117518353140)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,4359639565496,0,30677122437492,[(47, 13717337434578)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,159645479020,0,1277163832160,[(175, 29399958605332),(63, 16003560340341)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 1277163832160),(127, 18289783246104)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(22, 92, 211059533610874),(21, 48, 103635554713926),(20, 15, -332555681577033),(19, 44, -758630347875308),(18, 11, -86987525712193),(17, 33, -532925634020274),(16, 7, -123802449646574),(15, 15, -538315743095703),(14, 3, -178691940737668),(13, 4, -138931660500669),(12, 1, -56681094610578),(11, 11, -97524127327513),(10, 3, -35036122688845),(9, 8, -230371433371348),(8, 2, -103863811695158),(7, 3, -52460996780937),(6, 1, -41595955791194),(5, 3, -85563706776265),(4, 1, -49871633290026),(3, 2, -38246871049378),(2, 1, -20396929397824),(1, 1, -41601720335964),(0, 1, -41388566337035)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,187,[]⟩]
def batchB001 : List Choice := [⟨3,77,[]⟩]
def batchB002 : List Choice := [⟨5,47,[]⟩,⟨7,23,[]⟩]
def batchB004 : List Choice := [⟨9,57,[]⟩,⟨11,15,[]⟩,⟨13,13,[]⟩]
def batchB007 : List Choice := [⟨15,8,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R05562

namespace NOTTKernel.R05562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05562

namespace NOTTKernel.R05562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05562

namespace NOTTKernel.R05562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05562

namespace NOTTKernel.R05562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 16, 1526606474821279742174856909155965030355342716118588262379077999795824453693262767366185677752782431713850774892746048807172899212773492464718509298567335037990059157862232186373032779841496219404876121256244484674133262344339323111510338403739126416175750494885739841624196165900029370091327794444621820329513234862168725818972127352006129101039995567404564585714866271053346319716969471134614844389187534722716266496497099570390416971008553547216266565484142844064938789149841708366512620803616960960005938719448536051155781519231918191883991734735877718700054)] 8 14358282333115170179520514)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(18014398509481984, 8, 572798622403277623233614482974410914265932232119784794428737712539961159716325248515502096536167413313615397183900175244091824099132421416555914511012210460990334667549161860268102395181428182512701972340440975475111657308547894383877231022341752950806)] 3 398522391),(Sparse.frame 125 [(36028797018963968, 8, 218334348746338187394554629308043219958903396324840843148150909959069671279072346162624782366609350435092000700439508363120522851792914244985154950815060617014431090992607105219641635583392559484552470852160270307359982687241356653506103482003687882102413065888121615957303556998426669078)] 2 194591),(Sparse.frame 126 [(18014398509481984, 16, 3246048726553962866169281528692777025411547237073786843851432701283701627010811795306896468399188368051547261123627895357737937553841677673389221200774008981993490588718226378455242792535203129398967398595766631652229527384052931656142361374511696236033725036712397326335423506238925414457269547585162051568853870339550131445793809684786985333371749773134315537175394255232532509912427112052449922963440466823610516195772271044413968074772180438341705482135828830321339471633489303128575889323507936869453312785086721801322503216279404496150959750752260699292235595798)] 2 194591),(Sparse.frame 127 [(9007199254740992, 16, 1526606474821279742174856909155965030355342716118588262379077999795824453693262767366185677752782431713850774892746048807172899212773492464718509298567335037990059157862232186373032779841496219404876121256244484674133262344339323111510338403739126416175750494885739841624196165900029370091327794444621820329513234862168725818972127352006129101039995567404564585714866271053346319716969471134614844389187534722716266496497099570390416971008553547216266565484142844064938789149841708366512620803616960960005938719448536051155781519231918191883991734735877718700054)] 7 7010880045466391689219)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 187 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 91 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05562

namespace NOTTKernel.R05562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05562

namespace NOTTKernel.R05562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05562

namespace NOTTKernel.R05562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05562

namespace NOTTKernel.R05562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05562

namespace NOTTKernel.R05562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05562

namespace NOTTKernel.R05562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB007)))
end NOTTKernel.R05562

namespace NOTTKernel.R05562
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05562
