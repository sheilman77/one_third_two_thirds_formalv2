import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032630719608,[],[[26952091451600000,7,4,5],[298766611988800000,4,5,6],[774526037438000000000,5,3,6],[1329458615065000000000,5,6,7],[2213140082449000000,27,8688],[40788399510000000,1,0],[40788399510000000,1,1],[40788399510000000,1,2],[40788399510000000,1,3],[40788399510000000,1,4],[40788399510000000,1,5],[40788399510000000,1,6],[40788399510000000,1,7]]⟩
def wire : List Int := (([8,6,-17359164782518,24,0,0,0,2245770802054,-13278840494694,0,1,1,0,3016217999541,-13278840494694,1,0,-770447197487,2,1,1,2241691962103,0,1,0,4078839951,3,2,1,3012139159590,0,2,2,-1540894394974,1,8157679902,5,2,1,3012139159590,-13278840494694,1,1,8157679902,7,3,1,3895456646197] ++ [0,2,5,-2649952459821,3,-2649952459821,9,2,1,1463087084714,-13278840494694,1,1,3106261829654,11,3,1,1459008244763,0,2,9,12236519853,3,4659392744481,13,3,1,1459008244763,-13278840494694,2,9,12236519853,5,4659392744481,15,4,1,3889286439963,0,3,13,-9721112780800,11,-9721112780800,7,24680824936,23,4]) ++ ([1,526274428057,0,1,7,13476728872560,31,5,1,520104221823,0,2,23,30851031170,15,16845911090700,39,4,1,3381418737991,0,1,7,2056151632824,47,5,1,3375248531757,0,2,39,30851031170,15,2570189541030,55,5,1,12236519851,0,2,39,16845911090700,23,2570189541030,63,6,1,6066313617] ++ ([0,3,55,37021237404,47,20215093308840,31,3084227449236,79,5,1,4770980433681,0,1,15,-4408469968590,95,6,1,1401798215541,0,2,79,20215093308840,31,-5290163962308,111,6,1,4256942525475,0,2,79,3084227449236,47,-5290163962308,127,7,1,887760307335,0,3,111,23584275526980,95,3598265357442,63,-6171857956026] ++ [207,6,1,3883220126346,0,1,79,5326561844010,223,7,1,514037908206,0,2,207,23584275526980,95,6214322151345,239,7,1,3369182218140,0,2,207,3598265357442,111,6214322151345,255,8,1,0,0,3,239,26953457745120,223,4112303265648,127,7102082458680])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255],24,255,-17359164782518,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2245770802054,-13278840494694,12827396138804,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] [⟨1,3016217999541,-13278840494694,14257748611297,[(0, -770447197487)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2241691962103,0,12823317298853,[(0, 4078839951)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,3012139159590,0,14364211693827,[(2, -1540894394974),(1, 8157679902)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3012139159590,-13278840494694,14364211693827,[(1, 8157679902)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3895456646197,0,17014164153648,[(5, -2649952459821),(3, -2649952459821)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1463087084714,-13278840494694,11151486781643,[(1, 3106261829654)],[9,11,13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1459008244763,0,11139250261790,[(9, 12236519853),(3, 4659392744481)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1459008244763,-13278840494694,11139250261790,[(9, 12236519853),(5, 4659392744481)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3889286439963,0,20860363042590,[(13, -9721112780800),(11, -9721112780800),(7, 24680824936)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,526274428057,0,3537435281088,[(7, 13476728872560)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,520104221823,0,4014451951890,[(23, 30851031170),(15, 16845911090700)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3381418737991,0,17813156830758,[(7, 2056151632824)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3375248531757,0,21145317811494,[(39, 30851031170),(15, 2570189541030)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,12236519851,0,967245740058,[(39, 16845911090700),(23, 2570189541030)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6066313617,0,930224502654,[(55, 37021237404),(47, 20215093308840),(31, 3084227449236)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4770980433681,0,30541718725833,[(15, -4408469968590)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1401798215541,0,10326625416993,[(79, 20215093308840),(31, -5290163962308)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4256942525475,0,30686357985660,[(79, 3084227449236),(47, -5290163962308)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,887760307335,0,7102082458680,[(111, 23584275526980),(95, 3598265357442),(63, -6171857956026)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨20,3883220126346,0,27696578792628,[(79, 5326561844010)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,514037908206,0,4112303265648,[(207, 23584275526980),(95, 6214322151345)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,3369182218140,0,26953457745120,[(207, 3598265357442),(111, 6214322151345)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 26953457745120),(223, 4112303265648),(127, 7102082458680)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(23, 120, 387764979592430),(22, 27, -499258604133863),(21, 27, -53856091784159),(20, 8, -175458470708342),(19, 66, -366633314053164),(18, 19, -470658377160612),(17, 19, -185143946167212),(16, 8, -218070965460422),(15, 28, -54487244760630),(14, 6, -21330549223078),(13, 11, -219069427708690),(12, 3, -56920291418738),(11, 11, -70601923592122),(10, 3, -22658559699530),(9, 8, -182803205711702),(8, 2, -55030856175508),(7, 3, -42709762779180),(6, 1, -28302190645045),(5, 3, -63088746317210),(4, 1, -31400294794797),(3, 2, -37017434637644),(2, 1, -17355085942567),(1, 1, -31408452474699),(0, 1, -30638005277212)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,34,[]⟩,⟨7,14,[]⟩]
def batchB004 : List Choice := [⟨9,23,[]⟩,⟨11,3,[]⟩,⟨13,5,[]⟩,⟨15,2,[]⟩,⟨23,18,[]⟩,⟨31,4,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R05786

namespace NOTTKernel.R05786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05786

namespace NOTTKernel.R05786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05786

namespace NOTTKernel.R05786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05786

namespace NOTTKernel.R05786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05786

namespace NOTTKernel.R05786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05786

namespace NOTTKernel.R05786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R05786

namespace NOTTKernel.R05786
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05786
