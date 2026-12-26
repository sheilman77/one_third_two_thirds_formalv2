import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,23,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003383357624,[],[[142947604759200000,0,1,2],[518062872085600000,0,2,3],[278142523106000000,0,5,6],[30423500024600000,4,1,2],[304235000246000000,27,8688],[4229197030000000,1,0],[4229197030000000,1,1],[4229197030000000,1,2],[4229197030000000,1,3],[4229197030000000,1,4],[4229197030000000,1,5],[4229197030000000,1,6],[4229197030000000,1,7]]⟩
def wire : List Int := (([8,6,-5678656737058,19,0,0,0,329766665886,-1825410001476,0,1,1,0,351492054201,-1825410001476,1,0,-21725388315,2,1,1,2960437920,0,1,0,326806227966,3,2,1,24685826235,0,2,2,-43450776630,1,653612455932,5,2,1,633155826727,-1825410001476,1,1,866148502540,7,3,1,306349598761] ++ [0,2,5,980418683898,3,-844991317578,9,2,1,351069134498,-1825410001476,1,1,5181474560262,11,3,1,24262906532,0,2,9,980418683898,3,5181897479965,13,3,1,632732907024,-1825410001476,2,9,584484730014,5,1268759109,15,4,1,305926679058,0,3,13,1307224911864,11,-1126655090104,7,1691678812,23,4]) ++ ([1,305926679058,0,1,7,1691678812,31,5,1,305503759355,0,2,23,2114598515,15,2114598515,45,4,1,632309987321,-1825410001476,1,13,1691678812,47,5,1,305503759355,0,2,45,1634031139830,15,2114598515,63,6,1,305080839652,0,2,47,2537518218,31,2537518218,87,5,1,305503759355] ++ [0,1,23,2783539829575,95,6,1,305080839652,0,2,87,2537518218,31,2783962749278,127,7,1,304657919949,0,2,95,2960437921,63,2960437921,255,8,1,0,0,1,127,2437263359592]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,255],19,255,-5678656737058,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,329766665886,-1825410001476,1884931726816,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,255]⟩] [⟨1,351492054201,-1825410001476,2255188731412,[(0, -21725388315)],[1,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,255]⟩]) (HAppend.hAppend [⟨2,2960437920,0,1558125498850,[(0, 326806227966)],[2,3,7,11,15,23,31,47,63,87,95,127,255]⟩] [⟨3,24685826235,0,1601576275480,[(2, -43450776630),(1, 653612455932)],[3,7,11,15,23,31,47,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,633155826727,-1825410001476,3426986276956,[(1, 866148502540)],[5,7,13,15,23,31,45,47,63,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,306349598761,0,2446567593058,[(5, 980418683898),(3, -844991317578)],[7,15,23,31,47,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,351069134498,-1825410001476,2298639508040,[(1, 5181474560262)],[9,11,13,15,31,45,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,24262906532,0,1318220824142,[(9, 980418683898),(3, 5181897479965)],[11,15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,632732907024,-1825410001476,3752100826110,[(9, 584484730014),(5, 1268759109)],[13,15,31,45,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,305926679058,0,2444875914246,[(13, 1307224911864),(11, -1126655090104),(7, 1691678812)],[15,31,47,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,305926679058,0,2444875914246,[(7, 1691678812)],[23,31,63,87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,305503759355,0,2442761315731,[(23, 2114598515),(15, 2114598515)],[31,63,95,127,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,632309987321,-1825410001476,4076792455561,[(13, 1691678812)],[45,47,63,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,305503759355,0,2442761315731,[(45, 1634031139830),(15, 2114598515)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,305080839652,0,2440223797513,[(47, 2537518218),(31, 2537518218)],[63,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,305503759355,0,2442761315731,[(23, 2783539829575)],[87,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,305080839652,0,2440223797513,[(87, 2537518218),(31, 2783962749278)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,304657919949,0,2437263359592,[(95, 2960437921),(63, 2960437921)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(127, 2437263359592)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127]⟩
def initial : Sparse.Cells := [(18, 35, 11676673952422),(17, 35, -73627543633298),(16, 14, -14086965631203),(15, 3, -7630174004093),(14, 21, -59644193329330),(13, 10, -22609486788086),(12, 2, -8414824344149),(11, 11, -37087994423822),(10, 3, -15980793492818),(9, 8, -21130461514669),(8, 2, -8418207701773),(7, 3, 383235123554),(6, 1, -2344317566587),(5, 3, -15985868529254),(4, 1, -6659643624309),(3, 2, -10442070955163),(2, 1, -5351850509092),(1, 1, -7525792126849),(0, 1, -7504066738534)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,120,[]⟩]
def batchB001 : List Choice := [⟨3,51,[]⟩]
def batchB002 : List Choice := [⟨5,45,[]⟩,⟨7,19,[]⟩,⟨9,0,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def batchB015 : List Choice := [⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB015))⟩
end NOTTKernel.R06322

namespace NOTTKernel.R06322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06322

namespace NOTTKernel.R06322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06322

namespace NOTTKernel.R06322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06322

namespace NOTTKernel.R06322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 13, 2312478097750503574378419260540494768184997472645994237857946981506549261187258585837017518560056012734579470481081115769092868382005316744501621405297856693870728301466548907425136606138916310109803571966308165594682993943810546304046122638159006596621369663195813434106453867737920636669878545060321127452075281273776458939598943105751986443262144014723940705469595656411879492298711413963506102552425924383068813235522781334876178)] 10 55162305770274139131831381923842)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 7, 21232219226137581611984734984487852223957697637904753257195775650388408823806124139256404856238224815195901257423839525375616999087164520387608070640337824562409292355338730619399036602197677617336138157804198803010539372842285951635474)] 1 63),(Sparse.frame 126 [(2251799813685248, 10, 23810246050182486973548192894903653575167175430363405323043873228299528066075403942356787965523489138502752336214738831640394152921173644021081271795178776802033597674127131917827964739885443008385625556143980547200303111640901368113045279648091236255306971479530588323283442581355135213088091085228666087883781218918567727748468351246354)] 4 541363075095),(Sparse.frame 127 [(1125899906842624, 13, 2312478097750503574378419260540494768184997472645994237857946981506549261187258585837017518560056012734579470481081115769092868382005316744501621405297856693870728301466548907425136606138916310109803571966308165594682993943810546304046122638159006596621369663195813434106453867737920636669878545060321127452075281273776458939598943105751986443262144014723940705469595656411879492298711413963506102552425924383068813235522781334876178)] 7 6421737578962247251979)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 120 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 24 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06322

namespace NOTTKernel.R06322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06322

namespace NOTTKernel.R06322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06322

namespace NOTTKernel.R06322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06322

namespace NOTTKernel.R06322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06322

namespace NOTTKernel.R06322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB015))
end NOTTKernel.R06322

namespace NOTTKernel.R06322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,23,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06322
