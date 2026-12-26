import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,0,3],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002466860088,[],[[57221266372400000,0,1,2],[185079204223100000,0,2,3],[342921461183100000,0,3,4],[359945689180400000,0,4,5],[973708937420000,7,3,4],[3606683491230000000,1,5],[9069569089300000,4,4,5],[4111433480000000,1,0],[4111433480000000,1,1],[4111433480000000,1,2],[4111433480000000,1,3],[4111433480000000,1,4]]⟩
def wire : List Int := (([6,3,-5729513311070,28,0,0,0,393528247798,0,0,1,1,1,393117104450,0,1,0,411143348,2,1,1,393117104450,0,1,0,411143348,3,2,1,399308607400,0,2,2,-12383005900,1,-12383005900,5,2,1,392705961102,0,1,1,573034950420,7,3,1,398897464052] ++ ([0,2,5,-18574508850,3,1233430044,9,2,1,271133531721,0,1,1,2094759187689,11,3,1,277325034671,0,2,9,-18574508850,3,2216742760418,13,3,1,270722388373,0,2,9,573446093768,5,365950718187,15,4,1,276913891323,0,3,13,-24766011800,11,1644573392,7,487934290916,16,1] ++ [1,393189661002,0,1,0,3429553198627,17,2,1,392778517654,0,2,16,822286696,1,3429891785423,18,2,1,392778517654,0,2,16,822286696,2,3429891785423,19,3,1,398970020604,0,3,18,-18574508850,17,-18574508850,3,3430230372219,21,3,1,392367374306,0,2,17,573446093768,5,3430230372219])) ++ (([23,4,1,398558877256,0,3,21,-24766011800,19,1644573392,7,3430568959015,25,3,1,270794944925,0,2,17,2216742760418,9,1015760388,27,4,1,276986447875,0,3,25,-24766011800,19,2338726333147,11,1354347184,29,4,1,270383801577,0,3,25,573857237116,21,487934290916,13,1354347184,31,5] ++ [1,276575304527,0,4,29,-30957514750,27,2055716740,23,609917863645,15,1692933980,35,3,1,122733302873,0,1,3,4429182805385,39,4,1,122322159525,0,2,35,1644573392,7,4705758109912,43,4,1,749730144,0,2,35,2338726333147,11,4705758109912,47,5,1,338586796,0,3,43,2055716740]) ++ ([39,609917863645,15,4982333414439,51,4,1,122394716077,0,2,35,3430568959015,19,1106301218108,55,5,1,121983572729,0,3,51,2055716740,39,3430907545811,23,1382876522635,59,5,1,411143348,0,3,51,2460709905876,43,1692933980,27,1382876522635,63,6,1,0,0,4,59,2466860088,55,731901436374] ++ [47,2031520776,31,1659451827162])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,35,39,43,47,51,55,59,63],28,63,-5729513311070,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,393528247798,0,2138340619550,[],[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend [⟨1,393117104450,0,2137929476202,[(0, 411143348)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,35,39,43,47,51,55,59,63]⟩] [⟨2,393117104450,0,2137929476202,[(0, 411143348)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63]⟩])) (HAppend.hAppend [⟨3,399308607400,0,2150312482102,[(2, -12383005900),(1, -12383005900)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,392705961102,0,1995799377783,[(1, 573034950420)],[5,7,13,15,21,23,29,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,398897464052,0,2149079052058,[(5, -18574508850),(3, 1233430044)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,271133531721,0,1361593131311,[(1, 2094759187689)],[9,11,13,15,25,27,29,31,43,47,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,277325034671,0,1386697729907,[(9, -18574508850),(3, 2216742760418)],[11,15,27,31,43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,270722388373,0,1629848659596,[(9, 573446093768),(5, 365950718187)],[13,15,29,31,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,276913891323,0,1661144761142,[(13, -24766011800),(11, 1644573392),(7, 487934290916)],[15,31,47,63]⟩] (HAppend.hAppend [⟨10,393189661002,0,1822506149068,[(0, 3429553198627)],[16,17,18,19,21,23,25,27,29,31,51,55,59,63]⟩] [⟨11,392778517654,0,1821683862372,[(16, 822286696),(1, 3429891785423)],[17,19,21,23,25,27,29,31,51,55,59,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨12,392778517654,0,1821683862372,[(16, 822286696),(2, 3429891785423)],[18,19,23,27,31,51,55,59,63]⟩] (HAppend.hAppend [⟨13,398970020604,0,1840258371222,[(18, -18574508850),(17, -18574508850),(3, 3430230372219)],[19,23,27,31,51,55,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨14,392367374306,0,2090011947209,[(17, 573446093768),(5, 3430230372219)],[21,23,29,31,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,398558877256,0,2114777959009,[(21, -24766011800),(19, 1644573392),(7, 3430568959015)],[23,31,55,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,270794944925,0,1360577370923,[(17, 2216742760418),(9, 1015760388)],[25,27,29,31,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,276986447875,0,1385343382723,[(25, -24766011800),(19, 2338726333147),(11, 1354347184)],[27,31,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,270383801577,0,1628494312412,[(25, 573857237116),(21, 487934290916),(13, 1354347184)],[29,31,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,276575304527,0,1659451827162,[(29, -30957514750),(27, 2055716740),(23, 609917863645),(15, 1692933980)],[31,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,122733302873,0,613593957813,[(3, 4429182805385)],[35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,122322159525,0,611949384421,[(35, 1644573392),(7, 4705758109912)],[39,47,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,749730144,0,4087237516,[(35, 2338726333147),(11, 4705758109912)],[43,47,59,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨23,338586796,0,2031520776,[(43, 2055716740),(39, 609917863645),(15, 4982333414439)],[47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,122394716077,0,733957153114,[(35, 3430568959015),(19, 1106301218108)],[51,55,59,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨25,121983572729,0,731901436374,[(51, 2055716740),(39, 3430907545811),(23, 1382876522635)],[55,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨26,411143348,0,2466860088,[(51, 2460709905876),(43, 1692933980),(27, 1382876522635)],[59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,0,0,0,[(59, 2466860088),(55, 731901436374),(47, 2031520776),(31, 1659451827162)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,35,39,43,47,51,55,59]⟩
def initial : Sparse.Cells := [(27, 108, 38356449330938),(26, 25, 24305245297289),(25, 25, 88485846037),(24, 8, -3019163564094),(23, 18, 9437712343785),(22, 5, 5467719944265),(21, 5, -5159186473262),(20, 2, -2624604736474),(19, 40, -80248842028171),(18, 8, -13638412879364),(17, 12, -14431973271410),(16, 3, -3798189906855),(15, 12, -25498665851202),(14, 3, -5177292865593),(13, 6, -13893504054298),(12, 2, -4598348208046),(11, 2, -4598348208046),(10, 1, -2299960112443),(9, 8, -33789356344655),(8, 2, -7851013385380),(7, 3, -10702402315291),(6, 1, -3634342980033),(5, 3, -16655145213308),(4, 1, -5156067217302),(3, 2, -11482970347244),(2, 1, -5729102167722),(1, 1, -5729102167722),(0, 1, -5729513311070)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,69,[57]⟩]
def batchB001 : List Choice := [⟨2,40,[30,39]⟩,⟨3,22,[13,21]⟩]
def batchB003 : List Choice := [⟨5,32,[9,16,19,21,23,27,30]⟩,⟨7,13,[4,6,9]⟩,⟨9,35,[1,31,34]⟩,⟨11,11,[10]⟩]
def batchB007 : List Choice := [⟨13,21,[1,8,11,13,15,17,20]⟩,⟨15,6,[1,3,5]⟩,⟨16,4,[]⟩,⟨17,2,[]⟩,⟨18,2,[]⟩,⟨19,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨35,7,[4,5,6]⟩,⟨39,3,[1,2]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R00160

namespace NOTTKernel.R00160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00160

namespace NOTTKernel.R00160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00160

namespace NOTTKernel.R00160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00160

namespace NOTTKernel.R00160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00160

namespace NOTTKernel.R00160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00160

namespace NOTTKernel.R00160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00160

namespace NOTTKernel.R00160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00160

namespace NOTTKernel.R00160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R00160

namespace NOTTKernel.R00160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,0,3],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00160
