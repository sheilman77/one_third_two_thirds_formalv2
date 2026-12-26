import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,43,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015128701875,[],[[495659077793800000,4,4,5],[50434092220620000000,32,8,100,997,9970,5],[16809668750000000,1,0],[16809668750000000,1,1],[16809668750000000,1,2],[16809668750000000,1,3],[16809668750000000,1,4],[16809668750000000,1,5],[16809668750000000,1,6],[16809668750000000,1,7],[16809668750000000,1,8]]⟩
def wire : List Int := (([9,7,-48451390344359,24,0,0,0,5058537923935,0,0,1,1,0,5056856957060,0,1,0,1680966875,2,1,0,5056856957060,0,1,0,1680966875,3,2,1,5055175990185,0,2,2,3361933750,1,3361933750,5,2,1,5416015798819,0,1,1,-718317683518,7,3,1,5414334831944] ++ [0,2,5,5042900625,3,-1077476525277,11,3,1,5414334831944,0,1,3,-1077476525277,15,4,1,5773493673703,0,2,11,-1436635367036,7,-1436635367036,21,3,1,96904245373,0,1,5,15957334660338,23,4,1,95223278498,0,2,21,6723867500,7,21276446213784,31,5,1,454382120257,0,2]) ++ ([23,-1795794208795,15,26595557767230,43,4,1,10008404834374,0,1,11,-18376280009720,47,5,1,10367563676133,0,2,43,-1795794208795,15,-22970350012150,63,6,1,5048452122687,0,2,47,31914669320676,31,-27564420014580,79,5,1,5771812706828,0,1,15,8404834375,95,6,1,452701153382,0,2,79,31914669320676] ++ ([31,10085801250,111,6,1,10365882709258,0,2,79,-27564420014580,47,10085801250,127,7,1,5046771155812,0,3,111,37233780874122,95,-32158490017010,63,11766768125,171,5,1,10006723867499,0,1,43,8404834375,175,6,1,10365882709258,0,2,171,-2154953050554,47,10085801250,191,7,1,5046771155812,0,2] ++ [175,37233780874122,63,11766768125,239,7,1,10364201742383,0,2,175,11766768125,111,11766768125,255,8,1,5045090188937,0,3,239,42552892427568,191,13447735000,127,13447735000,511,9,1,0,0,1,255,45405811700433])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,511],24,511,-48451390344359,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5058537923935,0,26722482822073,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,511]⟩] [⟨1,5056856957060,0,26720801855198,[(0, 1680966875)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255,511]⟩]) (HAppend.hAppend [⟨2,5056856957060,0,31677392633135,[(0, 1680966875)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255,511]⟩] (HAppend.hAppend [⟨3,5055175990185,0,31674030699385,[(2, 3361933750),(1, 3361933750)],[3,7,11,15,23,31,43,47,63,79,95,111,127,171,175,191,239,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5416015798819,0,27439119538716,[(1, -718317683518)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5414334831944,0,32751507224662,[(5, 5042900625),(3, -1077476525277)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,5414334831944,0,38429777619867,[(3, -1077476525277)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5773493673703,0,39866412986903,[(11, -1436635367036),(7, -1436635367036)],[15,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,96904245373,0,11481784878378,[(5, 15957334660338)],[21,23,31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,95223278498,0,11475061010878,[(21, 6723867500),(7, 21276446213784)],[23,31,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,454382120257,0,13270855219673,[(23, -1795794208795),(15, 26595557767230)],[31,63,95,127,191,255,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨11,10008404834374,0,75549901315439,[(11, -18376280009720)],[43,47,63,111,127,171,175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,10367563676133,0,77345695524234,[(43, -1795794208795),(15, -22970350012150)],[47,63,111,127,175,191,239,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5048452122687,0,45431026203558,[(47, 31914669320676),(31, -27564420014580)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5771812706828,0,45175438739099,[(15, 8404834375)],[79,95,111,127,239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,452701153382,0,13260769418423,[(79, 31914669320676),(31, 10085801250)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,10365882709258,0,82653040309555,[(79, -27564420014580),(47, 10085801250)],[111,127,239,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5046771155812,0,45419259435433,[(111, 37233780874122),(95, -32158490017010),(63, 11766768125)],[127,255,511]⟩] (List.replicate 43 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,10006723867499,0,80498087259001,[(43, 8404834375)],[171,175,191,239,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,10365882709258,0,82653040309555,[(171, -2154953050554),(47, 10085801250)],[175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,5046771155812,0,45419259435433,[(175, 37233780874122),(63, 11766768125)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨21,10364201742383,0,87958704128001,[(175, 11766768125),(111, 11766768125)],[239,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,5045090188937,0,45405811700433,[(239, 42552892427568),(191, 13447735000),(127, 13447735000)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨23,0,0,0,[(255, 45405811700433)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩
def initial : Sparse.Cells := [(23, 88, 223294229716171),(22, 88, -3772417199921933),(21, 21, -1549296540429127),(20, 25, -1093009615986108),(19, 9, -648707707088473),(18, 2, -135783398288712),(17, 42, -2024622782730626),(16, 12, -900835935471279),(15, 14, -340967420745938),(14, 5, -254399432699726),(13, 16, -779594205054733),(12, 7, -508685003307403),(11, 2, -135800207957462),(10, 9, -246232106860842),(9, 4, -117585261990211),(8, 1, -33210692400664),(7, 5, -254441456871601),(6, 2, -99047647938022),(5, 3, -148210632098399),(4, 1, -49168027061002),(3, 2, -96892694887468),(2, 1, -48449709377484),(1, 1, -48449709377484),(0, 1, -48451390344359)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,51,[]⟩]
def batchB001 : List Choice := [⟨5,106,[]⟩]
def batchB002 : List Choice := [⟨7,31,[]⟩,⟨11,16,[]⟩,⟨15,10,[]⟩]
def batchB005 : List Choice := [⟨21,53,[]⟩,⟨23,19,[]⟩,⟨31,6,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def batchB019 : List Choice := [⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB019)))⟩
end NOTTKernel.R08729

namespace NOTTKernel.R08729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08729

namespace NOTTKernel.R08729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08729

namespace NOTTKernel.R08729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08729

namespace NOTTKernel.R08729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08729

namespace NOTTKernel.R08729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(72057594037927936, 17, 345198733787114116243519473722279882332516025301326241216184560323273322204735776120338260059025215403455375698154965081067953224379764684769751512599469275697227793941952129462182953939911985631521775173922270761398089126435007721585046393604042644186063523516978096894142719587244147265654696810819496454968529559601995709433802174703226392306298913600916231005601743068924450848721263860964022507782626321974410076436966168861674974966302444243464872260935507683646593863909209589752975823067836764786989653889156156355789283125733867423911058984001250274982218252849053333276790704602401469027034555183799934509553367113751)] 8 14361824396348521986406405)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(36028797018963968, 8, 8446242743087419557740311153385738242645494530035055791740358089916888039819913789301278184986080524902736794315716883627090169343383355258995568615595044177171590758343386342831363502548862969387195503807669574573852351335460576097313058911210751941189655)] 1 95),(Sparse.frame 126 [(72057594037927936, 8, 4321247107153775446607889660526798370183809481478137372031939590888289627016275775406799841127564575879756594193329538245390086479549074309306023163612723748408899096374530618507109623198014926340453606202599023018930534654128382934126981804192780773946621880022187015607449041659400988909591)] 2 194591),(Sparse.frame 127 [(72057594037927936, 17, 345198733787114116243519473722279882332516025301326241216184560323273322204735776120338260059025215403455375698154965081067953224379764684769751512599469275697227793941952129462182953939911985631521775173922270761398089126435007721585046393604042644186063523516978096894142719587244147265654696810819496454968529559601995709433802174703226392306298913600916231005601743068924450848721263860964022507782626321974410076436966168861674974966302444243464872260935507683646593863909209589752975823067836764786989653889156156355789283125733867423911058984001250274982218252849053333276790704602401469027034555183799934509553367113751)] 3 398620703)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 106 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 10 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08729

namespace NOTTKernel.R08729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R08729

namespace NOTTKernel.R08729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08729

namespace NOTTKernel.R08729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08729

namespace NOTTKernel.R08729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08729

namespace NOTTKernel.R08729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB019)))
end NOTTKernel.R08729

namespace NOTTKernel.R08729
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,43,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08729
