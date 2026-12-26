import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,31],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002147387074,[],[[175673783038600000,0,1,2],[781525509999900000,0,2,3],[2955478962230000000,1,5],[1330727125560000000,1,6],[3067695820000000,1,0],[3067695820000000,1,1],[3067695820000000,1,2],[3067695820000000,1,3],[3067695820000000,1,4]]⟩
def wire : List Int := (([7,2,-6488582020929,19,0,0,0,430154456689,0,0,1,1,0,429847687107,0,1,0,306769582,2,1,1,429847687107,0,1,0,306769582,3,2,1,429540917525,0,2,2,613539164,1,613539164,5,2,1,429540917525,0,1,1,1757351369550,7,3,1,429234147943] ++ [0,2,5,920308746,3,920308746,9,2,1,429540917525,0,1,1,7815868639163,11,3,1,429234147943,0,2,9,920308746,3,7816175408745,13,3,1,429234147943,0,2,9,1757658139132,5,920308746,15,4,1,428927378361,0,3,13,1227078328,11,1227078328,7,1227078328,18,2]) ++ ([1,429540917525,0,1,2,613539164,19,3,1,429234147943,0,2,18,920308746,3,920308746,23,4,1,428927378361,0,2,19,1227078328,7,1227078328,27,4,1,428927378361,0,2,19,7816482178327,11,1227078328,31,5,1,428620608779,0,3,27,1533847910,23,1533847910,15,1533847910] ++ [47,5,1,133379482138,0,1,15,1477739481115,63,6,1,133072712556,0,2,47,1840617492,31,1773287377338,95,6,1,295547896223,0,1,31,798436275336,127,7,1,0,0,2,95,2068835273561,63,931508987892]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,95,127],19,127,-6488582020929,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,430154456689,0,2414156782319,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,95,127]⟩] [⟨1,429847687107,0,2413850012737,[(0, 306769582)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,95,127]⟩]) (HAppend.hAppend [⟨2,429847687107,0,2413850012737,[(0, 306769582)],[2,3,7,11,15,18,19,23,27,31,47,63,95,127]⟩] [⟨3,429540917525,0,2413236473573,[(2, 613539164),(1, 613539164)],[3,7,11,15,19,23,27,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,429540917525,0,2413236473573,[(1, 1757351369550)],[5,7,13,15,23,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,429234147943,0,2412316164827,[(5, 920308746),(3, 920308746)],[7,15,23,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,429540917525,0,2413236473573,[(1, 7815868639163)],[9,11,13,15,27,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,429234147943,0,2412316164827,[(9, 920308746),(3, 7816175408745)],[11,15,27,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,429234147943,0,2412316164827,[(9, 1757658139132),(5, 920308746)],[13,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,428927378361,0,2411089086499,[(13, 1227078328),(11, 1227078328),(7, 1227078328)],[15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,429540917525,0,2708477600214,[(2, 613539164)],[18,19,23,27,31,63,95,127]⟩]) (HAppend.hAppend [⟨11,429234147943,0,2707557291468,[(18, 920308746),(3, 920308746)],[19,23,27,31,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,428927378361,0,2706330213140,[(19, 1227078328),(7, 1227078328)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,428927378361,0,2706330213140,[(19, 7816482178327),(11, 1227078328)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,428620608779,0,2704796365230,[(27, 1533847910),(23, 1533847910),(15, 1533847910)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,133379482138,0,933349605384,[(15, 1477739481115)],[47,63,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,133072712556,0,931508987892,[(47, 1840617492),(31, 1773287377338)],[63,127]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,295547896223,0,2068835273561,[(31, 798436275336)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(95, 2068835273561),(63, 931508987892)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,95]⟩
def initial : Sparse.Cells := [(18, 48, 26376975819922),(17, 20, -28531381715726),(16, 28, -12550599596548),(15, 8, -3530964860798),(14, 20, -44500107222446),(13, 6, 7978444649340),(12, 6, -37156348120268),(11, 3, -19460224210311),(10, 1, -6487661712183),(9, 8, -15352880709718),(8, 2, -1644752046103),(7, 3, 3985541089686),(6, 1, 1327593387816),(5, 3, -17703486379925),(4, 1, -4730923881797),(3, 2, -12975323424366),(2, 1, -6488275251347),(1, 1, -6488275251347),(0, 1, -6488582020929)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,47,[]⟩,⟨3,18,[]⟩,⟨5,22,[]⟩]
def batchB003 : List Choice := [⟨7,15,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,10,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R02179

namespace NOTTKernel.R02179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02179

namespace NOTTKernel.R02179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02179

namespace NOTTKernel.R02179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02179

namespace NOTTKernel.R02179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02179

namespace NOTTKernel.R02179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02179

namespace NOTTKernel.R02179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R02179

namespace NOTTKernel.R02179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,31],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02179
