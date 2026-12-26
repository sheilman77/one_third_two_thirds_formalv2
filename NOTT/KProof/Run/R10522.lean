import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004920627117,[],[[329740582720700000,0,4,5],[588837803906100000,0,5,6],[4071080668660000,7,0,1],[40710806686600000,6,6],[7029467310000000,1,0],[7029467310000000,1,1],[7029467310000000,1,2],[7029467310000000,1,3],[7029467310000000,1,4],[7029467310000000,1,5],[7029467310000000,1,6]]⟩
def wire : List Int := (([7,7,-6586795178587,18,0,0,0,513215404001,0,0,1,1,0,4217680385,0,1,0,508997723616,2,1,0,919620524136,0,1,0,-406405120135,3,2,1,448483850739,0,2,2,942273346794,1,-888532340708,5,2,1,3514733654,0,1,1,1405893462,7,3,1,447780904008] ++ [0,2,5,-1332798511062,3,2108840193,15,4,1,447077957277,0,1,7,2811786924,31,5,1,446375010546,0,1,15,3514733655,39,4,1,447077957277,0,1,7,3300217614131,47,5,1,446375010546,0,2,39,3514733655,15,3300920560862,63,6,1,445672063815,0,2,47,4217680386]) ++ ([31,4217680386,67,3,1,2811786924,0,1,3,7225394230506,71,4,1,2108840193,0,2,67,2811786924,7,7671066294321,79,5,1,1405893462,0,2,71,3514733655,15,8116738358136,95,6,1,702946731,0,2,79,4217680386,31,8562410421951,103,5,1,1405893462,0,2,71,3300920560862] ++ [39,2228360319075,111,6,1,702946731,0,3,103,4217680386,79,3301623507593,47,2674032382890,127,7,1,0,0,3,111,4920627117,95,4920627117,63,3119704446705]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,67,71,79,95,103,111,127],18,127,-6586795178587,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,513215404001,0,2307853753686,[],[0,1,2,3,5,7,15,31,39,47,63,67,71,79,95,103,111,127]⟩] [⟨1,4217680385,0,1798856030070,[(0, 508997723616)],[1,3,5,7,15,31,39,47,63,67,71,79,95,103,111,127]⟩]) (HAppend.hAppend [⟨2,919620524136,0,4074630834657,[(0, -406405120135)],[2,3,7,15,31,39,47,63,67,71,79,95,103,111,127]⟩] [⟨3,448483850739,0,3132357487863,[(2, 942273346794),(1, -888532340708)],[3,7,15,31,39,47,63,67,71,79,95,103,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3514733654,0,1797450136608,[(1, 1405893462)],[5,7,15,31,39,47,63,71,79,95,103,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,447780904008,0,3130248647670,[(5, -1332798511062),(3, 2108840193)],[7,15,31,39,47,63,71,79,95,103,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,447077957277,0,3127436860746,[(7, 2811786924)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,446375010546,0,3123922127091,[(15, 3514733655)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,447077957277,0,2237498626578,[(7, 3300217614131)],[39,47,63,103,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,446375010546,0,2678953010007,[(39, 3514733655),(15, 3300920560862)],[47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,445672063815,0,3119704446705,[(47, 4217680386),(31, 4217680386)],[63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,2811786924,0,15464828082,[(3, 7225394230506)],[67,71,79,95,103,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2108840193,0,12653041158,[(67, 2811786924),(7, 7671066294321)],[71,79,95,103,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1405893462,0,9138307503,[(71, 3514733655),(15, 8116738358136)],[79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,702946731,0,4920627117,[(79, 4217680386),(31, 8562410421951)],[95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1405893462,0,9138307503,[(71, 3300920560862),(39, 2228360319075)],[103,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,702946731,0,4920627117,[(103, 4217680386),(79, 3301623507593),(47, 2674032382890)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(111, 4920627117),(95, 4920627117),(63, 3119704446705)],[127]⟩])))))).toArray,[3,5,7,15,31,39,47,63,67,71,79,95,103,111]⟩
def initial : Sparse.Cells := [(17, 42, 46305421289681),(16, 22, 46151212096951),(15, 8, 16698232494560),(14, 11, 13301843124973),(13, 8, 7984119994087),(12, 5, 4030125030424),(11, 2, 1433531713405),(10, 9, -41387354647449),(9, 6, -21022064192868),(8, 3, -10521576297399),(7, 3, -20403249578055),(6, 3, -20413793779020),(5, 3, -20422229139792),(4, 1, -6076391561509),(3, 2, -13017256747607),(2, 1, -6993200298722),(1, 1, -6077797454971),(0, 1, -6586795178587)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,46,[32,36,37,39,44,45]⟩]
def batchB001 : List Choice := [⟨5,80,[1,32,35,37,48,51,53,61,63,67,68,70,71,75,78,79]⟩]
def batchB002 : List Choice := [⟨7,29,[15,19,20,22,27,28]⟩,⟨15,16,[6,10,11,14,15]⟩,⟨31,12,[1,5,6,7,9,10,11]⟩,⟨39,5,[1,4]⟩,⟨47,3,[2]⟩,⟨63,3,[1,2]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10522

namespace NOTTKernel.R10522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10522

namespace NOTTKernel.R10522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10522

namespace NOTTKernel.R10522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10522

namespace NOTTKernel.R10522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10522

namespace NOTTKernel.R10522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10522

namespace NOTTKernel.R10522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10522

namespace NOTTKernel.R10522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10522

namespace NOTTKernel.R10522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10522
