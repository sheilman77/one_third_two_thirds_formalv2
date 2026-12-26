import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,31,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001364903624,[],[[203302483755200000,0,1,2],[371676310161500000,0,2,3],[410177465179000000,0,3,4],[1486080219960000000,1,7],[1706129530000000,1,0],[1706129530000000,1,1],[1706129530000000,1,2],[1706129530000000,1,3],[1706129530000000,1,4],[1706129530000000,1,5],[1706129530000000,1,6]]⟩
def wire : List Int := (([8,2,-4684838930483,23,0,0,0,149802312667,0,0,1,1,0,149631699714,0,1,0,170612953,2,1,1,149631699714,0,1,0,170612953,3,2,1,149461086761,0,2,2,341225906,1,341225906,5,2,1,149461086761,0,1,1,2033366063458,7,3,1,149290473808] ++ [0,2,5,511838859,3,511838859,9,2,1,149461086761,0,1,1,3717104327521,11,3,1,149290473808,0,2,9,511838859,3,3717274940474,13,3,1,149290473808,0,2,9,2033536676411,5,511838859,15,4,1,149119860855,0,3,13,682451812,11,682451812,7,682451812,19,3]) ++ ([1,149290473808,0,1,3,4102286490649,23,4,1,149119860855,0,2,19,682451812,7,4102457103602,27,4,1,149119860855,0,2,19,3717445553427,11,682451812,31,5,1,148949247902,0,3,27,853064765,23,853064765,15,853064765,37,3,1,149290473808,0,1,5,511838859,39,4] ++ ([1,149119860855,0,2,37,682451812,7,682451812,45,4,1,149119860855,0,2,37,682451812,13,682451812,47,5,1,148949247902,0,3,45,853064765,39,853064765,15,853064765,55,5,1,148949247902,0,2,39,4102627716555,23,853064765,63,6,1,148778634949,0,3,55,1023677718] ++ [47,1023677718,31,1023677718,95,6,1,148778634949,0,1,31,1023677718,127,7,1,148608021996,0,2,95,1194290671,63,1194290671,255,8,1,0,0,1,127,1188864175968])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127,255],23,255,-4684838930483,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,149802312667,0,1193641338652,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127,255]⟩] [⟨1,149631699714,0,1193470725699,[(0, 170612953)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,149631699714,0,1193470725699,[(0, 170612953)],[2,3,7,11,15,19,23,27,31,39,47,55,63,95,127,255]⟩] (HAppend.hAppend [⟨3,149461086761,0,1193129499793,[(2, 341225906),(1, 341225906)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,149461086761,0,1193129499793,[(1, 2033366063458)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,149290473808,0,1192617660934,[(5, 511838859),(3, 511838859)],[7,15,23,31,39,47,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,149461086761,0,1193129499793,[(1, 3717104327521)],[9,11,13,15,27,31,45,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,149290473808,0,1192617660934,[(9, 511838859),(3, 3717274940474)],[11,15,27,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,149290473808,0,1192617660934,[(9, 2033536676411),(5, 511838859)],[13,15,31,45,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,149119860855,0,1191935209122,[(13, 682451812),(11, 682451812),(7, 682451812)],[15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,149290473808,0,1192617660934,[(3, 4102286490649)],[19,23,27,31,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,149119860855,0,1191935209122,[(19, 682451812),(7, 4102457103602)],[23,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,149119860855,0,1191935209122,[(19, 3717445553427),(11, 682451812)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,148949247902,0,1191082144357,[(27, 853064765),(23, 853064765),(15, 853064765)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,149290473808,0,1192617660934,[(5, 511838859)],[37,39,45,47,55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,149119860855,0,1191935209122,[(37, 682451812),(7, 682451812)],[39,47,55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,149119860855,0,1191935209122,[(37, 682451812),(13, 682451812)],[45,47,63,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,148949247902,0,1191082144357,[(45, 853064765),(39, 853064765),(15, 853064765)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,148949247902,0,1191082144357,[(39, 4102627716555),(23, 853064765)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,148778634949,0,1190058466639,[(55, 1023677718),(47, 1023677718),(31, 1023677718)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,148778634949,0,1190058466639,[(31, 1023677718)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,148608021996,0,1188864175968,[(95, 1194290671),(63, 1194290671)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(127, 1188864175968)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127]⟩
def initial : Sparse.Cells := [(22, 60, 8981984731943),(21, 60, -62349865826137),(20, 18, -13967219225187),(19, 42, -48454304041210),(18, 9, 874528753074),(17, 15, -35386181834329),(16, 3, -4233560788588),(15, 4, -14666481528708),(14, 1, -2650790415213),(13, 18, -13985645424111),(12, 5, 3371700806890),(11, 5, -873765908263),(10, 2, -1164081201950),(9, 8, -16498935488508),(8, 2, -1584817728811),(7, 3, -2901156453450),(6, 1, -967563990009),(5, 3, -12018420920743),(4, 1, -2651302254072),(3, 2, -9368654183248),(2, 1, -4684668317530),(1, 1, -4684668317530),(0, 1, -4684838930483)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,148,[]⟩]
def batchB001 : List Choice := [⟨3,66,[]⟩]
def batchB002 : List Choice := [⟨5,89,[]⟩]
def batchB003 : List Choice := [⟨7,28,[]⟩,⟨9,6,[]⟩,⟨11,5,[]⟩,⟨13,6,[]⟩,⟨15,10,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,18,[]⟩,⟨39,6,[]⟩]
def batchB014 : List Choice := [⟨45,8,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB014)))⟩
end NOTTKernel.R02498

namespace NOTTKernel.R02498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02498

namespace NOTTKernel.R02498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02498

namespace NOTTKernel.R02498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02498

namespace NOTTKernel.R02498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 34307044810403973924142468316459247119813794043741378600862063504933464784092708956797038156385930927294740976573827182848251314625050016477821102304258536663119237312466234755593721236030273974651047471183901467674636802171932530506517679770058449022379908479724343580988436481895650785545989697498924775938742773763974977316621058799906016962718936019830484291715631775500852538647774343987592333286450541487530256923558213792450347441405315633254284911720175784617222588915131306692990246831167861480819711169200145932023185866774)] 7 3469393272918444611586)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 11, 60247381788214288616976742066755604483027010946549618300400133757771985016686654048650071217373450687511192041591234716621811083780171373345069778183866208006361000373664209846061503273490357174740814594731024818858104154203607192105276949903187482503798124449562759511749298423379295348522069120014788215823387327992024602328008631219449728812680395759866786560020160534)] 2 96295),(Sparse.frame 126 [(2251799813685248, 15, 701442793540536833664244955352733479197052189091358982477915496571020543800879250691154094657347453946548790183135840478794884627705428236257011675797244471907800401578594571761708645329928717390424066273779593095161289229744648464548835900026546578531233984239834494977228630473981776848658936955773266803806037270695599795918997228699452577874908226234224091958098543919596874250485775355064277206220154121269707230261451339126462888809020769686641269877528246800065605826304171966369100825234604919640086)] 4 403890534411),(Sparse.frame 127 [(1125899906842624, 16, 34307044810403973924142468316459247119813794043741378600862063504933464784092708956797038156385930927294740976573827182848251314625050016477821102304258536663119237312466234755593721236030273974651047471183901467674636802171932530506517679770058449022379908479724343580988436481895650785545989697498924775938742773763974977316621058799906016962718936019830484291715631775500852538647774343987592333286450541487530256923558213792450347441405315633254284911720175784617222588915131306692990246831167861480819711169200145932023185866774)] 5 827167814473735)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 148 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 52 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02498

namespace NOTTKernel.R02498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02498

namespace NOTTKernel.R02498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02498

namespace NOTTKernel.R02498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02498

namespace NOTTKernel.R02498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02498

namespace NOTTKernel.R02498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02498

namespace NOTTKernel.R02498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB014)))
end NOTTKernel.R02498

namespace NOTTKernel.R02498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,31,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02498
