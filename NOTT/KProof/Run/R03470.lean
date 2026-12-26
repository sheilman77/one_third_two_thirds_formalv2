import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,13,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036901277271,[],[[318770700806300000,4,1,2],[205393451724100000,4,5,6],[1352211978727000,12,4,6],[3406146495968000000,27,8688],[46126596590000000,1,0],[46126596590000000,1,1],[46126596590000000,1,2],[46126596590000000,1,3],[46126596590000000,1,4],[46126596590000000,1,5],[46126596590000000,1,6],[46126596590000000,1,7]]⟩
def wire : List Int := (([8,6,-25925139396460,26,0,0,0,3675112843423,-20436878975808,0,1,1,0,3902565253951,-20436878975808,1,0,-227452410528,2,1,1,250728105515,0,1,0,3424384737908,3,2,1,478180516043,0,2,2,-454904821056,1,6848769475816,5,2,1,6853594532169,-20436878975808,1,1,-5902058556436,7,3,1,3578736227117] ++ ([0,2,5,9824574915156,3,-9301667133222,9,2,1,3897952594292,-20436878975808,1,1,9225319318,11,3,1,473567856384,0,2,9,10273154213724,3,13837978977,13,3,1,6998508305366,-20436878975808,2,9,-9301667133222,5,-434741319591,15,4,1,3723650000314,0,3,13,13099433220208,11,-13000328575720,7,-579655092788,21,3] ++ [1,5496769893783,-20436878975808,1,5,4070473915158,23,4,1,2221911588731,0,2,21,13099433220208,7,5427298553544,29,4,1,5641683666980,-20436878975808,2,21,-579655092788,13,5427298553544,31,5,1,2366825361928,0,3,29,16374291525260,23,-724568865985,15,6784123191930,39,4,1,1370662617362,0,1,7,8832294439020,47,5])) ++ ([1,1515576390559,0,2,39,-724568865985,15,11040368048775,55,5,1,13837978976,0,2,39,6784123191930,23,11040368048775,63,6,1,158751752173,0,3,55,-869482639182,47,8140947830316,31,13248441658530,77,4,1,10250515708820,-20436878975808,1,13,-13008029613816,79,5,1,6975657403768,0,2,77,16374291525260,15,-16260037017270] ++ ([93,5,1,8893691070434,-20436878975808,2,77,6784123191930,29,-16260037017270,95,6,1,5618832765382,0,3,93,19649149830312,79,8140947830316,31,-19512044420724,111,6,1,4767583794013,0,2,79,13248441658530,47,-19512044420724,127,7,1,3410759155627,0,3,111,9497772468702,95,15456515268285,63,-22764051824178,223,7,1,2208073609755] ++ [0,1,95,23875314089389,255,8,1,0,0,2,223,17664588878040,127,27286073245016])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,77,79,93,95,111,127,223,255],26,255,-25925139396460,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3675112843423,-20436878975808,12936769196236,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,77,79,93,95,111,127,223,255]⟩] (HAppend.hAppend [⟨1,3902565253951,-20436878975808,16816058755200,[(0, -227452410528)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,77,79,93,95,111,127,223,255]⟩] [⟨2,250728105515,0,9512384458328,[(0, 3424384737908)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend [⟨3,478180516043,0,9967289279384,[(2, -454904821056),(1, 6848769475816)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6853594532169,-20436878975808,29093531327762,[(1, -5902058556436)],[5,7,13,15,21,23,29,31,39,47,55,63,77,79,93,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3578736227117,0,19268956412606,[(5, 9824574915156),(3, -9301667133222)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3897952594292,-20436878975808,20976162937933,[(1, 9225319318)],[9,11,13,15,29,31,47,63,77,79,93,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,473567856384,0,10703008724209,[(9, 10273154213724),(3, 13837978977)],[11,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6998508305366,-20436878975808,36802770520137,[(9, -9301667133222),(5, -434741319591)],[13,15,29,31,47,63,77,79,93,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3723650000314,0,23703337299929,[(13, 13099433220208),(11, -13000328575720),(7, -579655092788)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,5496769893783,-20436878975808,27792340050639,[(5, 4070473915158)],[21,23,29,31,55,63,93,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,2221911588731,0,14692906830431,[(21, 13099433220208),(7, 5427298553544)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,5641683666980,-20436878975808,34144754604628,[(21, -579655092788),(13, 5427298553544)],[29,31,63,93,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,2366825361928,0,17770463079368,[(29, 16374291525260),(23, -724568865985),(15, 6784123191930)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1370662617362,0,10436661973586,[(7, 8832294439020)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,1515576390559,0,12662969251154,[(39, -724568865985),(15, 11040368048775)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,13837978976,0,3652538781656,[(39, 6784123191930),(23, 11040368048775)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,158751752173,0,4522021420838,[(55, -869482639182),(47, 8140947830316),(31, 13248441658530)],[63,127,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨18,10250515708820,-20436878975808,66055142323005,[(13, -13008029613816)],[77,79,93,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,6975657403768,0,49680850797745,[(77, 16374291525260),(15, -16260037017270)],[79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨20,8893691070434,-20436878975808,61189052797741,[(77, 6784123191930),(29, -16260037017270)],[93,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,5618832765382,0,41539902967429,[(93, 19649149830312),(79, 8140947830316),(31, -19512044420724)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4767583794013,0,36783845713718,[(79, 13248441658530),(47, -19512044420724)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,3410759155627,0,27286073245016,[(111, 9497772468702),(95, 15456515268285),(63, -22764051824178)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,2208073609755,0,17664588878040,[(95, 23875314089389)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 17664588878040),(127, 27286073245016)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,77,79,93,95,111,127,223]⟩
def initial : Sparse.Cells := [(25, 114, 416135078263980),(24, 30, -317036875957080),(23, 84, -2088795864701484),(22, 21, -691217879120588),(21, 30, -1033296298638750),(20, 5, -316990403816402),(19, 10, -414952617140458),(18, 2, -134824242483155),(17, 33, -276216656635564),(16, 7, -73777905530460),(15, 11, -194117189937466),(14, 3, -56596008208432),(13, 15, -290512233704790),(12, 3, -146954296665297),(11, 4, -81695739092918),(10, 1, -48421055424074),(9, 8, -223670419521279),(8, 2, -108808183255523),(7, 3, -58102018126772),(6, 1, -46580245463478),(5, 3, -83092891525492),(4, 1, -52491529339232),(3, 2, -42259481810780),(2, 1, -22500754658552),(1, 1, -46589470782796),(0, 1, -46362018372268)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,156,[]⟩]
def batchB001 : List Choice := [⟨3,72,[]⟩]
def batchB002 : List Choice := [⟨5,85,[]⟩]
def batchB003 : List Choice := [⟨7,28,[]⟩,⟨9,45,[]⟩,⟨11,7,[]⟩,⟨13,8,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨21,22,[]⟩,⟨23,10,[]⟩,⟨29,3,[]⟩,⟨31,2,[]⟩,⟨39,14,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB007)))⟩
end NOTTKernel.R03470

namespace NOTTKernel.R03470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03470

namespace NOTTKernel.R03470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03470

namespace NOTTKernel.R03470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03470

namespace NOTTKernel.R03470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 17, 20436750764966737241470744776631836834699784182841902920001506545091500126240888336410794407838199298361313920715190674138859853320406623772515067217542189616731033173395923000982747350389785834815927083525460754956844531726827395746458139881493662082933425958348060637388157567669215181619860598623185771355936095139287346970887375074534929353401177793234491437662462707988647512094851319091936014430676722372503842359150225738102460334414898383122965474607814666816583813818090733201901761320784761257988384036031629889279989673485184758975582325747017195509486977702194918437396512140850461439365195893429735395353)] 11 81813550465121074656927472544651266)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(36028797018963968, 7, 642627992473501860744710074429156325066518264748807507501694160796723876731435300093946922023951155774286679293391082077705453016189836708793941427137649483650348316995098475690810266593468752032652519485812618483940836180601136377046391978626411135001)] 3 264353839),(Sparse.frame 126 [(72057594037927936, 16, 1064375419025259941419651821679300034669650005684568911632548317962179811388627839810068253143270013749321588491141734224174665042652378488881843369276901755243626186114294793310426925227493067444408577397804556380784584166716790274205403600377045881665195418169999085600351849288096569618667202319202045921679787947004258215579453778411177245000748096660019335517808504049250873488647419336986738838457317275551968298468233589639042341845142028972780452039579224437293892910332912578817095431957685446549885865965306582601784445239490942087643088207129652199762078469876389887841068290073)] 3 264353839),(Sparse.frame 127 [(36028797018963968, 17, 20436750764966737241470744776631836834699784182841902920001506545091500126240888336410794407838199298361313920715190674138859853320406623772515067217542189616731033173395923000982747350389785834815927083525460754956844531726827395746458139881493662082933425958348060637388157567669215181619860598623185771355936095139287346970887375074534929353401177793234491437662462707988647512094851319091936014430676722372503842359150225738102460334414898383122965474607814666816583813818090733201901761320784761257988384036031629889279989673485184758975582325747017195509486977702194918437396512140850461439365195893429735395353)] 9 19505870453148144401771419655)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 156 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 60 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03470

namespace NOTTKernel.R03470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03470

namespace NOTTKernel.R03470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03470

namespace NOTTKernel.R03470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03470

namespace NOTTKernel.R03470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03470

namespace NOTTKernel.R03470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03470

namespace NOTTKernel.R03470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB007)))
end NOTTKernel.R03470

namespace NOTTKernel.R03470
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,13,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03470
