import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053031940029,[],[[47562108178060000,7,7,8],[49406136150000000,26,6,5000,37427],[249837925072200000000,26,8,20,177],[58924377810000000,1,0],[58924377810000000,1,1],[58924377810000000,1,2],[58924377810000000,1,3],[58924377810000000,1,4],[58924377810000000,1,5],[58924377810000000,1,6],[58924377810000000,1,7],[58924377810000000,1,8]]⟩
def wire : List Int := (([9,1,-43832468996802,30,0,0,0,5296821122222,0,0,1,1,1,5290928684441,0,1,0,5892437781,2,1,1,5290928684441,0,1,0,5892437781,3,2,1,5285036246660,0,2,2,11784875562,1,11784875562,5,2,1,5285036246660,0,1,1,11784875562,7,3,1,5279143808879] ++ ([0,2,5,17677313343,3,17677313343,11,3,1,6461300007645,0,1,3,-3528791282955,15,4,1,6455407569864,0,2,11,23569751124,7,-4705055043940,21,3,1,5279143808879,0,1,5,17677313343,23,4,1,5273251371098,0,2,21,23569751124,7,23569751124,31,5,1,6449515132083,0,2] ++ [23,-5881318804925,15,29462188905,47,5,1,6449515132083,0,1,15,29462188905,63,6,1,6443622694302,0,2,47,35354626686,31,35354626686,79,5,1,6202484451333,0,1,15,1264615592655,95,6,1,6196592013552,0,2,79,35354626686,31,1517538711186,111,6,1,6196592013552,0,2,79,35354626686])) ++ (([47,1517538711186,127,7,1,6190699575771,0,3,111,41247064467,95,41247064467,63,1770461829717,191,7,1,499363239950,0,1,63,41609816180464,255,8,1,246440121419,0,2,191,2023384948248,127,47554075634816,267,4,1,6214859886226,0,1,11,985760485676,271,5,1,6208967448445,0,2,267,29462188905] ++ [15,1232200607095,287,6,1,6203075010664,0,2,271,35354626686,31,1478640728514,303,6,1,6203075010664,0,2,271,35354626686,47,1478640728514,319,7,1,6197182572883,0,3,303,41247064467,287,41247064467,63,1725080849933,335,6,1,5956044329914,0,2,271,1517538711186,79,1478640728514,351,7,1,5950151892133]) ++ ([0,3,335,41247064467,287,1770461829717,95,1725080849933,367,7,1,5950151892133,0,3,335,41247064467,303,1770461829717,111,1725080849933,383,8,1,5944259454352,0,4,367,47139502248,351,47139502248,319,2023384948248,127,1971520971352,447,8,1,252923118531,0,2,319,47554075634816,191,1971520971352,511,9,1,0] ++ [0,3,447,2276308066779,383,53498335089168,255,2217961092771])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,267,271,287,303,319,335,351,367,383,447,511],30,511,-43832468996802,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5296821122222,0,40064122421054,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,267,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,5290928684441,0,40058229983273,[(0, 5892437781)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,267,271,287,303,319,335,351,367,383,447,511]⟩] [⟨2,5290928684441,0,40058229983273,[(0, 5892437781)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,267,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5285036246660,0,40046445107711,[(2, 11784875562),(1, 11784875562)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,267,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5285036246660,0,40046445107711,[(1, 11784875562)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5279143808879,0,40028767794368,[(5, 17677313343),(3, 17677313343)],[7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6461300007645,0,45939548788198,[(3, -3528791282955)],[11,15,31,47,63,79,95,111,127,191,255,267,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6455407569864,0,45915979037074,[(11, 23569751124),(7, -4705055043940)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5279143808879,0,40028767794368,[(5, 17677313343)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5273251371098,0,40005198043244,[(21, 23569751124),(7, 23569751124)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6449515132083,0,45886516848169,[(23, -5881318804925),(15, 29462188905)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,6449515132083,0,45886516848169,[(15, 29462188905)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6443622694302,0,45851162221483,[(47, 35354626686),(31, 35354626686)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6202484451333,0,49848638418740,[(15, 1264615592655)],[79,95,111,127,255,335,351,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,6196592013552,0,49813283792054,[(79, 35354626686),(31, 1517538711186)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6196592013552,0,49813283792054,[(79, 35354626686),(47, 1517538711186)],[111,127,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,6190699575771,0,49772036727587,[(111, 41247064467),(95, 41247064467),(63, 1770461829717)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,499363239950,0,4241346041019,[(63, 41609816180464)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,246440121419,0,2217961092771,[(191, 2023384948248),(127, 47554075634816)],[255,511]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6214859886226,0,49936447581653,[(11, 985760485676)],[267,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,6208967448445,0,49906985392748,[(267, 29462188905),(15, 1232200607095)],[271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6203075010664,0,49871630766062,[(271, 35354626686),(31, 1478640728514)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6203075010664,0,49871630766062,[(271, 35354626686),(47, 1478640728514)],[303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6197182572883,0,49830383701595,[(303, 41247064467),(287, 41247064467),(63, 1725080849933)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5956044329914,0,53586721655883,[(271, 1517538711186),(79, 1478640728514)],[335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,5950151892133,0,53545474591416,[(335, 41247064467),(287, 1770461829717),(95, 1725080849933)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5950151892133,0,53545474591416,[(335, 41247064467),(303, 1770461829717),(111, 1725080849933)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5944259454352,0,53498335089168,[(367, 47139502248),(351, 47139502248),(319, 2023384948248),(127, 1971520971352)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,252923118531,0,2276308066779,[(319, 47554075634816),(191, 1971520971352)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 2276308066779),(383, 53498335089168),(255, 2217961092771)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,267,271,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(29, 264, 1511735669211176),(28, 56, -34236396886378),(27, 156, -7005359922359976),(26, 34, -1528517422748128),(25, 42, -1899789441662064),(24, 12, -542449734309540),(23, 42, -1963523357295564),(22, 12, -559000789919790),(21, 16, -751705680701402),(20, 7, -326642252220939),(19, 2, -92715644961476),(18, 52, -37215514016394),(17, 14, -95585509852014),(16, 38, -1777012267562860),(15, 10, -466058213748336),(14, 14, -658607512599260),(13, 5, -233823456709473),(12, 14, -678122936378510),(11, 5, -239999223728223),(10, 9, -438618677423891),(9, 4, -175094178475968),(8, 1, -43797114370116),(7, 5, -240146534672748),(6, 2, -94687165932828),(5, 3, -131391343110348),(4, 1, -43814791683459),(3, 2, -87629583366918),(2, 1, -43826576559021),(1, 1, -43826576559021),(0, 1, -43832468996802)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[1]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07154

namespace NOTTKernel.R07154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07154

namespace NOTTKernel.R07154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07154

namespace NOTTKernel.R07154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07154

namespace NOTTKernel.R07154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07154

namespace NOTTKernel.R07154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07154

namespace NOTTKernel.R07154
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07154
