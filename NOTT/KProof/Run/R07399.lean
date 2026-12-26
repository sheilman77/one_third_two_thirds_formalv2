import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,15,5,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007621937121,[],[[742232202553200000,0,0,1],[60577735123900000,0,4,5],[86504503010200000,0,5,6],[3370739931320000,7,0,1],[2240229640550000,7,4,5],[20868464280900000,4,5,6],[16853699656600000000,25,6,20,157],[10888481600000000,1,0],[10888481600000000,1,1],[10888481600000000,1,2],[10888481600000000,1,3],[10888481600000000,1,4],[10888481600000000,1,5],[10888481600000000,1,6]]⟩
def wire : List Int := (([7,1,-5386439818756,22,0,0,0,428475671241,0,0,1,1,1,6533088957,0,1,0,421942582284,2,1,1,779653058210,0,1,0,7071144638563,3,2,1,357710475926,0,2,2,843885164568,1,-702354773938,5,2,1,76317390510,0,1,1,-139568603106,7,3,1,427494777479] ++ [0,2,5,-1053532160907,3,-209352904659,11,3,1,356621627766,0,1,3,3266544480,15,4,1,426405929319,0,2,11,-279137206212,7,4355392640,31,5,1,145613209389,0,1,15,1403963599650,37,3,1,75374621600,0,1,5,608605657969,39,4,1,426552008569,0,2,37,-1404709547876]) ++ ([7,609548426879,47,5,1,425463160409,0,2,39,5444240800,15,610491195789,63,6,1,144670440479,0,2,47,1684756319580,31,5656613460,66,2,1,634982617731,0,1,2,1154385911060,67,3,1,213040035447,0,2,66,1265827746852,3,1299056351539,71,4,1,282824337000,0,2,67,-279137206212] ++ ([7,1443726792018,75,4,1,211951187287,0,2,67,4355392640,11,1443726792018,79,5,1,281735488840,0,3,75,-348921507765,71,5444240800,15,1588397232497,95,6,1,942768910,0,2,79,1684756319580,31,1733067672976,103,5,1,281881568090,0,2,71,610491195789,39,723352202395,111,6,1,280792719930] ++ [0,3,103,6533088960,79,611433964699,47,868022642874,127,7,1,0,0,3,111,1965549039510,95,6599382370,63,1012693083353])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,31,37,39,47,63,66,67,71,75,79,95,103,111,127],22,127,-5386439818756,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,428475671241,0,1655510507374,[],[0,1,2,3,5,7,11,15,31,37,39,47,63,66,67,71,75,79,95,103,111,127]⟩] [⟨1,6533088957,0,1233567925090,[(0, 421942582284)],[1,3,5,7,11,15,31,37,39,47,63,67,71,75,79,95,103,111,127]⟩]) (HAppend.hAppend [⟨2,779653058210,0,2990327799299,[(0, 7071144638563)],[2,3,7,11,15,31,39,47,63,66,67,71,75,79,95,103,111,127]⟩] [⟨3,357710475926,0,2146442634731,[(2, 843885164568),(1, -702354773938)],[3,7,11,15,31,39,47,63,67,71,75,79,95,103,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,76317390510,0,1373136528196,[(1, -139568603106)],[5,7,15,31,37,39,47,63,71,79,95,103,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,427494777479,0,2426668689103,[(5, -1053532160907),(3, -209352904659)],[7,15,31,39,47,63,71,79,95,103,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,356621627766,0,2143176090251,[(3, 3266544480)],[11,15,31,47,63,75,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,426405929319,0,2422313296463,[(11, -279137206212),(7, 4355392640)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,145613209389,0,1018349696813,[(15, 1403963599650)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨9,75374621600,0,1290724782989,[(5, 608605657969)],[37,39,47,63,103,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,426552008569,0,2695434330865,[(37, -1404709547876),(7, 609548426879)],[39,47,63,103,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,425463160409,0,2697449402933,[(39, 5444240800),(15, 610491195789)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,144670440479,0,1012693083353,[(47, 1684756319580),(31, 5656613460)],[63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨13,634982617731,0,2612617333677,[(2, 1154385911060)],[66,67,71,75,79,95,103,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨14,213040035447,0,1346789586825,[(66, 1265827746852),(3, 1299056351539)],[67,71,75,79,95,103,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,282824337000,0,1696799942750,[(67, -279137206212),(7, 1443726792018)],[71,79,95,103,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,211951187287,0,1342434194185,[(67, 4355392640),(11, 1443726792018)],[75,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,281735488840,0,1691355701950,[(75, -348921507765),(71, 5444240800),(15, 1588397232497)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,942768910,0,6599382370,[(79, 1684756319580),(31, 1733067672976)],[95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,281881568090,0,1972082128470,[(71, 610491195789),(39, 723352202395)],[103,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,280792719930,0,1965549039510,[(103, 6533088960),(79, 611433964699),(47, 868022642874)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(111, 1965549039510),(95, 6599382370),(63, 1012693083353)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,31,37,39,47,63,66,67,71,75,79,95,103,111]⟩
def initial : Sparse.Cells := [(21, 70, 67779807403668),(20, 35, -22812571346310),(19, 10, -9885762224030),(18, 21, 22765827586021),(17, 16, -6483926882972),(16, 5, 3333559979643),(15, 6, -2656027923658),(14, 3, 3564769154762),(13, 1, 2839090730867),(12, 14, -15283955415605),(11, 9, -24103360349958),(10, 4, -13786090284686),(9, 1, -4495460181609),(8, 5, -6371685009167),(7, 5, -13391503007417),(6, 2, -3131728937075),(5, 3, -9714565835838),(4, 1, -5104065839578),(3, 2, -3138262026035),(2, 1, 1684704819807),(1, 1, -4964497236472),(0, 1, -5386439818756)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,81,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩]
def batchB003 : List Choice := [⟨5,30,[]⟩,⟨7,3,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,1,[]⟩,⟨37,6,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07399

namespace NOTTKernel.R07399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07399

namespace NOTTKernel.R07399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07399

namespace NOTTKernel.R07399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07399

namespace NOTTKernel.R07399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07399

namespace NOTTKernel.R07399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07399

namespace NOTTKernel.R07399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07399

namespace NOTTKernel.R07399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,15,5,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07399
