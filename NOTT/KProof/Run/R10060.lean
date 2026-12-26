import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003788526638,[],[[641174563286500000,0,1,2],[188821281946300000,0,5,6],[28170402028500000,2,1,2],[22419649086800000,4,4,5],[5639492586610000000,1,6],[3490289756650000,7,5,6],[5412180910000000,1,0],[5412180910000000,1,1],[5412180910000000,1,2],[5412180910000000,1,3],[5412180910000000,1,4],[5412180910000000,1,5]]⟩
def wire : List Int := (([7,7,-6849452959148,20,0,0,0,567196567204,0,0,1,1,0,566655349113,0,1,0,541218091,2,1,0,3247308543,0,1,0,563949258661,3,2,1,2706090452,0,2,2,1082436182,1,1127898517322,5,2,1,1232594828030,0,1,1,5079866675031,7,3,1,668645569369] ++ [0,2,5,1691847775983,3,-1997818436751,15,4,1,684425855814,0,1,7,-63121145780,21,3,1,991535614536,0,1,5,723177640482,23,4,1,427586355875,0,2,21,2255797034644,7,964236853976,31,5,1,443366642320,0,2,23,-78901432225,15,1205296067470,47,5,1,455979496490,0,1]) ++ ([15,1142231796620,63,6,1,214920282996,0,2,47,1446355280964,31,1370678155944,69,3,1,1017674545034,0,1,5,2532973668451,71,4,1,453725286373,0,2,69,2255797034644,7,2747893951447,79,5,1,469505572818,0,2,71,-78901432225,15,2962814234443,85,4,1,776615331540,0,2,69,964236853976] ++ [21,2747893951447,87,5,1,212666072879,0,3,85,2819746293305,71,1205296067470,23,2962814234443,95,6,1,228446359324,0,3,87,-94681718670,79,1446355280964,31,3177734517439,111,6,1,241059213494,0,2,79,1370678155944,47,1289521697976,127,7,1,0,0,3,111,1687414494458,95,1599124515268,63,1504441980972]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127],20,127,-6849452959148,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,567196567204,0,2327668816759,[],[0,1,2,3,5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127]⟩] [⟨1,566655349113,0,2890535639238,[(0, 541218091)],[1,3,5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127]⟩]) (HAppend.hAppend [⟨2,3247308543,0,1763719558098,[(0, 563949258661)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127]⟩] [⟨3,2706090452,0,1762637121916,[(2, 1082436182),(1, 1127898517322)],[3,7,15,23,31,47,63,71,79,87,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1232594828030,0,5452303334650,[(1, 5079866675031)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,668645569369,0,3760455558667,[(5, 1691847775983),(3, -1997818436751)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,684425855814,0,4080416204386,[(7, -63121145780)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨7,991535614536,0,5052015739335,[(5, 723177640482)],[21,23,31,63,85,87,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,427586355875,0,2796218704691,[(21, 2255797034644),(7, 964236853976)],[23,31,63,87,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,443366642320,0,2875120136916,[(23, -78901432225),(15, 1205296067470)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,455979496490,0,2950797261936,[(15, 1142231796620)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,214920282996,0,1504441980972,[(47, 1446355280964),(31, 1370678155944)],[63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,1017674545034,0,4965535898712,[(5, 2532973668451)],[69,71,79,85,87,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,453725286373,0,2709738864068,[(69, 2255797034644),(7, 2747893951447)],[71,79,87,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,469505572818,0,3045479796232,[(71, -78901432225),(15, 2962814234443)],[79,95,111,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,776615331540,0,4324189089903,[(69, 964236853976),(21, 2747893951447)],[85,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,212666072879,0,1504442796598,[(85, 2819746293305),(71, 1205296067470),(23, 2962814234443)],[87,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,228446359324,0,1599124515268,[(87, -94681718670),(79, 1446355280964),(31, 3177734517439)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,241059213494,0,1687414494458,[(79, 1370678155944),(47, 1289521697976)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 1687414494458),(95, 1599124515268),(63, 1504441980972)],[127]⟩]))))))).toArray,[3,5,7,15,21,23,31,47,63,69,71,79,85,87,95,111]⟩
def initial : Sparse.Cells := [(19, 44, 37480983639307),(18, 10, -11887280788200),(17, 24, 2920813167312),(16, 10, 8951636135834),(15, 2, 3430191982304),(14, 7, -12509656274671),(13, 4, -4814861160175),(12, 1, 763928602425),(11, 10, -23850101860537),(10, 3, -12840936699065),(9, 7, -24942978095972),(8, 4, -11975628480557),(7, 1, -1045867425544),(6, 3, -16267632088925),(5, 3, -16078268651585),(4, 1, -1769045066026),(3, 2, -12005434488040),(2, 1, -6285503700487),(1, 1, -6848911741057),(0, 1, -6849452959148)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,3,23,24,25,27,33,34,46,48,49,51,52,53,54,56,72,73,74,76,80,81,82,84,87,88,89,94,96]
def hB000P00000_2 : List Nat := [97,98,100,101,102,103,105,106,112,113,125,127,128,130,131,132,134,138,139,140,142,145,146,147,152,153,155,156,158,159,160,162,163,164,165]
def batchB000 : List Choice := [⟨3,166,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,4,[]⟩,⟨7,8,[6,7]⟩,⟨15,6,[4,5]⟩,⟨21,4,[]⟩,⟨23,4,[3]⟩,⟨31,4,[2,3]⟩,⟨47,9,[1,3,4,6,7,8]⟩,⟨63,4,[1,2,3]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R10060

namespace NOTTKernel.R10060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10060

namespace NOTTKernel.R10060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10060

namespace NOTTKernel.R10060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10060

namespace NOTTKernel.R10060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 13, 4607827642359621149570530200739460416689492473161933221379064183292652520412114017982106798704009777232619897089393250841417798531821254731859737445130559822773566409615776709392937455927516108654349005465760929740226733128426663053461876531932258380549324762524426523431682191808340016284808765852977436551755741294393307210069007639271569151088651601263939042734108282072658799297756990991104118536319542104691744787)] 7 4650273405590097115139)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(1125899906842624, 2, 3718300598945272991776181006301154542524287588596464026244082286611)] 1 63),(Sparse.frame 126 [(1125899906842624, 13, 5185612872745354662719146218674648106016939446238706598463795461565496498430788124034196614796668868722590096698779462777596132558996397826316031400646792500538784320733593192668562436118210531798113617774397804139989424022022483280124706138980805676672762842499810152615037025824209632946214819417594824439804464893572438848423072555135880611725522986728558970291935502329518150434101067012927275269816904199752725889267754161094675)] 1 63),(Sparse.frame 127 [(281474976710656, 13, 4607827642359621149570530200739460416689492473161933221379064183292652520412114017982106798704009777232619897089393250841417798531821254731859737445130559822773566409615776709392937455927516108654349005465760929740226733128426663053461876531932258380549324762524426523431682191808340016284808765852977436551755741294393307210069007639271569151088651601263939042734108282072658799297756990991104118536319542104691744787)] 6 2270641311323289607)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 166 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 70 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10060

namespace NOTTKernel.R10060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10060

namespace NOTTKernel.R10060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10060

namespace NOTTKernel.R10060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R10060

namespace NOTTKernel.R10060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10060
