import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,45],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072636373363,[],[[221864518836300000,4,1,2],[38906774058190000,7,4,5],[194533870290950000000,25,6,20,157],[103766247660000000,1,0],[103766247660000000,1,1],[103766247660000000,1,2],[103766247660000000,1,3],[103766247660000000,1,4],[103766247660000000,1,5],[103766247660000000,1,6]]⟩
def wire : List Int := (([7,4,-28772138315470,26,0,0,0,4124831148891,0,0,1,1,1,4275971893838,0,1,0,-151140744947,2,1,1,1734291966050,0,1,0,2390539182841,3,2,1,1885432710997,0,2,2,-302281489894,1,4781078365682,5,2,1,7289750956940,0,1,1,-6027558126204,7,3,1,4899211774099] ++ ([0,2,5,7171617548523,3,-9041337189306,9,2,1,4265595269072,0,1,1,20753249532,11,3,1,1875056086231,0,2,9,7171617548523,3,31129874298,13,3,1,7279374332174,0,2,9,-9041337189306,5,31129874298,15,4,1,4888835149333,0,3,13,9562156731364,11,-12055116252408,7,41506499064,21,3] ++ [1,2421669057139,0,1,5,14604245699403,23,4,1,31129874298,0,2,21,9562156731364,7,19472327599204,29,4,1,2411292432373,0,2,21,41506499064,13,19472327599204,31,5,1,20753249532,0,3,29,11952695914205,23,51883123830,15,24340409499005,37,3,1,11170051737993,0,1,5,-11640902343159,39,4])) ++ ([1,8779512555152,0,2,37,9562156731364,7,-15521203124212,45,4,1,11159675113227,0,2,37,41506499064,13,-15521203124212,47,5,1,8769135930386,0,3,45,11952695914205,39,51883123830,15,-19401503905265,53,4,1,6301969838192,0,2,37,19472327599204,21,-15521203124212,55,5,1,3911430655351,0,3,53,11952695914205] ++ ([39,24340409499005,23,-19401503905265,61,5,1,6291593213426,0,3,53,51883123830,45,24340409499005,29,-19401503905265,63,6,1,3901054030585,0,4,61,14343235097046,55,62259748596,47,29208491398806,31,-23281804686318,109,5,1,7258621082642,0,1,45,19505270152925,111,6,1,4868081899801,0,2,109,14343235097046,47,23406324183510] ++ [125,6,1,2390539182841,0,2,109,29208491398806,61,23406324183510,127,7,1,0,0,3,125,16733774279887,111,34076573298607,63,27307378214095])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,109,111,125,127],26,127,-28772138315470,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4124831148891,0,16596704754452,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,109,111,125,127]⟩] (HAppend.hAppend [⟨1,4275971893838,0,19289525427187,[(0, -151140744947)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,109,111,125,127]⟩] [⟨2,1734291966050,0,14206165571611,[(0, 2390539182841)],[2,3,7,11,15,23,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend [⟨3,1885432710997,0,14508447061505,[(2, -302281489894),(1, 4781078365682)],[3,7,11,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7289750956940,0,28243859082374,[(1, -6027558126204)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,109,111,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4899211774099,0,23549784250811,[(5, 7171617548523),(3, -9041337189306)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4265595269072,0,23482484322897,[(1, 20753249532)],[9,11,13,15,29,31,45,47,61,63,109,111,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1875056086231,0,16310866774374,[(9, 7171617548523),(3, 31129874298)],[11,15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7279374332174,0,35450597041186,[(9, -9041337189306),(5, 31129874298)],[13,15,29,31,45,47,61,63,109,111,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4888835149333,0,28365983026782,[(13, 9562156731364),(11, -12055116252408),(7, 41506499064)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,2421669057139,0,13639613382971,[(5, 14604245699403)],[21,23,29,31,53,55,61,63,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,31129874298,0,4077456651607,[(21, 9562156731364),(7, 19472327599204)],[23,31,55,63,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,2411292432373,0,15978269441982,[(21, 41506499064),(13, 19472327599204)],[29,31,61,63,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,20753249532,0,4025573527777,[(29, 11952695914205),(23, 51883123830),(15, 24340409499005)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,11170051737993,0,58794661476100,[(5, -11640902343159)],[37,39,45,47,53,55,61,63,109,111,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,8779512555152,0,51710047461696,[(37, 9562156731364),(7, -15521203124212)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,11159675113227,0,64480507962402,[(37, 41506499064),(13, -15521203124212)],[45,47,61,63,109,111,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,8769135930386,0,56515869612901,[(45, 11952695914205),(39, 51883123830),(15, -19401503905265)],[47,63,111,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨18,6301969838192,0,39322333876896,[(37, 19472327599204),(21, -15521203124212)],[53,55,61,63,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,3911430655351,0,27369637962691,[(53, 11952695914205),(39, 24340409499005),(23, -19401503905265)],[55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,6291593213426,0,40140098463397,[(53, 51883123830),(45, 24340409499005),(29, -19401503905265)],[61,63,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,3901054030585,0,27307378214095,[(61, 14343235097046),(55, 62259748596),(47, 29208491398806),(31, -23281804686318)],[63,127]⟩] (HAppend.hAppend (List.replicate 45 (default : Site)) [⟨22,7258621082642,0,45942265678693,[(45, 19505270152925)],[109,111,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,4868081899801,0,34076573298607,[(109, 14343235097046),(47, 23406324183510)],[111,127]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨24,2390539182841,0,16733774279887,[(109, 29208491398806),(61, 23406324183510)],[125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,0,0,0,[(125, 16733774279887),(111, 34076573298607),(63, 27307378214095)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,109,111,125]⟩
def initial : Sparse.Cells := [(25, 77, 494289472381830),(24, 11, -69811264675421),(23, 18, -406662410464760),(22, 3, -91940399132879),(21, 48, -1137440843208232),(20, 8, -252746933207040),(19, 10, -248662787135866),(18, 2, -62987206542006),(17, 15, -708846579375669),(16, 3, -150456209591654),(15, 4, -180281167505020),(14, 1, -46591739529780),(13, 15, -131453322439305),(12, 3, -54224000102260),(11, 4, -49055427292210),(10, 1, -20346591487218),(9, 8, -258962791274810),(8, 2, -72863570312514),(7, 3, -72494729831024),(6, 1, -28902525810885),(5, 3, -96687975333968),(4, 1, -34950837186621),(3, 2, -50826081317258),(2, 1, -26381599132629),(1, 1, -28923279060417),(0, 1, -28772138315470)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,32,[]⟩,⟨3,20,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩]
def batchB005 : List Choice := [⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨21,12,[]⟩,⟨23,4,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨125,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R00784

namespace NOTTKernel.R00784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00784

namespace NOTTKernel.R00784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00784

namespace NOTTKernel.R00784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00784

namespace NOTTKernel.R00784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00784

namespace NOTTKernel.R00784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00784

namespace NOTTKernel.R00784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R00784

namespace NOTTKernel.R00784
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,45],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00784
