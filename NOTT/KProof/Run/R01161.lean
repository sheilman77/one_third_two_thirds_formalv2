import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,95],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002211956120,[],[[571646515967100000,0,1,2],[249495686207400000,0,3,4],[148086538991500000,0,5,6],[15385629417000000000,25,7,20,173],[2764945150000000,1,0],[2764945150000000,1,1],[2764945150000000,1,2],[2764945150000000,1,3],[2764945150000000,1,4],[2764945150000000,1,5],[2764945150000000,1,6],[2764945150000000,1,7]]⟩
def wire : List Int := (([8,4,-5908992271278,22,0,0,0,309924544460,0,0,1,1,1,309648049945,0,1,0,276494515,2,1,1,309648049945,0,1,0,276494515,3,2,1,309371555430,0,2,2,552989030,1,552989030,5,2,1,309371555430,0,1,1,5717018148701,7,3,1,309095060915] ++ [0,2,5,829483545,3,829483545,9,2,1,309371555430,0,1,1,552989030,11,3,1,309095060915,0,2,9,829483545,3,829483545,13,3,1,309095060915,0,2,9,5717294643216,5,829483545,15,4,1,308818566400,0,3,13,1105978060,11,1105978060,7,1105978060,23,4]) ++ ([1,308818566400,0,1,7,2496062840134,31,5,1,308542071885,0,2,23,1382472575,15,1382472575,39,4,1,308818566400,0,1,7,1105978060,47,5,1,308542071885,0,2,39,1382472575,15,1382472575,55,5,1,308542071885,0,2,39,2496339334649,23,1382472575,63,6,1,308265577370] ++ ([0,3,55,1658967090,47,1658967090,31,1658967090,87,5,1,308542071885,0,1,23,1482247862490,95,6,1,308265577370,0,2,87,1658967090,31,1482524357005,119,6,1,308265577370,0,2,87,1658967090,55,1658967090,127,7,1,307989082855,0,3,119,1935461605,95,1935461605,63,1935461605] ++ [223,7,1,276494515,0,1,95,2155923579985,255,8,1,0,0,2,223,2211956120,127,2463912662840])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,223,255],22,255,-5908992271278,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,309924544460,0,2471654509260,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] [⟨1,309648049945,0,2471378014745,[(0, 276494515)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend [⟨2,309648049945,0,2471378014745,[(0, 276494515)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend [⟨3,309371555430,0,2470825025715,[(2, 552989030),(1, 552989030)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,309371555430,0,2470825025715,[(1, 5717018148701)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,309095060915,0,2469995542170,[(5, 829483545),(3, 829483545)],[7,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,309371555430,0,2470825025715,[(1, 552989030)],[9,11,13,15,31,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,309095060915,0,2469995542170,[(9, 829483545),(3, 829483545)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,309095060915,0,2469995542170,[(9, 5717294643216),(5, 829483545)],[13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,308818566400,0,2468889564110,[(13, 1105978060),(11, 1105978060),(7, 1105978060)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,308818566400,0,2468889564110,[(7, 2496062840134)],[23,31,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,308542071885,0,2467507091535,[(23, 1382472575),(15, 1382472575)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,308818566400,0,2468889564110,[(7, 1105978060)],[39,47,55,63,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,308542071885,0,2467507091535,[(39, 1382472575),(15, 1382472575)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,308542071885,0,2467507091535,[(39, 2496339334649),(23, 1382472575)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,308265577370,0,2465848124445,[(55, 1658967090),(47, 1658967090),(31, 1658967090)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,308542071885,0,2159794503195,[(23, 1482247862490)],[87,95,119,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,308265577370,0,2158135536105,[(87, 1658967090),(31, 1482524357005)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,308265577370,0,2465848124445,[(87, 1658967090),(55, 1658967090)],[119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,307989082855,0,2463912662840,[(119, 1935461605),(95, 1935461605),(63, 1935461605)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,276494515,0,2211956120,[(95, 2155923579985)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 2211956120),(127, 2463912662840)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,223]⟩
def initial : Sparse.Cells := [(21, 65, 24499300854088),(20, 14, 11822510138917),(19, 51, -113013722475349),(18, 9, -9082069570743),(17, 14, -18360419980873),(16, 3, -70602645021),(15, 28, -85669941465588),(14, 6, -9026397629532),(13, 11, -42087432750399),(12, 3, -12002216818713),(11, 11, -34602562164177),(10, 3, -4517346232491),(9, 8, -30100423130011),(8, 2, -381736289034),(7, 3, -17721999912564),(6, 1, -5908162787733),(5, 3, -12005534752893),(4, 1, -191697628062),(3, 2, -11816325575466),(2, 1, -5908715776763),(1, 1, -5908715776763),(0, 1, -5908992271278)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,80,[]⟩]
def hB001P00000_2 : List Nat := [125]
def batchB001 : List Choice := [⟨2,169,(HAppend.hAppend [] hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,76,[]⟩,⟨5,6,[]⟩]
def batchB004 : List Choice := [⟨7,16,[]⟩,⟨9,23,[]⟩,⟨11,28,[24]⟩,⟨13,5,[]⟩,⟨15,8,[]⟩,⟨23,2,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩]
def batchB012 : List Choice := [⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB012)))⟩
end NOTTKernel.R01161

namespace NOTTKernel.R01161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01161

namespace NOTTKernel.R01161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01161

namespace NOTTKernel.R01161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01161

namespace NOTTKernel.R01161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01161

namespace NOTTKernel.R01161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 944577525460232131209024893838973177771593718048249357634829031627127243450139423505045458639988021269863370060759151675376558578970884214291948772642678908644816827689570586916191121661145652823038478724348831952874688299952145949719653016108451695437604812921544457598178215901754293975864981073584764856794516092146703578437212998240299551035621078506100827625737800923654856527185090722732425268501212803293813924819208079471675795265120212581236975392564730929584743551329135487424990141227445287422582238221024153266436676296672862573925842410523430876929609006327754773)] 11 81813550465121074656927472544651266)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 16, 32379033298956813374891226243625741926311018264144448186833929885539140960840425480462935275243916816805392245220527985402680594886341916108567819409126573194795195019732972979234236487702581131375264319566592179572854009926310092681499339589939811235263564965936229941772008047458401379150441851221240331085181760732912309113029153630805294123168300267622702619250892499674768712819281730260598188583617732757278139249344450911333156539107491008152174554643452777964862130397897979444063996534841601992111419501155079452674659126348815898606121766933)] 8 9524350807201242383677451),(Sparse.frame 127 [(2251799813685248, 17, 944577525460232131209024893838973177771593718048249357634829031627127243450139423505045458639988021269863370060759151675376558578970884214291948772642678908644816827689570586916191121661145652823038478724348831952874688299952145949719653016108451695437604812921544457598178215901754293975864981073584764856794516092146703578437212998240299551035621078506100827625737800923654856527185090722732425268501212803293813924819208079471675795265120212581236975392564730929584743551329135487424990141227445287422582238221024153266436676296672862573925842410523430876929609006327754773)] 9 19505870453148144401771419655)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 169 :=
  Sparse.segment view sB001P00000_1 96 hB001P00000_2 [] 73 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01161

namespace NOTTKernel.R01161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01161

namespace NOTTKernel.R01161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01161

namespace NOTTKernel.R01161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01161

namespace NOTTKernel.R01161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01161

namespace NOTTKernel.R01161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB012)))
end NOTTKernel.R01161

namespace NOTTKernel.R01161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,95],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01161
