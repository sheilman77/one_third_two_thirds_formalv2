import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,34],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10073159945922,[],[[100332346213000000,4,3,4],[39598044006370000,7,4,5],[20908426195720000000,1,6],[1879413201911000000000,5,5,6],[1077067736596000,13,2,4,5],[104514208460000000,1,0],[104514208460000000,1,1],[104514208460000000,1,2],[104514208460000000,1,3],[104514208460000000,1,4],[104514208460000000,1,5]]⟩
def wire : List Int := (([7,2,-14605039777711,32,0,0,0,2153551144645,0,0,1,1,0,2216141671843,0,1,0,-62590527198,2,1,1,5006722309489,0,1,0,-2853171164844,3,2,1,5142354784731,0,2,2,-271264950484,1,-5852426225776,5,2,1,1128622514401,0,1,1,2175038314884,7,3,1,4054835627289] ++ ([0,2,5,-8778639338664,3,3262557472326,9,2,1,1129324840824,0,1,1,2173633662038,11,3,1,4055537953712,0,2,9,-8778639338664,3,3260450493057,13,3,1,41805683382,0,2,9,3262557472326,5,3260450493057,15,4,1,2968018796270,0,3,13,-11704852451552,11,4350076629768,7,4347267324076,19,3] ++ [1,2195238830153,0,1,3,8841347863734,23,4,1,1107719672711,0,2,19,4350076629768,7,11788463818312,27,4,1,1108421999134,0,2,19,4347267324076,11,11788463818312,31,5,1,20902841692,0,3,27,5437595787210,23,5434084155095,15,14735579772890,34,2,1,5197248885458,0,1,2,-381053151938,35,3])) ++ (([1,5332881360700,0,2,34,-406897425726,3,-571579727907,39,4,1,4245362203258,0,2,35,4350076629768,7,-762106303876,43,4,1,4246064529681,0,2,35,4347267324076,11,-762106303876,47,5,1,3158545372239,0,3,43,5437595787210,39,5434084155095,15,-952632879845,51,4,1,2385765406122,0,2,35,11788463818312] ++ [19,-762106303876,55,5,1,1298246248680,0,3,51,5437595787210,39,14735579772890,23,-952632879845,59,5,1,1298948575103,0,3,51,5434084155095,43,14735579772890,27,-952632879845,63,6,1,211429417661,0,4,59,6525114944652,55,6520900986114,47,17682695727468,31,-1143159455814,98,3,1,4985819467797,0,1,34,634288252983]) ++ ([99,4,1,5121451943039,0,2,98,-542529900968,35,845717670644,103,5,1,4033932785597,0,2,99,5437595787210,39,1057147088305,107,5,1,4034635112020,0,2,99,5434084155095,43,1057147088305,111,6,1,2947115954578,0,3,107,6525114944652,103,6520900986114,47,1268576505966,115,5,1,2174335988461,0,2] ++ [99,14735579772890,51,1057147088305,119,6,1,1086816831019,0,3,115,6525114944652,103,17682695727468,55,1268576505966,123,6,1,1087519157442,0,3,115,6520900986114,107,17682695727468,59,1268576505966,127,7,1,0,0,4,123,7612634102094,119,7607717817133,111,20629811682046,63,1480005923627])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,98,99,103,107,111,115,119,123,127],32,127,-14605039777711,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2153551144645,0,8740472069894,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,98,99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2216141671843,0,8803062597092,[(0, -62590527198)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] [⟨2,5006722309489,0,18691090165926,[(0, -2853171164844)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,98,99,103,107,111,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5142354784731,0,18962355116410,[(2, -271264950484),(1, -5852426225776)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1128622514401,0,6628024282208,[(1, 2175038314884)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4054835627289,0,17559394441220,[(5, -8778639338664),(3, 3262557472326)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1129324840824,0,6630131261477,[(1, 2173633662038)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4055537953712,0,17562906073335,[(9, -8778639338664),(3, 3260450493057)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,41805683382,0,3367573789151,[(9, 3262557472326),(5, 3260450493057)],[13,15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2968018796270,0,15072426240703,[(13, -11704852451552),(11, 4350076629768),(7, 4347267324076)],[15,31,47,63,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2195238830153,0,10121007252676,[(3, 8841347863734)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,1107719672711,0,5770930622908,[(19, 4350076629768),(7, 11788463818312)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1108421999134,0,5774442255023,[(19, 4347267324076),(11, 11788463818312)],[27,31,59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,20902841692,0,336846467813,[(27, 5437595787210),(23, 5434084155095),(15, 14735579772890)],[31,63,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,5197248885458,0,24820069089537,[(2, -381053151938)],[34,35,39,43,47,51,55,59,63,98,99,103,107,111,115,119,123,127]⟩] [⟨15,5332881360700,0,25226966515263,[(34, -406897425726),(3, -571579727907)],[35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,4245362203258,0,22736486682631,[(35, 4350076629768),(7, -762106303876)],[39,47,55,63,103,111,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,4246064529681,0,22740700641169,[(35, 4347267324076),(11, -762106303876)],[43,47,59,63,107,111,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3158545372239,0,19162701651095,[(43, 5437595787210),(39, 5434084155095),(15, -952632879845)],[47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,2385765406122,0,13438502696951,[(35, 11788463818312),(19, -762106303876)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨20,1298246248680,0,8000906909741,[(51, 5437595787210),(39, 14735579772890),(23, -952632879845)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,1298948575103,0,8005120868279,[(51, 5434084155095),(43, 14735579772890),(27, -952632879845)],[59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,211429417661,0,1480005923627,[(59, 6525114944652),(55, 6520900986114),(47, 17682695727468),(31, -1143159455814)],[63,127]⟩]) (HAppend.hAppend (List.replicate 34 (default : Site)) [⟨23,4985819467797,0,28325882633707,[(34, 634288252983)],[98,99,103,107,111,115,119,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,5121451943039,0,28868412534675,[(98, -542529900968),(35, 845717670644)],[99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,4033932785597,0,25290413544601,[(99, 5437595787210),(39, 1057147088305)],[103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,4034635112020,0,25295329829562,[(99, 5434084155095),(43, 1057147088305)],[107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,2947115954578,0,20629811682046,[(107, 6525114944652),(103, 6520900986114),(47, 1268576505966)],[111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,2174335988461,0,14132832761785,[(99, 14735579772890),(51, 1057147088305)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,1086816831019,0,7607717817133,[(115, 6525114944652),(103, 17682695727468),(55, 1268576505966)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,1087519157442,0,7612634102094,[(115, 6520900986114),(107, 17682695727468),(59, 1268576505966)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨31,0,0,0,[(123, 7612634102094),(119, 7607717817133),(111, 20629811682046),(63, 1480005923627)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,98,99,103,107,111,115,119,123]⟩
def initial : Sparse.Cells := [(31, 180, 1198229355696807),(30, 35, -4764589345134),(29, 35, -4655728749569),(28, 9, -52985662846047),(27, 40, -397373849301955),(26, 10, -144654624738395),(25, 10, -144626531681475),(24, 4, -72849206130303),(23, 1, -17204975841510),(22, 70, 143518323984790),(21, 16, -62936592005854),(20, 16, -62893750094051),(19, 5, -44364511248829),(18, 20, -263924382309065),(17, 6, -99884637758302),(16, 6, -99870591229842),(15, 3, -57638853399757),(14, 1, -17839264094493),(13, 18, -8540250843204),(12, 5, -29508178012313),(11, 5, -29496940789545),(10, 2, -20566836696256),(9, 8, -121778169935991),(8, 2, -18463580667513),(7, 3, -53001267419145),(6, 1, -12493996642871),(5, 3, -52995648807761),(4, 1, -12492591990025),(3, 2, -38249532423724),(2, 1, -17458210942555),(1, 1, -14667630304909),(0, 1, -14605039777711)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨98,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R02199

namespace NOTTKernel.R02199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02199

namespace NOTTKernel.R02199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02199

namespace NOTTKernel.R02199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02199

namespace NOTTKernel.R02199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02199

namespace NOTTKernel.R02199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R02199

namespace NOTTKernel.R02199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,34],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02199
