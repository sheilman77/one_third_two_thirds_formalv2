import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006376182631,[],[[797368455430800000,0,3,4],[8852342549000000,7,2,3],[5851158362500000,4,3,4],[10296827753000000,3,5,6,5],[27105491114000000000,5,4,6],[47624791926150000000,25,6,20,157],[9108832330000000,1,0],[9108832330000000,1,1],[9108832330000000,1,2],[9108832330000000,1,3],[9108832330000000,1,4],[9108832330000000,1,5],[9108832330000000,1,6]]⟩
def wire : List Int := (([7,4,-9808945478838,25,0,0,0,958872021150,0,0,1,1,1,1182245755261,0,1,0,-223373734111,2,1,1,989326272319,0,1,0,-30454251169,3,2,1,1222276056241,0,2,2,-465899567844,1,-80060601960,5,2,1,76075643073,0,1,1,2212340224376,7,3,1,116105944053] ++ ([0,2,5,-120090902940,3,3318510336564,9,2,1,2003797900016,0,1,1,-1643104289510,11,3,1,2043828200996,0,2,9,-120090902940,3,-2464656434265,13,3,1,897627787828,0,2,9,3318510336564,5,-2464656434265,15,4,1,937658088808,0,3,13,-160121203920,11,4424680448752,7,-3286208579020,18,2] ++ [1,988456347196,0,1,2,7975424404554,19,3,1,1221406131118,0,2,18,-698849351766,3,7976294329677,23,4,1,115236018930,0,2,19,4424680448752,7,7977164254800,27,4,1,2042958275873,0,2,19,-3286208579020,11,3479700492,31,5,1,936788163685,0,3,27,5530850560940,23,-4107760723775,15,4349625615])) ++ ([35,3,1,1108820845668,0,1,3,340365631719,39,4,1,2650733480,0,2,35,4424680448752,7,453820842292,43,4,1,1930372990423,0,2,35,-3286208579020,11,453820842292,47,5,1,824202878235,0,3,43,5530850560940,39,-4107760723775,15,567276052865,51,4,1,1107950920545,0,2,35,7977164254800] ++ ([19,453820842292,55,5,1,1780808357,0,3,51,5530850560940,39,7978034179923,23,567276052865,59,5,1,1929503065300,0,3,51,-4107760723775,43,4349625615,27,567276052865,63,6,1,823332953112,0,4,59,6637020673128,55,-4929312868530,47,5219550738,31,680731263438,95,6,1,113455210573,0,1,31,4939997718672] ++ [127,7,1,0,0,2,95,794186474011,63,5763330671784])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,95,127],25,127,-9808945478838,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,958872021150,0,3983485928364,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] [⟨1,1182245755261,0,4206859662475,[(0, -223373734111)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩]) (HAppend.hAppend [⟨2,989326272319,0,4967221109759,[(0, -30454251169)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] (HAppend.hAppend [⟨3,1222276056241,0,5433120677603,[(2, -465899567844),(1, -80060601960)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,76075643073,0,1994519438099,[(1, 2212340224376)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,116105944053,0,2114610341039,[(5, -120090902940),(3, 3318510336564)],[7,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2003797900016,0,8896922950942,[(1, -1643104289510)],[9,11,13,15,27,31,43,47,59,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2043828200996,0,10163214267050,[(9, -120090902940),(3, -2464656434265)],[11,15,27,31,43,47,59,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,897627787828,0,5578412614378,[(9, 3318510336564),(5, -2464656434265)],[13,15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,937658088808,0,5738533818298,[(13, -160121203920),(11, 4424680448752),(7, -3286208579020)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,988456347196,0,5127124953105,[(2, 7975424404554)],[18,19,23,27,31,51,55,59,63,95,127]⟩] [⟨11,1221406131118,0,5825974304871,[(18, -698849351766),(3, 7976294329677)],[19,23,27,31,51,55,59,63,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,115236018930,0,1401293856119,[(19, 4424680448752),(7, 7977164254800)],[23,31,55,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2042958275873,0,11265034753623,[(19, -3286208579020),(11, 3479700492)],[27,31,59,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,936788163685,0,5734184192683,[(27, 5530850560940),(23, -4107760723775),(15, 4349625615)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,1108820845668,0,6085469947499,[(3, 340365631719)],[35,39,43,47,51,55,59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,2650733480,0,1660789498747,[(35, 4424680448752),(7, 453820842292)],[39,47,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,1930372990423,0,11299400783462,[(35, -3286208579020),(11, 453820842292)],[43,47,59,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,824202878235,0,5768550222522,[(43, 5530850560940),(39, -4107760723775),(15, 567276052865)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,1107950920545,0,6364868364194,[(35, 7977164254800),(19, 453820842292)],[51,55,59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,1780808357,0,834017803254,[(51, 5530850560940),(39, 7978034179923),(23, 567276052865)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,1929503065300,0,12400351344912,[(51, -4107760723775),(43, 4349625615),(27, 567276052865)],[59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,823332953112,0,5763330671784,[(59, 6637020673128),(55, -4929312868530),(47, 5219550738),(31, 680731263438)],[63,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,113455210573,0,794186474011,[(31, 4939997718672)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(95, 794186474011),(63, 5763330671784)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,95]⟩
def initial : Sparse.Cells := [(24, 90, 76297093485477),(23, 20, -12598037207873),(22, 70, -330421745811750),(21, 16, -142671488137154),(20, 16, 38709045970833),(19, 5, -9449071943471),(18, 18, -156093214119728),(17, 5, -62090408867175),(16, 5, -31246852756087),(15, 2, -19736947849322),(14, 20, -111397991581313),(13, 6, -54018608152898),(12, 6, 8456890648886),(11, 3, -7027915130625),(10, 1, -1863975325453),(9, 8, -74409610105211),(8, 2, -18641548588733),(7, 3, -37142506386689),(6, 1, -11675423502459),(5, 3, -21720728331145),(4, 1, -7819978988573),(3, 2, -20417679112760),(2, 1, -9839399730007),(1, 1, -10032319212949),(0, 1, -9808945478838)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,78,[]⟩]
def batchB001 : List Choice := [⟨2,42,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,33,[]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,8,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R00463

namespace NOTTKernel.R00463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00463

namespace NOTTKernel.R00463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00463

namespace NOTTKernel.R00463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00463

namespace NOTTKernel.R00463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00463

namespace NOTTKernel.R00463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00463

namespace NOTTKernel.R00463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00463

namespace NOTTKernel.R00463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R00463

namespace NOTTKernel.R00463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00463
