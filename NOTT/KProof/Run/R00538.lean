import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016730672076,[],[[727960524996400000,0,2,3],[44560439412500000,0,4,5],[37258196667600000,4,1,2],[6577939782220000,7,2,3],[5866204327900000,7,5,6],[32889698911100000000,25,6,20,157],[23900960110000000,1,0],[23900960110000000,1,1],[23900960110000000,1,2],[23900960110000000,1,3],[23900960110000000,1,4],[23900960110000000,1,5],[23900960110000000,1,6]]⟩
def wire : List Int := (([7,4,-7271787811756,27,0,0,0,701648617470,0,0,1,1,1,889877181922,0,1,0,-188228564452,2,1,1,299552587609,0,1,0,402096029861,3,2,1,487781152061,0,2,2,-376457128904,1,804192059722,5,2,1,411656413904,0,1,1,956441536036,7,3,1,9560384043] ++ ([0,2,5,1206288089583,3,1434662304054,9,2,1,1691085572703,0,1,1,5677188468402,11,3,1,1288989542842,0,2,9,1206288089583,3,4875980077621,13,3,1,1212864804685,0,2,9,1434662304054,5,-2403625172343,15,4,1,810768774824,0,3,13,1608384119444,11,1912883072072,7,-3204833563124,18,2] ++ [1,297162491598,0,1,2,4780192022,19,3,1,485391056050,0,2,18,-564685693356,3,7170288033,23,4,1,7170288032,0,2,19,1912883072072,7,9560384044,27,4,1,1286599446831,0,2,19,4074771686840,11,9560384044,31,5,1,808378678813,0,3,27,2391103840090,23,-4006041953905,15,11950480055])) ++ ([45,4,1,478049767315,0,1,13,3384864543605,47,5,1,75953737454,0,2,45,2010480149305,15,4119679580975,63,6,1,73563641443,0,2,47,14340576066,31,4408890224220,73,3,1,1617521931260,0,1,9,220690924329,75,4,1,1215425901399,0,2,73,1608384119444,11,294254565772,77,4] ++ ([1,1139301163242,0,2,73,1912883072072,13,294254565772,79,5,1,737205133381,0,3,77,2010480149305,75,2391103840090,15,367818207215,91,5,1,1213035805388,0,2,75,11950480055,27,367818207215,95,6,1,734815037370,0,3,91,2869324608108,79,14340576066,31,441381848658,109,5,1,404486125872,0,2] ++ [77,4119679580975,45,367818207215,111,6,1,2390096011,0,3,109,2412576179166,79,4854494618345,47,441381848658,127,7,1,0,0,3,111,16730672077,95,5143705261590,63,514945490101])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,73,75,77,79,91,95,109,111,127],27,127,-7271787811756,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,701648617470,0,2387655349471,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,73,75,77,79,91,95,109,111,127]⟩] (HAppend.hAppend [⟨1,889877181922,0,3090083770079,[(0, -188228564452)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,73,75,77,79,91,95,109,111,127]⟩] [⟨2,299552587609,0,1985559319610,[(0, 402096029861)],[2,3,7,11,15,18,19,23,27,31,47,63,75,79,91,95,111,127]⟩])) (HAppend.hAppend [⟨3,487781152061,0,2362016448514,[(2, -376457128904),(1, 804192059722)],[3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,411656413904,0,2133642234043,[(1, 956441536036)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,9560384043,0,927354144460,[(5, 1206288089583),(3, 1434662304054)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1691085572703,0,7288119517699,[(1, 5677188468402)],[9,11,13,15,27,31,45,47,63,73,75,77,79,91,95,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1288989542842,0,6490675173782,[(9, 1206288089583),(3, 4875980077621)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1212864804685,0,5853457213645,[(9, 1434662304054),(5, -2403625172343)],[13,15,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,810768774824,0,4577792101710,[(13, 1608384119444),(11, 1912883072072),(7, -3204833563124)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,297162491598,0,2265991139132,[(2, 4780192022)],[18,19,23,27,31,63,91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,485391056050,0,2830676832488,[(18, -564685693356),(3, 7170288033)],[19,23,27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,7170288032,0,917793760416,[(19, 1912883072072),(7, 9560384044)],[23,31,63,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,1286599446831,0,7314939554411,[(19, 4074771686840),(11, 9560384044)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,808378678813,0,4923835714321,[(27, 2391103840090),(23, -4006041953905),(15, 11950480055)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨15,478049767315,0,2468592670040,[(13, 3384864543605)],[45,47,63,109,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,75953737454,0,458112520735,[(45, 2010480149305),(15, 4119679580975)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,73563641443,0,514945490101,[(47, 14340576066),(31, 4408890224220)],[63,127]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨18,1617521931260,0,8461869504290,[(9, 220690924329)],[73,75,77,79,91,95,109,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,1215425901399,0,7262329130512,[(73, 1608384119444),(11, 294254565772)],[75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1139301163242,0,6548986432218,[(73, 1912883072072),(13, 294254565772)],[77,79,95,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,737205133381,0,4871225290422,[(77, 2010480149305),(75, 2391103840090),(15, 367818207215)],[79,95,111,127]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨22,1213035805388,0,8013029869698,[(75, 11950480055),(27, 367818207215)],[91,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,734815037370,0,5143705261590,[(91, 2869324608108),(79, 14340576066),(31, 441381848658)],[95,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨24,404486125872,0,2429306851243,[(77, 4119679580975),(45, 367818207215)],[109,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,2390096011,0,16730672077,[(109, 2412576179166),(79, 4854494618345),(47, 441381848658)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(111, 16730672077),(95, 5143705261590),(63, 514945490101)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,73,75,77,79,91,95,109,111]⟩
def initial : Sparse.Cells := [(26, 105, 235207756377716),(25, 30, 70562682098858),(24, 5, 2292928232170),(23, 45, -88379397408933),(22, 10, -15333617505535),(21, 15, -24546188097683),(20, 3, -8316110396128),(19, 4, -3797542056983),(18, 1, -1562136983477),(17, 30, 5607450050901),(16, 10, 3521823306786),(15, 2, -2485636529057),(14, 20, -86235583500945),(13, 6, -13790786612062),(12, 6, -31879834935866),(11, 3, -21317229934448),(10, 1, -6864911589873),(9, 8, -30970937110567),(8, 2, -9255365616267),(7, 3, -4726552890266),(6, 1, -1782827907806),(5, 3, -16329935369766),(4, 1, -6503574840172),(3, 2, -13901973227285),(2, 1, -6869691781895),(1, 1, -7460016376208),(0, 1, -7271787811756)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,63,[]⟩]
def batchB001 : List Choice := [⟨2,70,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,36,[16,25,31,32]⟩,⟨7,23,[1,2,13,18,19]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,15,[]⟩,⟨19,6,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]
def batchB016 : List Choice := [⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB016))⟩
end NOTTKernel.R00538

namespace NOTTKernel.R00538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00538

namespace NOTTKernel.R00538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00538

namespace NOTTKernel.R00538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00538

namespace NOTTKernel.R00538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00538

namespace NOTTKernel.R00538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00538

namespace NOTTKernel.R00538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00538

namespace NOTTKernel.R00538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00538

namespace NOTTKernel.R00538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB016))
end NOTTKernel.R00538

namespace NOTTKernel.R00538
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00538
