import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039724999000,[],[[5000000000000000,12,4,6],[5000000000000000000,27,8688],[49656248750000000,1,0],[49656248750000000,1,1],[49656248750000000,1,2],[49656248750000000,1,3],[49656248750000000,1,4],[49656248750000000,1,5],[49656248750000000,1,6],[49656248750000000,1,7]]⟩
def wire : List Int := (([8,6,-36849788504180,24,0,0,0,5039724999000,-30000000000000,0,1,1,0,5034759374125,-30000000000000,1,0,4965624875,2,1,1,5034759374125,0,1,0,4965624875,3,2,1,5029793749250,0,2,2,9931249750,1,9931249750,5,2,1,5029793749250,-30000000000000,1,1,9931249750,7,3,1,5024828124375] ++ [0,2,5,14896874625,3,14896874625,9,2,1,5029793749250,-30000000000000,1,1,9931249750,11,3,1,5024828124375,0,2,9,14896874625,3,14896874625,13,3,1,5024828124375,-30000000000000,2,9,14896874625,5,14896874625,15,4,1,5019862499500,0,3,13,19862499500,11,19862499500,7,19862499500,23,4]) ++ ([1,19862499500,0,1,7,20019862499500,31,5,1,14896874625,0,2,23,24828124375,15,25024828124375,39,4,1,5019862499500,0,1,7,19862499500,47,5,1,5014896874625,0,2,39,24828124375,15,24828124375,55,5,1,14896874625,0,2,39,25024828124375,23,24828124375,63,6,1,9931249750] ++ ([0,3,55,29793749250,47,30029793749250,31,29793749250,73,3,1,10024828124375,-30000000000000,1,9,-14985103125375,75,4,1,10019862499500,0,2,73,19862499500,11,-19980137500500,77,4,1,10019862499500,-30000000000000,2,73,19862499500,13,-19980137500500,79,5,1,10014896874625,0,3,77,24828124375,75,24828124375,15,-24975171875625] ++ [95,6,1,5009931249750,0,2,79,30029793749250,31,-29970206250750,111,6,1,10009931249750,0,2,79,29793749250,47,-29970206250750,127,7,1,5004965624875,0,3,111,35034759374125,95,34759374125,63,-34965240625875,255,8,1,0,0,1,127,40039724999000])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,255],24,255,-36849788504180,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5039724999000,-30000000000000,25178762495500,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,255]⟩] [⟨1,5034759374125,-30000000000000,25173796870625,[(0, 4965624875)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,5034759374125,0,25173796870625,[(0, 4965624875)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,5029793749250,0,25163865620875,[(2, 9931249750),(1, 9931249750)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5029793749250,-30000000000000,25163865620875,[(1, 9931249750)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5024828124375,0,25148968746250,[(5, 14896874625),(3, 14896874625)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5029793749250,-30000000000000,30163865620875,[(1, 9931249750)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5024828124375,0,30148968746250,[(9, 14896874625),(3, 14896874625)],[11,15,31,47,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,5024828124375,-30000000000000,30148968746250,[(9, 14896874625),(5, 14896874625)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5019862499500,0,30129106246750,[(13, 19862499500),(11, 19862499500),(7, 19862499500)],[15,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,19862499500,0,5129106246750,[(7, 20019862499500)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,14896874625,0,5104278122375,[(23, 24828124375),(15, 25024828124375)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,5019862499500,0,30129106246750,[(7, 19862499500)],[39,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5014896874625,0,35104278122375,[(39, 24828124375),(15, 24828124375)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,14896874625,0,5104278122375,[(39, 25024828124375),(23, 24828124375)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,9931249750,0,5074484373125,[(55, 29793749250),(47, 30029793749250),(31, 29793749250)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨16,10024828124375,-30000000000000,70148968746250,[(9, -14985103125375)],[73,75,77,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,10019862499500,0,70129106246750,[(73, 19862499500),(11, -19980137500500)],[75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,10019862499500,-30000000000000,70129106246750,[(73, 19862499500),(13, -19980137500500)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,10014896874625,0,70104278122375,[(77, 24828124375),(75, 24828124375),(15, -24975171875625)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,5009931249750,0,40074484373125,[(79, 30029793749250),(31, -29970206250750)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,10009931249750,0,75074484373125,[(79, 29793749250),(47, -29970206250750)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,5004965624875,0,40039724999000,[(111, 35034759374125),(95, 34759374125),(63, -34965240625875)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(127, 40039724999000)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127]⟩
def initial : Sparse.Cells := [(23, 80, 311317919305600),(22, 80, -2891860080614400),(21, 26, -1615383269926930),(20, 26, -905383269926930),(19, 15, -881629561965825),(18, 3, -255400396766290),(17, 4, -222200529021720),(16, 1, -81819994754930),(15, 28, -303874290690540),(14, 6, -85651824786330),(13, 11, -404528345441605),(12, 3, -110400396766290),(11, 11, -144528345441605),(10, 3, -50400396766290),(9, 8, -294401058043440),(8, 2, -133639989509860),(7, 3, -110459984264790),(6, 1, -66834891629555),(5, 3, -110459984264790),(4, 1, -66834891629555),(3, 2, -73669783259110),(2, 1, -36844822879305),(1, 1, -66844822879305),(0, 1, -66849788504180)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,84,[]⟩]
def batchB001 : List Choice := [⟨3,63,[]⟩]
def batchB002 : List Choice := [⟨5,159,[]⟩]
def batchB003 : List Choice := [⟨7,46,[]⟩]
def batchB004 : List Choice := [⟨9,69,[]⟩,⟨11,7,[]⟩]
def batchB006 : List Choice := [⟨13,21,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,2,[]⟩,⟨75,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R05688

namespace NOTTKernel.R05688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05688

namespace NOTTKernel.R05688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05688

namespace NOTTKernel.R05688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05688

namespace NOTTKernel.R05688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05688

namespace NOTTKernel.R05688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05688

namespace NOTTKernel.R05688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 16, 21353847564399191083480312906158481402982566281434088199632730501060351209079909310539973802192148031048001946186631280820403392404638815449162245686771996661223824406242203680311530344617232329189196008135345176464273506579378313406304186844773186166902549053584747000565457353668312492255450655285497945881750672722102926119984718555910927762084005111060319561615077736082122425510311265289123730437025512388897589701231368652231807295096177376500306631129475517338817674795586530222794107900267724637793435820913637434698826887189897849196769123251903192514588706954609191354391)] 11 99991662549483479248946882213328901)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(18014398509481984, 7, 861821996438730748685468814516980413638723479920443434633839553466654144494909480270355214626509479896033476830259904101154488074378520809243691441750073178000762496167877177621365201869898748858373790467236583858199)] 3 264353823),(Sparse.frame 125 [(36028797018963968, 7, 4138857291845902783718247473543377607947674575450551084875934248018718521112455085908978478169276907414355953441216904408758669702035673797431279433778620670525684687742549032594540359708829537888247033591594726566012469216514347515636619299388653591)] 3 264353823),(Sparse.frame 126 [(72057594037927936, 13, 12402079407435127232832797050765367944902508161344006077305921840825275662530090002961435315505275440893327047036305417423309801659186057238464489252251721392427053469709419030303040689152469955291584612889743853873088739275966979261963736043000941319817418786042600033481677097732933264755452799848243576921677593830279602732221709706721202858978606682177727918369680283868665273144333502785075950554825262821759057134575408187218165410910564700450181586722338831358746482196503)] 5 1108780364412959),(Sparse.frame 127 [(36028797018963968, 16, 21353847564399191083480312906158481402982566281434088199632730501060351209079909310539973802192148031048001946186631280820403392404638815449162245686771996661223824406242203680311530344617232329189196008135345176464273506579378313406304186844773186166902549053584747000565457353668312492255450655285497945881750672722102926119984718555910927762084005111060319561615077736082122425510311265289123730437025512388897589701231368652231807295096177376500306631129475517338817674795586530222794107900267724637793435820913637434698826887189897849196769123251903192514588706954609191354391)] 9 23839870107050771534191818765)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 159 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 63 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05688

namespace NOTTKernel.R05688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R05688

namespace NOTTKernel.R05688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05688

namespace NOTTKernel.R05688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05688

namespace NOTTKernel.R05688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05688

namespace NOTTKernel.R05688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB006)))
end NOTTKernel.R05688

namespace NOTTKernel.R05688
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05688
