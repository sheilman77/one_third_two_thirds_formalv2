import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,3,5],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002611940874,[],[[412579793204900000,0,0,1],[525123602133200000,0,1,2],[13288418988600000,0,2,3],[7625975355700000,0,3,4],[12798492463800000,0,4,5],[2862725020170000000,1,5],[4353234790000000,1,0],[4353234790000000,1,1],[4353234790000000,1,2],[4353234790000000,1,3],[4353234790000000,1,4]]⟩
def wire : List Int := (([6,3,-5358071810212,22,0,0,0,288449119412,0,0,1,1,1,288013795933,0,1,0,435323479,2,1,1,288013795933,0,1,0,4126233255528,3,2,1,287578472454,0,2,2,870646958,1,870646958,4,1,1,288013795933,0,1,0,5251671344811,5,2,1,287578472454] ++ [0,2,4,870646958,1,5252106668290,6,2,1,287578472454,0,2,4,4126668579007,2,870646958,7,3,1,287143148975,0,3,6,1305970437,5,1305970437,3,1305970437,9,2,1,287578472454,0,1,1,133754836844,11,3,1,287143148975,0,2,9,1305970437,3,134190160323,13,3]) ++ ([1,287143148975,0,2,9,5252541991769,5,1305970437,15,4,1,286707825496,0,3,13,1741293916,11,1741293916,7,1741293916,19,3,1,287143148975,0,1,3,77565723994,23,4,1,286707825496,0,2,19,1741293916,7,78001047473,27,4,1,286707825496,0,2,19,134625483802,11,1741293916] ++ ([31,5,1,286272502017,0,3,27,2176617395,23,2176617395,15,2176617395,37,3,1,1305970437,0,1,5,986802430689,39,4,1,870646958,0,2,37,1741293916,7,1273074932706,45,4,1,870646958,0,2,37,1741293916,13,1273074932706,47,5,1,435323479,0,3,45,2176617395] ++ [39,2176617395,15,1559347434723,55,5,1,435323479,0,2,39,78436370952,23,1431362510085,63,6,1,0,0,3,55,2611940874,47,2611940874,31,1717635012102])))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63],22,63,-5358071810212,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,288449119412,0,1280475431849,[],[0,1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63]⟩] [⟨1,288013795933,0,1280040108370,[(0, 435323479)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63]⟩]) (HAppend.hAppend [⟨2,288013795933,0,1280040108370,[(0, 4126233255528)],[2,3,6,7,11,15,19,23,27,31,39,47,55,63]⟩] [⟨3,287578472454,0,1279169461412,[(2, 870646958),(1, 870646958)],[3,7,11,15,19,23,27,31,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨4,288013795933,0,994202929832,[(0, 5251671344811)],[4,5,6,7,13,15,23,31,37,39,45,47,55,63]⟩] [⟨5,287578472454,0,993332282874,[(4, 870646958),(1, 5252106668290)],[5,7,13,15,23,31,37,39,45,47,55,63]⟩]) (HAppend.hAppend [⟨6,287578472454,0,1279169461412,[(4, 4126668579007),(2, 870646958)],[6,7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend [⟨7,287143148975,0,1277863490975,[(6, 1305970437),(5, 1305970437),(3, 1305970437)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,287578472454,0,1565006639950,[(1, 133754836844)],[9,11,13,15,27,31,45,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,287143148975,0,1563700669513,[(9, 1305970437),(3, 134190160323)],[11,15,27,31,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,287143148975,0,1277863490975,[(9, 5252541991769),(5, 1305970437)],[13,15,31,45,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,286707825496,0,1561959375597,[(13, 1741293916),(11, 1741293916),(7, 1741293916)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,287143148975,0,1435715744875,[(3, 77565723994)],[19,23,27,31,55,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,286707825496,0,1433974450959,[(19, 1741293916),(7, 78001047473)],[23,31,55,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,286707825496,0,1719811629497,[(19, 134625483802),(11, 1741293916)],[27,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,286272502017,0,1717635012102,[(27, 2176617395),(23, 2176617395),(15, 2176617395)],[31,63]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,1305970437,0,6529852185,[(5, 986802430689)],[37,39,45,47,55,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,870646958,0,4788558269,[(37, 1741293916),(7, 1273074932706)],[39,47,55,63]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,870646958,0,4788558269,[(37, 1741293916),(13, 1273074932706)],[45,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,435323479,0,2611940874,[(45, 2176617395),(39, 2176617395),(15, 1559347434723)],[47,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,435323479,0,2611940874,[(39, 78436370952),(23, 1431362510085)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(55, 2611940874),(47, 2611940874),(31, 1717635012102)],[63]⟩]))))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,19,23,27,31,37,39,45,47,55]⟩
def initial : Sparse.Cells := [(21, 66, 21101787265438),(20, 16, 7518440318243),(19, 25, 13846272262464),(18, 5, 5405465256310),(17, 8, 5402820052675),(16, 2, 1762545224492),(15, 25, -43310890193653),(14, 5, -17700056556468),(13, 8, -9962770782728),(12, 2, -6432602299513),(11, 12, -15702478289332),(10, 3, -179787354132),(9, 3, -11541929106307),(8, 1, -5223881649889),(7, 6, -4001657355885),(6, 2, 2789300205880),(5, 2, -211059636886),(4, 1, -106400465401),(3, 2, -6587733747501),(2, 1, -1231838554684),(1, 1, -5357636486733),(0, 1, -5358071810212)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,24,25,52,58,59,60,76,91]
def hB000P00000_2 : List Nat := [101,106]
def batchB000 : List Choice := [⟨1,109,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,16,[]⟩,⟨3,12,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,0,[]⟩,⟨7,0,[]⟩,⟨9,20,[7,17]⟩,⟨11,12,[1,9]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,2,[]⟩,⟨23,0,[]⟩,⟨27,2,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R00034

namespace NOTTKernel.R00034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00034

namespace NOTTKernel.R00034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00034

namespace NOTTKernel.R00034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00034

namespace NOTTKernel.R00034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 18, 7522935509058472092919209841035692366639425291005624836899507092721628016432836564445866764394764421344345836147481425787725106288876860853274131151866989182304465808481236508919636218543337864543844336173162691415212739268444350610636136116698770457099725996262945526938538878896297860565958434374757986470394254534919757305519534231136462438882477181272196556802764805341065793482602479306607087220720910070873945077745638973677953006263472388590177824478639558528705346826118973166816899587652337155273822171728431466759938573305363944344672246636009729788423267960251170131036670902293)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 6, 15735511198018830079726381300665617842915632915328169199204389198233091755398096510632715331476235535524251828482373563730889120226722732025202461617032686153211529778697745167755745596025045013684245)] 2 63515),(Sparse.frame 127 [(562949953421312, 18, 7522935509058472092919209841035692366639425291005624836899507092721628016432836564445866764394764421344345836147481425787725106288876860853274131151866989182304465808481236508919636218543337864543844336173162691415212739268444350610636136116698770457099725996262945526938538878896297860565958434374757986470394254534919757305519534231136462438882477181272196556802764805341065793482602479306607087220720910070873945077745638973677953006263472388590177824478639558528705346826118973166816899587652337155273822171728431466759938573305363944344672246636009729788423267960251170131036670902293)] 6 1117367894259300365)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 109 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 13 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00034

namespace NOTTKernel.R00034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00034

namespace NOTTKernel.R00034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00034

namespace NOTTKernel.R00034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R00034

namespace NOTTKernel.R00034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,3,5],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00034
