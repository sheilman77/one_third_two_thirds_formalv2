import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,13,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038023672423,[],[[201675070048100000,4,1,2],[27883579381920000,7,4,5],[259744568066300000,4,5,6],[95456128764000000000,5,3,6],[2501989551899000000,27,8688],[47529590530000000,1,0],[47529590530000000,1,1],[47529590530000000,1,2],[47529590530000000,1,3],[47529590530000000,1,4],[47529590530000000,1,5],[47529590530000000,1,6],[47529590530000000,1,7]]⟩
def wire : List Int := (([8,6,-19236701537606,26,0,0,0,2686832675315,-15011937311394,0,1,1,0,2924355296022,-15011937311394,1,0,-237522620707,2,1,1,518509564786,0,1,0,2168323110529,3,2,1,756032185493,0,2,2,-475045241414,1,4336646221058,5,2,1,5671673997545,-15011937311394,1,1,-5494637403046,7,3,1,3503350887016] ++ ([0,2,5,6504969331587,3,-8241956104569,9,2,1,2728690079441,-15011937311394,1,1,391330433162,11,3,1,560366968912,0,2,9,6504969331587,3,586995649743,13,3,1,5665102826517,-15011937311394,2,9,-8809238241228,5,19713513084,15,4,1,3496779715988,0,3,13,8673292442116,11,-11745650988304,7,26284684112,23,4] ++ [1,17193624234,0,1,7,13944629051128,31,5,1,10622453206,0,2,23,32855855140,15,17430786313910,37,3,1,5668739250469,-15011937311394,1,5,8804241228,39,4,1,3500416139940,0,2,37,8673292442116,7,11738988304,45,4,1,5662168079441,-15011937311394,2,37,26284684112,13,11738988304,47,5,1,3493844968912])) ++ ([0,3,45,10841615552645,39,32855855140,15,14673735380,55,5,1,14258877158,0,2,39,17430786313910,23,14673735380,63,6,1,7687706130,0,3,55,39427026168,47,20916943576692,31,17608482456,77,4,1,8164157631339,-15011937311394,1,13,-9996219219288,79,5,1,5995834520810,0,2,77,10841615552645,15,-12495274024110] ++ ([95,6,1,2509677258028,0,2,79,20916943576692,31,-14994328828932,109,5,1,8161222884263,-15011937311394,2,77,14673735380,45,-12495274024110,111,6,1,5992899773734,0,3,109,13009938663174,79,17608482456,47,-14994328828932,127,7,1,2506742510952,0,3,111,24403100839474,95,20543229532,63,-17493383633754,223,7,1,2934747076] ++ [0,1,95,17547197576664,255,8,1,0,0,2,223,23477976608,127,20053940087616])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,223,255],26,255,-19236701537606,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2686832675315,-15011937311394,10005153395154,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,223,255]⟩] (HAppend.hAppend [⟨1,2924355296022,-15011937311394,12648521747097,[(0, -237522620707)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,223,255]⟩] [⟨2,518509564786,0,7836830284625,[(0, 2168323110529)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend [⟨3,756032185493,0,8311875526039,[(2, -475045241414),(1, 4336646221058)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5671673997545,-15011937311394,23058800962195,[(1, -5494637403046)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3503350887016,0,16553831630608,[(5, 6504969331587),(3, -8241956104569)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2728690079441,-15011937311394,14766451381533,[(1, 391330433162)],[9,11,13,15,31,45,47,63,77,79,95,109,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,560366968912,0,8261482049946,[(9, 6504969331587),(3, 586995649743)],[11,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5665102826517,-15011937311394,28680425480366,[(9, -8809238241228),(5, 19713513084)],[13,15,31,45,47,63,77,79,95,109,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3496779715988,0,20007133038250,[(13, 8673292442116),(11, -11745650988304),(7, 26284684112)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,17193624234,0,2609202579480,[(7, 13944629051128)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,10622453206,0,2576346724340,[(23, 32855855140),(15, 17430786313910)],[31,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,5668739250469,-15011937311394,28704062236056,[(5, 8804241228)],[37,39,45,47,55,63,109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3500416139940,0,20030769793940,[(37, 8673292442116),(7, 11738988304)],[39,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,5662168079441,-15011937311394,34319115583199,[(37, 26284684112),(13, 11738988304)],[45,47,63,109,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,3493844968912,0,23477500030554,[(45, 10841615552645),(39, 32855855140),(15, 14673735380)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,14258877158,0,2599983480030,[(39, 17430786313910),(23, 14673735380)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,7687706130,0,2560556453862,[(55, 39427026168),(47, 20916943576692),(31, 17608482456)],[63,127,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨18,8164157631339,-15011937311394,49329234682609,[(13, -9996219219288)],[77,79,95,109,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5995834520810,0,38487619129964,[(77, 10841615552645),(15, -12495274024110)],[79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2509677258028,0,17570675553272,[(79, 20916943576692),(31, -14994328828932)],[95,127,223,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨21,8161222884263,-15011937311394,57466979590264,[(77, 14673735380),(45, -12495274024110)],[109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,5992899773734,0,44457040927090,[(109, 13009938663174),(79, 17608482456),(47, -14994328828932)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,2506742510952,0,20053940087616,[(111, 24403100839474),(95, 20543229532),(63, -17493383633754)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,2934747076,0,23477976608,[(95, 17547197576664)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 23477976608),(127, 20053940087616)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,223]⟩
def initial : Sparse.Cells := [(25, 105, 395069335390630),(24, 21, 10627157828264),(23, 84, -1300581827306146),(22, 30, -992434939808480),(21, 5, -263101454285835),(20, 21, -357863991281680),(19, 10, -333479214328298),(18, 2, -102857593076018),(17, 33, -105525669306496),(16, 7, -39908106387251),(15, 15, -311224803457767),(14, 3, -122787386608247),(13, 4, -83880353957759),(12, 1, -39971994631525),(11, 11, -68616595602050),(10, 3, -25794918891272),(9, 8, -182366534787478),(8, 2, -82865154637442),(7, 3, -44084934699824),(6, 1, -34094831036545),(5, 3, -67628806044656),(4, 1, -39980798872753),(3, 2, -32681001605746),(2, 1, -17068378427077),(1, 1, -34486161469707),(0, 1, -34248638849000)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,108,[]⟩]
def batchB001 : List Choice := [⟨3,63,[]⟩]
def batchB002 : List Choice := [⟨5,71,[]⟩,⟨7,22,[]⟩]
def batchB004 : List Choice := [⟨9,31,[]⟩,⟨11,5,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨45,1,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩]
def batchB015 : List Choice := [⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB015)))⟩
end NOTTKernel.R05524

namespace NOTTKernel.R05524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05524

namespace NOTTKernel.R05524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05524

namespace NOTTKernel.R05524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05524

namespace NOTTKernel.R05524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 17, 1769644435826626370459865925234156111414593587066859555688093389722482216260492170960740013573416991705771389768893562067875401472526396387690360988121363893254209193312223138924506980575548257049018386094960456977283051767476715805373010345496766096923920889451733039172833543636342725245064596322396170303207031072543583254682735832698329779109160632979171437877191279737800122543929867739907879994989569795187152584771211421870837711033500605510517742329251736033156984699210630555788353118820711981255108836397641437809881761031375943743396050049832969617392180226614142545173271976706396559583811735577)] 11 81813550465121074656927472544651266)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 4, 169666485363771059533265422670211219856432017647402927759435002135186326488808862124798425653955260360628194379622796557892433764732953)] 2 129079),(Sparse.frame 126 [(18014398509481984, 8, 653997431032116589540452198855666897768173487352740352220208715025967765969747659759981440505956484327332964554297602054954705599337196160956162580117730765710775828877962336098516973289322653467228400709270248553349511193755086601780549828654212933874642760346488117815375627894809)] 1 63),(Sparse.frame 127 [(18014398509481984, 17, 1769644435826626370459865925234156111414593587066859555688093389722482216260492170960740013573416991705771389768893562067875401472526396387690360988121363893254209193312223138924506980575548257049018386094960456977283051767476715805373010345496766096923920889451733039172833543636342725245064596322396170303207031072543583254682735832698329779109160632979171437877191279737800122543929867739907879994989569795187152584771211421870837711033500605510517742329251736033156984699210630555788353118820711981255108836397641437809881761031375943743396050049832969617392180226614142545173271976706396559583811735577)] 5 1108780364412959)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 108 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 12 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05524

namespace NOTTKernel.R05524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05524

namespace NOTTKernel.R05524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05524

namespace NOTTKernel.R05524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05524

namespace NOTTKernel.R05524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05524

namespace NOTTKernel.R05524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05524

namespace NOTTKernel.R05524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB015)))
end NOTTKernel.R05524

namespace NOTTKernel.R05524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,13,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05524
