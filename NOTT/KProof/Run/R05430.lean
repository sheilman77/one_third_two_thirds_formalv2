import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,127,95,895],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012892264428,[],[[19677960618110000,7,4,5],[27772085243800000,4,7,8],[38772415428750000,7,8,9],[22466889382880000000,1,10],[1631724628626000000000,5,9,10],[11720240390000000,1,0],[11720240390000000,1,1],[11720240390000000,1,2],[11720240390000000,1,3],[11720240390000000,1,4],[11720240390000000,1,5],[11720240390000000,1,6],[11720240390000000,1,7],[11720240390000000,1,8],[11720240390000000,1,9]]⟩
def wire : List Int := (([11,2,-25794196218814,34,0,0,0,2258409178675,0,0,1,1,0,2257237154636,0,1,0,1172024039,2,1,1,2257237154636,0,1,0,1172024039,3,2,1,2745160841761,0,2,2,-975847374250,1,-975847374250,5,2,1,2256065130597,0,1,1,2344048078,7,3,1,2743988817722] ++ ([0,2,5,-1463771061375,3,3516072117,9,2,1,2256065130597,0,1,1,2344048078,11,3,1,2743988817722,0,2,9,-1463771061375,3,3516072117,13,3,1,2254893106558,0,2,9,3516072117,5,3516072117,15,4,1,2742816793683,0,3,13,-1951694748500,11,4688096156,7,4688096156,23,4] ++ [1,285925020709,0,1,7,9832255188052,31,5,1,304971074728,0,2,23,-95230270095,15,12189228594775,35,3,1,4711784879533,0,1,3,-5899872113316,39,4,1,4710612855494,0,2,35,4688096156,7,-7866496151088,43,4,1,4710612855494,0,2,35,4688096156,11,-7866496151088,47,5,1,4709440831455])) ++ (([0,3,43,5860120195,39,5860120195,15,-9833120188860,55,5,1,2252549058481,0,2,39,12290318985065,23,-9833120188860,63,6,1,2271595112500,0,3,55,-114276324114,47,14627074313730,31,-11799744226632,95,6,1,2899212064797,0,1,31,-15565445940414,127,7,1,4886054180627,0,2,95,-13907894810810,63,-18301213476889] ++ [159,6,1,5860120194,0,1,31,1794665727204,191,7,1,1972484157966,0,2,159,-13766368264404,63,2093776681738,223,7,1,2600101110263,0,2,159,-18159686930483,95,2093776681738,255,8,1,4586943226093,0,3,223,-15894736926640,191,-20915672545016,127,2392887636272,383,8,1,301455002612,0,1,127,36676793424120]) ++ ([511,9,1,2344048078,0,2,383,2691998590806,255,41261392602135,607,7,1,3511832326381,0,1,95,-4288341831088,639,8,1,5498674442211,0,2,607,-15894736926640,127,-4900962092672,735,8,1,3212721371847,0,2,607,2392887636272,223,-4900962092672,767,9,1,5199563487677,0,3,735,-17881579042470,639,2691998590806] ++ [255,-5513582354256,895,9,1,914075264196,0,2,639,41261392602135,383,-5513582354256,1023,10,1,614964309662,0,3,895,2991109545340,767,45845991780150,511,-6126202615840,1919,10,1,299110954534,0,1,895,6149643096620,2047,11,1,0,0,2,1919,3290220499874,1023,6764607406282])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919,2047],34,2047,-25794196218814,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2258409178675,0,17289192239060,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919,2047]⟩] [⟨1,2257237154636,0,17288020215021,[(0, 1172024039)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919,2047]⟩]) (HAppend.hAppend [⟨2,2257237154636,0,17777115926185,[(0, 1172024039)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919,2047]⟩] [⟨3,2745160841761,0,18752963300435,[(2, -975847374250),(1, -975847374250)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2256065130597,0,17285676166943,[(1, 2344048078)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2743988817722,0,18749447228318,[(5, -1463771061375),(3, 3516072117)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2256065130597,0,19253472228753,[(1, 2344048078)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2743988817722,0,21206339001292,[(9, -1463771061375),(3, 3516072117)],[11,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2254893106558,0,19249956156636,[(9, 3516072117),(5, 3516072117)],[13,15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2742816793683,0,21201650905136,[(13, -1951694748500),(11, 4688096156),(7, 4688096156)],[15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,285925020709,0,8917192040266,[(7, 9832255188052)],[23,31,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919,2047]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,304971074728,0,9012422310361,[(23, -95230270095),(15, 12189228594775)],[31,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,4711784879533,0,33886714085586,[(3, -5899872113316)],[35,39,43,47,55,63,127,191,255,383,511,639,767,895,1023,1919,2047]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4710612855494,0,33882025989430,[(35, 4688096156),(7, -7866496151088)],[39,47,55,63,127,191,255,383,511,639,767,895,1023,1919,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4710612855494,0,36338917762404,[(35, 4688096156),(11, -7866496151088)],[43,47,63,127,191,255,383,511,639,767,895,1023,1919,2047]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4709440831455,0,36333057642209,[(43, 5860120195),(39, 5860120195),(15, -9833120188860)],[47,63,127,191,255,383,511,639,767,895,1023,1919,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2252549058481,0,21591707004365,[(39, 12290318985065),(23, -9833120188860)],[55,63,127,191,255,383,511,639,767,895,1023,1919,2047]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2271595112500,0,21705983328479,[(55, -114276324114),(47, 14627074313730),(31, -11799744226632)],[63,127,191,255,383,511,639,767,895,1023,1919,2047]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,2899212064797,0,26099301994558,[(31, -15565445940414)],[95,127,223,255,383,511,607,639,735,767,895,1023,1919,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,4886054180627,0,40007196805368,[(95, -13907894810810),(63, -18301213476889)],[127,255,383,511,639,767,895,1023,1919,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,5860120194,0,7217756583157,[(31, 1794665727204)],[159,191,223,255,511,735,767,1023,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1972484157966,0,20984124847561,[(159, -13766368264404),(63, 2093776681738)],[191,255,511,767,1023,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2600101110263,0,26005060465937,[(159, -18159686930483),(95, 2093776681738)],[223,255,511,735,767,1023,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,4586943226093,0,41899797392577,[(223, -15894736926640),(191, -20915672545016),(127, 2392887636272)],[255,511,767,1023,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,301455002612,0,3330403381248,[(127, 36676793424120)],[383,511,895,1023,1919,2047]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,2344048078,0,638404790442,[(383, 2691998590806),(255, 41261392602135)],[511,1023,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,3511832326381,0,34806519271989,[(95, -4288341831088)],[607,639,735,767,895,1023,1919,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,5498674442211,0,50701256198629,[(607, -15894736926640),(127, -4900962092672)],[639,767,895,1023,1919,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨28,3212721371847,0,34729020143962,[(607, 2392887636272),(223, -4900962092672)],[735,767,1023,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,5199563487677,0,52610599186432,[(735, -17881579042470),(639, 2691998590806),(255, -5513582354256)],[767,1023,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨30,914075264196,0,9439863596494,[(639, 41261392602135),(383, -5513582354256)],[895,1023,1919,2047]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨31,614964309662,0,6764607406282,[(895, 2991109545340),(767, 45845991780150),(511, -6126202615840)],[1023,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 895 (default : Site)) [⟨32,299110954534,0,3290220499874,[(895, 6149643096620)],[1919,2047]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨33,0,0,0,[(1919, 3290220499874),(1023, 6764607406282)],[2047]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1919]⟩
def initial : Sparse.Cells := [(33, 590, 930918550684501),(32, 107, -281365562505254),(31, 483, -2407074857530969),(30, 107, -939377373843594),(29, 210, -10089881700571131),(28, 33, -1141335179096270),(27, 59, -2834596896506833),(26, 11, -389471837649339),(25, 166, -308573144069684),(24, 48, -274550687858438),(23, 118, -5032082715621864),(22, 22, -670363939407139),(21, 48, -1087904115992735),(20, 11, -151338849163573),(19, 48, -2035036772216198),(18, 11, -342300077507371),(17, 37, -862604953145024),(16, 8, -189048924106509),(15, 18, -635051797436974),(14, 5, -169712761827522),(13, 5, -169712761827522),(12, 2, -65337487364682),(11, 11, -171080172162817),(10, 3, -51288396637732),(9, 8, -217019913473000),(8, 2, -51574328149160),(7, 3, -80785162201888),(6, 1, -25790680146697),(5, 3, -80785162201888),(4, 1, -25790680146697),(3, 2, -53537743138050),(2, 1, -25793024194775),(1, 1, -25793024194775),(0, 1, -25794196218814)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,66,[]⟩]
def batchB001 : List Choice := [⟨3,50,[]⟩]
def batchB002 : List Choice := [⟨5,67,[]⟩]
def batchB003 : List Choice := [⟨7,42,[]⟩,⟨9,31,[]⟩,⟨11,15,[]⟩]
def batchB006 : List Choice := [⟨13,21,[]⟩,⟨15,14,[]⟩,⟨23,26,[]⟩,⟨31,14,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,3,[]⟩,⟨191,0,[]⟩]
def batchB020 : List Choice := [⟨223,1,[]⟩,⟨255,0,[]⟩,⟨383,4,[]⟩,⟨511,1,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩,⟨735,0,[]⟩,⟨767,0,[]⟩,⟨895,0,[]⟩,⟨1023,0,[]⟩,⟨1919,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB020)))⟩
end NOTTKernel.R05430

namespace NOTTKernel.R05430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05430

namespace NOTTKernel.R05430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05430

namespace NOTTKernel.R05430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05430

namespace NOTTKernel.R05430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05430

namespace NOTTKernel.R05430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05430

namespace NOTTKernel.R05430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05430

namespace NOTTKernel.R05430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05430

namespace NOTTKernel.R05430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05430

namespace NOTTKernel.R05430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05430

namespace NOTTKernel.R05430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB020)))
end NOTTKernel.R05430

namespace NOTTKernel.R05430
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,127,95,895],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05430
