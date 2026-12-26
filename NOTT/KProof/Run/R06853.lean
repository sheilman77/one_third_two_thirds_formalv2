import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015399437128,[],[[231274786669200000,4,3,4],[38436260666540000,7,4,5],[1530878199962000000000,5,5,7],[115637393334600000000,25,7,20,173],[19249296410000000,1,0],[19249296410000000,1,1],[19249296410000000,1,2],[19249296410000000,1,3],[19249296410000000,1,4],[19249296410000000,1,5],[19249296410000000,1,6],[19249296410000000,1,7]]⟩
def wire : List Int := (([8,1,-17915578089009,25,0,0,0,2328147303818,0,0,1,1,1,2326222374177,0,1,0,1924929641,2,1,1,2326222374177,0,1,0,1924929641,3,2,1,2492665489232,0,2,2,-332886230110,1,-332886230110,5,2,1,4978876948061,0,1,1,-5305309147768,7,3,1,5145320063116] ++ [0,2,5,-499329345165,3,-7957963721652,11,3,1,9624648204,0,1,3,7449122523084,15,4,1,2662279222088,0,2,11,-10610618295536,7,9932163364112,21,3,1,2322372514896,0,1,5,7969513299495,23,4,1,2488815629951,0,2,21,-665772460220,7,10626017732660,31,5,1,5774788923,0,2]) ++ ([23,12415204205140,15,13282522165825,37,3,1,5758821685150,0,1,5,-2339834211267,39,4,1,5925264800205,0,2,37,-665772460220,7,-3119778948356,47,5,1,3442223959177,0,2,39,12415204205140,15,-3899723685445,53,4,1,3102317251985,0,2,37,10626017732660,21,-3119778948356,55,5,1,3268760367040,0,3] ++ ([53,-832215575275,39,13282522165825,23,-3899723685445,63,6,1,785719526012,0,3,55,14898245046168,47,15939026598990,31,-4679668422534,75,4,1,7699718563,0,1,11,7699718564,79,5,1,2660354292447,0,2,75,-13263272869420,15,9624648205,95,6,1,3849859282,0,2,79,15939026598990,31,11549577846,111,6] ++ [1,3440299029536,0,2,79,-4679668422534,47,11549577846,127,7,1,783794596371,0,3,111,18595531032155,95,-5459613159623,63,13474507487,183,6,1,2484965770669,0,1,55,4702767578226,191,7,1,1924929641,0,2,183,17381285887196,63,5486562174597,255,8,1,0,0,2,191,15399437128,127,6270356770968])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,183,191,255],25,255,-17915578089009,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2328147303818,0,10612358282094,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,183,191,255]⟩] [⟨1,2326222374177,0,10610433352453,[(0, 1924929641)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,2326222374177,0,10610433352453,[(0, 1924929641)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,2492665489232,0,10943319582563,[(2, -332886230110),(1, -332886230110)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4978876948061,0,20541238233606,[(1, -5305309147768)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5145320063116,0,23863515126991,[(5, -499329345165),(3, -7957963721652)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,9624648204,0,3494197059479,[(3, 7449122523084)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2662279222088,0,14104815355016,[(11, -10610618295536),(7, 9932163364112)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2322372514896,0,12571724934111,[(5, 7969513299495)],[21,23,31,53,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2488815629951,0,13237497394331,[(21, -665772460220),(7, 10626017732660)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5774788923,0,822293189191,[(23, 12415204205140),(15, 13282522165825)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,5758821685150,0,30194008815278,[(5, -2339834211267)],[37,39,47,53,55,63,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,5925264800205,0,33682728823718,[(37, -665772460220),(7, -3119778948356)],[39,47,55,63,111,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3442223959177,0,21440988210715,[(39, 12415204205140),(15, -3899723685445)],[47,63,111,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,3102317251985,0,19567991082618,[(37, 10626017732660),(21, -3119778948356)],[53,55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3268760367040,0,20400206657893,[(53, -832215575275),(39, 13282522165825),(23, -3899723685445)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,785719526012,0,5501961611725,[(55, 14898245046168),(47, 15939026598990),(31, -4679668422534)],[63,127,191,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨17,7699718563,0,3486497340915,[(11, 7699718564)],[75,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2660354292447,0,16749770210335,[(75, -13263272869420),(15, 9624648205)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3849859282,0,810743611345,[(79, 15939026598990),(31, 11549577846)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,3440299029536,0,24865887803123,[(79, -4679668422534),(47, 11549577846)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,783794596371,0,6270356770968,[(111, 18595531032155),(95, -5459613159623),(63, 13474507487)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨22,2484965770669,0,17396685324324,[(55, 4702767578226)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,1924929641,0,15399437128,[(183, 17381285887196),(63, 5486562174597)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 15399437128),(127, 6270356770968)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(24, 98, 147335969042972),(23, 38, 82225321953948),(22, 10, -122283238031204),(21, 60, -311695937779920),(20, 16, -340554351067686),(19, 16, -58765519106858),(18, 7, -137204734899560),(17, 2, -21579434295660),(16, 28, -122928039775524),(15, 10, -169310913813464),(14, 2, -33302006741740),(13, 9, -170695883411002),(12, 4, -111711203698252),(11, 1, -25558796518403),(10, 9, -33237916600842),(9, 4, -60164466144442),(8, 1, -15249449007641),(7, 5, -89146878106085),(6, 2, -21594833732788),(5, 3, -76127297874561),(4, 1, -23218962307136),(3, 2, -36493078778956),(2, 1, -17913653159368),(1, 1, -17913653159368),(0, 1, -17915578089009)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,30,[]⟩,⟨2,34,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,8,[]⟩,⟨7,8,[]⟩,⟨11,25,[]⟩,⟨15,6,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,6,[]⟩,⟨79,2,[]⟩]
def batchB018 : List Choice := [⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB018))⟩
end NOTTKernel.R06853

namespace NOTTKernel.R06853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06853

namespace NOTTKernel.R06853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06853

namespace NOTTKernel.R06853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06853

namespace NOTTKernel.R06853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06853

namespace NOTTKernel.R06853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06853

namespace NOTTKernel.R06853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06853

namespace NOTTKernel.R06853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB018))
end NOTTKernel.R06853

namespace NOTTKernel.R06853
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06853
