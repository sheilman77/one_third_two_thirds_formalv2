import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,13,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056762658655,[],[[320618472740300000,4,1,2],[33969076362980000,7,4,5],[125881229331000000000,5,5,7],[3271026406967000000,27,8688],[70953323320000000,1,0],[70953323320000000,1,1],[70953323320000000,1,2],[70953323320000000,1,3],[70953323320000000,1,4],[70953323320000000,1,5],[70953323320000000,1,6],[70953323320000000,1,7]]⟩
def wire : List Int := (([8,6,-26372741593991,25,0,0,0,3561199313775,-19626158441802,0,1,1,0,3787514229598,-19626158441802,1,0,-226314915823,2,1,1,114509005886,0,1,0,3446690307889,3,2,1,340823921709,0,2,2,-452629831646,1,6893380615778,5,2,1,7723375998848,-19626158441802,1,1,-7871723538500,7,3,1,4276685690959] ++ ([0,2,5,10340070923667,3,-11807585307750,9,2,1,3780418897266,-19626158441802,1,1,14190664664,11,3,1,333728589377,0,2,9,10340070923667,3,21285996996,13,3,1,7716280666516,-19626158441802,2,9,-11807585307750,5,21285996996,15,4,1,4269590358627,0,3,13,13786761231556,11,-15743447077000,7,28381329328,23,4] ++ [1,28381329328,0,1,7,16993217446524,31,5,1,21285996996,0,2,23,35476661660,15,21241521808155,37,3,1,10861425844152,-19626158441802,1,5,-9414149535912,39,4,1,7414735536263,0,2,37,13786761231556,7,-12552199381216,45,4,1,10854330511820,-19626158441802,2,37,28381329328,13,-12552199381216,47,5,1,7407640203931])) ++ ([0,3,45,17233451539445,39,35476661660,15,-15690249226520,55,5,1,3166431174632,0,2,39,21241521808155,23,-15690249226520,63,6,1,3159335842300,0,3,55,42571993992,47,25489826169786,31,-18828299071824,77,4,1,7709185334184,-19626158441802,1,13,28381329328,79,5,1,4262495026295,0,2,77,17233451539445,15,35476661660] ++ ([95,6,1,14190664664,0,2,79,25489826169786,31,42571993992,109,5,1,10847235179488,-19626158441802,2,77,-15690249226520,45,35476661660,111,6,1,7400544871599,0,3,109,20680141847334,79,-18828299071824,47,42571993992,127,7,1,3152240509968,0,3,111,29738130531417,95,-21966348917128,63,49667326324,255,8,1,0] ++ [0,1,127,25217924079744])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,255],25,255,-26372741593991,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3561199313775,-19626158441802,11509316433285,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,255]⟩] [⟨1,3787514229598,-19626158441802,15408636572820,[(0, -226314915823)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,255]⟩]) (HAppend.hAppend [⟨2,114509005886,0,8062626125396,[(0, 3446690307889)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,340823921709,0,8515255957042,[(2, -452629831646),(1, 6893380615778)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7723375998848,-19626158441802,30662912188459,[(1, -7871723538500)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4276685690959,0,20322841264792,[(5, 10340070923667),(3, -11807585307750)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3780418897266,-19626158441802,19132292811430,[(1, 14190664664)],[9,11,13,15,31,45,47,63,77,79,95,109,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,333728589377,0,8792221887763,[(9, 10340070923667),(3, 21285996996)],[11,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,7716280666516,-19626158441802,38322430196319,[(9, -11807585307750),(5, 21285996996)],[13,15,31,45,47,63,77,79,95,109,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4269590358627,0,24535668964763,[(13, 13786761231556),(11, -15743447077000),(7, 28381329328)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,28381329328,0,3329623818268,[(7, 16993217446524)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,21285996996,0,3294147156608,[(23, 35476661660),(15, 21241521808155)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,10861425844152,-19626158441802,60338446439771,[(5, -9414149535912)],[37,39,45,47,55,63,109,111,127,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,7414735536263,0,46551685208215,[(37, 13786761231556),(7, -12552199381216)],[39,47,55,63,111,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,10854330511820,-19626158441802,67990869115299,[(37, 28381329328),(13, -12552199381216)],[45,47,63,109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,7407640203931,0,50757417575854,[(45, 17233451539445),(39, 35476661660),(15, -15690249226520)],[47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3166431174632,0,25310163400060,[(39, 21241521808155),(23, -15690249226520)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,3159335842300,0,25267591406068,[(55, 42571993992),(47, 25489826169786),(31, -18828299071824)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,7709185334184,-19626158441802,45974852871847,[(13, 28381329328)],[77,79,95,109,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,4262495026295,0,28741401332402,[(77, 17233451539445),(15, 35476661660)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,14190664664,0,3251575162616,[(79, 25489826169786),(31, 42571993992)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨21,10847235179488,-19626158441802,75636196458495,[(77, -15690249226520),(45, 35476661660)],[109,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,7400544871599,0,54956054611161,[(109, 20680141847334),(79, -18828299071824),(47, 42571993992)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,3152240509968,0,25217924079744,[(111, 29738130531417),(95, -21966348917128),(63, 49667326324)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(127, 25217924079744)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127]⟩
def initial : Sparse.Cells := [(24, 84, 472039032225050),(23, 84, -1646266590473446),(22, 30, -1227268812347890),(21, 5, -343992935444180),(20, 21, -137540765854415),(19, 10, -280564902848720),(18, 2, -112037499429166),(17, 33, -713946622722655),(16, 7, -160540248107548),(15, 15, -616598064692310),(14, 3, -200681367546954),(13, 4, -158585003248249),(12, 1, -63511088026028),(11, 11, -112342416637467),(10, 3, -39850584412359),(9, 8, -242530436675328),(8, 2, -112094262087822),(7, 3, -59286579939275),(6, 1, -46211024286952),(5, 3, -90830236751931),(4, 1, -54096938490116),(3, 2, -43084357011784),(2, 1, -22926051286102),(1, 1, -46225214951616),(0, 1, -45998900035793)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,172,[]⟩]
def batchB001 : List Choice := [⟨3,73,[]⟩]
def batchB002 : List Choice := [⟨5,49,[]⟩,⟨7,30,[]⟩]
def batchB004 : List Choice := [⟨9,46,[]⟩,⟨11,12,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩]
def batchB011 : List Choice := [⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB011)))⟩
end NOTTKernel.R05527

namespace NOTTKernel.R05527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05527

namespace NOTTKernel.R05527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05527

namespace NOTTKernel.R05527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05527

namespace NOTTKernel.R05527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 16, 3670089225901119435532134035221707982558273240328608956310711955555948292421327021847772235429275152170222161478933871283957809753425612194832365393344945526160414126616053569329521138344536207761309060437361976557817241340325679975373706578616656621069381470708648475386204328525409205725441961078668260750900942703128197054583944791787167092099275381088248599035684646532869312616304105297295550105742546571812364008296521730651496891640169356939488275601441585751774245343660286781571582955133681668324598139356022339966799021147938954607086566274192240062766883258392)] 9 29413016363721667440684308482)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(72057594037927936, 13, 7916658176220549464848521492465411178458767651873014232673900089816071459278264301392457307841201108036582006284115856469254015590000808603142450187267751861677137643437179202067741266836427819312763062998350989023239179088065082702360463810305798407391403942048604723569315438704592790533752568143480258320413221343308841304292881816261281657917579378845813408357538787303013981975790117226548398974257505159260065738490445858896029771390046931855068476899067497929782105026584)] 4 266384472071),(Sparse.frame 126 [(36028797018963968, 15, 132884304702490252275899081030777944970966199569521944573369401927507674830749060382648228751712480307705545228991547906606630773802245341923166141601253454933644072044204055651161559909898872495483860790704340739066104552267556987190649913903162217581569749844504437183612145945850612992567171258352885001444281527177184461240150016488954708223198039066406583160082659117656574956383096172978489871000313700858352111230028169533969353622471833029271077397775144130124896685169844600653024018357869638046540354751953237403461474591543947227160)] 6 3424125765883557899),(Sparse.frame 127 [(18014398509481984, 16, 3670089225901119435532134035221707982558273240328608956310711955555948292421327021847772235429275152170222161478933871283957809753425612194832365393344945526160414126616053569329521138344536207761309060437361976557817241340325679975373706578616656621069381470708648475386204328525409205725441961078668260750900942703128197054583944791787167092099275381088248599035684646532869312616304105297295550105742546571812364008296521730651496891640169356939488275601441585751774245343660286781571582955133681668324598139356022339966799021147938954607086566274192240062766883258392)] 7 7012609568529526577159)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 172 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 76 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05527

namespace NOTTKernel.R05527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05527

namespace NOTTKernel.R05527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05527

namespace NOTTKernel.R05527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05527

namespace NOTTKernel.R05527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05527

namespace NOTTKernel.R05527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05527

namespace NOTTKernel.R05527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB011)))
end NOTTKernel.R05527

namespace NOTTKernel.R05527
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,13,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05527
