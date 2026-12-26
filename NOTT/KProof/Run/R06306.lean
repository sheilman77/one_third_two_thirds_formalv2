import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,15],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003347452822,[],[[309335983454600000,0,1,2],[547536301230100000,0,2,3],[109072937989000000,0,5,6],[73361262010000000,1,4],[1290473286880000000,1,5],[205120733466000000,27,7958],[4782075460000000,1,0],[4782075460000000,1,1],[4782075460000000,1,2],[4782075460000000,1,3],[4782075460000000,1,6]]⟩
def wire : List Int := (([7,6,-5863537456365,19,0,0,0,343895226085,-1230724400796,0,1,1,0,343417018539,-1230724400796,1,0,478207546,2,1,1,343417018539,0,1,0,478207546,3,2,1,342938810993,0,2,2,956415092,1,956415092,5,2,1,342938810993,-1230724400796,1,1,3094316249638,7,3,1,342460603447] ++ [0,2,5,1434622638,3,1434622638,9,2,1,342938810993,-1230724400796,1,1,5476319427393,11,3,1,342460603447,0,2,9,1434622638,3,5476797634939,13,3,1,342460603447,-1230724400796,2,9,3094794457184,5,1434622638,15,4,1,341982395901,0,3,13,1912830184,11,1912830184,7,1912830184,23,4]) ++ ([1,335124477246,0,1,7,29344504804,31,5,1,334646269700,0,2,23,2391037730,15,36680631005,45,4,1,213413274759,-1230724400796,1,13,516189314752,47,5,1,212935067213,0,2,45,2391037730,15,645236643440,63,6,1,205598941012,0,2,47,44016757206,31,774283972128,79,5,1,136383454889] ++ [0,1,15,2118724084950,95,6,1,129047328688,0,2,79,44016757206,31,2324323025962,111,6,1,7336126201,0,2,79,774283972128,47,1233593646072,127,7,1,0,0,3,111,51352883407,95,903331300816,63,1439192587084]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,79,95,111,127],19,127,-5863537456365,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,343895226085,-1230724400796,1934965248379,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,79,95,111,127]⟩] [⟨1,343417018539,-1230724400796,1934487040833,[(0, 478207546)],[1,3,5,7,9,11,13,15,23,31,45,47,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,343417018539,0,1934487040833,[(0, 478207546)],[2,3,7,11,15,23,31,47,63,79,95,111,127]⟩] [⟨3,342938810993,0,1933530625741,[(2, 956415092),(1, 956415092)],[3,7,11,15,23,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,342938810993,-1230724400796,1804961504599,[(1, 3094316249638)],[5,7,13,15,23,31,45,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,342460603447,0,1932096003103,[(5, 1434622638),(3, 1434622638)],[7,15,23,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,342938810993,-1230724400796,1933530625741,[(1, 5476319427393)],[9,11,13,15,31,45,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,342460603447,0,1932096003103,[(9, 1434622638),(3, 5476797634939)],[11,15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,342460603447,-1230724400796,1803526881961,[(9, 3094794457184),(5, 1434622638)],[13,15,31,45,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,341982395901,0,1930183172919,[(13, 1912830184),(11, 1912830184),(7, 1912830184)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,335124477246,0,2215867596942,[(7, 29344504804)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,334646269700,0,2213476559212,[(23, 2391037730),(15, 36680631005)],[31,63,95,127]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,213413274759,-1230724400796,1287337567209,[(13, 516189314752)],[45,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,212935067213,0,1284946529479,[(45, 2391037730),(15, 645236643440)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,205598941012,0,1439192587084,[(47, 44016757206),(31, 774283972128)],[63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,136383454889,0,825636855535,[(15, 2118724084950)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,129047328688,0,903331300816,[(79, 44016757206),(31, 2324323025962)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,7336126201,0,51352883407,[(79, 774283972128),(47, 1233593646072)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 51352883407),(95, 903331300816),(63, 1439192587084)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,45,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(18, 58, 25566008162088),(17, 18, 10242778040247),(16, 19, -2607536089045),(15, 8, 1261281185202),(14, 21, -30379924734708),(13, 10, -9548711382699),(12, 2, -1488323912873),(11, 11, -29788504617477),(10, 3, -14400611284309),(9, 8, -15688511494398),(8, 2, -2520702542377),(7, 3, -1155915596364),(6, 1, -1617464222222),(5, 3, -14488644798721),(4, 1, -3999467399977),(3, 2, -11724205667454),(2, 1, -5863059248819),(1, 1, -7093783649615),(0, 1, -7094261857161)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,66,[39,57]⟩]
def batchB001 : List Choice := [⟨3,30,[]⟩,⟨5,27,[]⟩,⟨7,17,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R06306

namespace NOTTKernel.R06306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06306

namespace NOTTKernel.R06306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06306

namespace NOTTKernel.R06306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06306

namespace NOTTKernel.R06306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06306

namespace NOTTKernel.R06306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06306

namespace NOTTKernel.R06306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R06306

namespace NOTTKernel.R06306
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,15],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06306
