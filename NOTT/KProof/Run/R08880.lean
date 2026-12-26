import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08880
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,23,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨2228793840000000000,22293978482731360270320,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,4,13,29,4,17,46],[[860720492909077268832000000,0,3,4],[36785361975023706408000000,0,5,6],[429846962827281592320000000,15],[4182259766839127064000000000,1,7],[7550103411414345600000000,1,0],[7550103411414345600000000,1,1],[7550103411414345600000000,1,2],[7550103411414345600000000,1,3],[7550103411414345600000000,1,4],[7550103411414345600000000,1,5],[7550103411414345600000000,1,6],[1,33,5,0,12895408884818447769600000000000],[1,34,5,1,12895408884818447769600000000000],[1,33,7,0,12895408884818447769600000000000],[1,34,7,1,4298469628272815923200000000000],[1,33,15,0,12895408884818447769600000000000],[1,34,15,1,2579081776963689553920000000000],[1,33,21,0,12895408884818447769600000000000],[1,34,21,1,12895408884818447769600000000000],[1,33,23,0,25790817769636895539200000000000],[1,34,23,1,6447704442409223884800000000000],[1,33,31,0,38686226654455343308800000000000],[1,34,31,1,4298469628272815923200000000000],[1,33,47,0,12895408884818447769600000000000],[1,34,47,1,1842201269259778252800000000000],[1,33,63,0,51581635539273791078400000000000],[1,34,63,1,3223852221204611942400000000000],[1,33,87,0,25790817769636895539200000000000],[1,34,87,1,6447704442409223884800000000000],[1,33,95,0,64477044424092238848000000000000],[1,34,95,1,4959772648007095296000000000000],[1,33,127,0,116058679963366029926400000000000],[1,34,127,1,4002023447012621721600000000000],[1,33,215,0,25790817769636895539200000000000],[1,34,215,1,6447704442409223884800000000000],[1,33,223,0,90267862193729134387200000000000],[1,34,223,1,5309874246689949081600000000000],[1,33,255,0,206326542157095164313600000000000],[1,34,255,1,4485359612110764441600000000000]]⟩
def wire : List Int := (([8,7,-1188484617632,20,0,0,0,190018045398,0,0,1,1,0,189679292514,0,1,0,338752884,2,1,0,189679292514,0,1,0,338752884,3,2,1,189340539630,0,2,2,677505768,1,677505768,5,2,1,189340539630,-5785823997440,1,1,677505768,7,3,1,189001786746] ++ [-1928607999147,2,5,1016258652,3,1016258652,11,3,1,189001786746,0,1,3,1016258652,15,4,1,188663033862,-1157164799488,2,11,1355011536,7,1355011536,21,3,1,189001786746,-5785823997440,1,5,3862838188800,23,4,1,188663033862,-2892911998720,2,21,1355011536,7,3863176941684,31,5,1,188324280978,-1928607999147,2]) ++ ([23,1693764420,15,1693764420,43,4,1,188663033862,0,1,11,1355011536,47,5,1,188324280978,-826546285349,2,43,1693764420,15,1693764420,63,6,1,187985528094,-1446455999360,2,47,2032517304,31,2032517304,87,5,1,188324280978,-2892911998720,1,23,166739814507,95,6,1,187985528094,-2225316922093,2,87,2032517304] ++ [31,167078567391,127,7,1,187646775210,-1795600550930,2,95,2371270188,63,2371270188,215,6,1,677505768,-2892911998720,1,87,1125880651260,223,7,1,338752884,-2382398116593,2,215,2371270188,95,1313527426470,255,8,1,0,-2012460520849,2,223,2710023072,127,1501174201680]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,215,223,255],20,255,-1188484617632,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,190018045398,0,1488397310193,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,215,223,255]⟩] [⟨1,189679292514,0,1488058557309,[(0, 338752884)],[1,3,5,7,11,15,21,23,31,43,47,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,189679292514,0,1488058557309,[(0, 338752884)],[2,3,7,11,15,23,31,43,47,63,87,95,127,215,223,255]⟩] [⟨3,189340539630,0,1487381051541,[(2, 677505768),(1, 677505768)],[3,7,11,15,23,31,43,47,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,189340539630,-5785823997440,1487381051541,[(1, 677505768)],[5,7,15,21,23,31,47,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,189001786746,-1928607999147,1486364792889,[(5, 1016258652),(3, 1016258652)],[7,15,23,31,47,63,87,95,127,215,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,189001786746,0,1486364792889,[(3, 1016258652)],[11,15,31,43,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,188663033862,-1157164799488,1485009781353,[(11, 1355011536),(7, 1355011536)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,189001786746,-5785823997440,1299056770563,[(5, 3862838188800)],[21,23,31,63,87,95,127,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,188663033862,-2892911998720,1297701759027,[(21, 1355011536),(7, 3863176941684)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,188324280978,-1928607999147,1483316016933,[(23, 1693764420),(15, 1693764420)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,188663033862,0,1507271753592,[(11, 1355011536)],[43,47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,188324280978,-826546285349,1505577989172,[(43, 1693764420),(15, 1693764420)],[47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,187985528094,-1446455999360,1503545471868,[(47, 2032517304),(31, 2032517304)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨14,188324280978,-2892911998720,1130961944520,[(23, 166739814507)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,187985528094,-2225316922093,1316237449542,[(87, 2032517304),(31, 167078567391)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,187646775210,-1795600550930,1501174201680,[(95, 2371270188),(63, 2371270188)],[127,255]⟩] (List.replicate 87 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,677505768,-2892911998720,5081293260,[(87, 1125880651260)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,338752884,-2382398116593,2710023072,[(215, 2371270188),(95, 1313527426470)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,-2012460520849,0,[(223, 2710023072),(127, 1501174201680)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,87,95,127,215,223]⟩
def initial : Sparse.Cells := [(19, 46, 15948489979062),(18, 17, 10144308471704),(17, 4, 4305733233612),(16, 29, -37775940733583),(15, 13, -11246766386778),(14, 4, -197789371428),(13, 16, -26597941182256),(12, 7, -14069647268047),(11, 2, -2370194177584),(10, 9, -12560814191079),(9, 4, -864748629456),(8, 1, -3110454167620),(7, 5, -11711309441400),(6, 2, -2372904200656),(5, 3, -9345180298425),(4, 1, -6973292356420),(3, 2, -2374936717960),(2, 1, -1188145864748),(1, 1, -1188145864748),(0, 1, -1188484617632)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩,⟨5,85,[]⟩]
def batchB002 : List Choice := [⟨7,12,[]⟩,⟨11,6,[]⟩,⟨15,6,[]⟩,⟨21,3,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R08880

namespace NOTTKernel.R08880
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08880

namespace NOTTKernel.R08880
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08880

namespace NOTTKernel.R08880
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08880

namespace NOTTKernel.R08880
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08880

namespace NOTTKernel.R08880
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08880

namespace NOTTKernel.R08880
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R08880

namespace NOTTKernel.R08880
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,23,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08880
