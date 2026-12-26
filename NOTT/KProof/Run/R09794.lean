import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,3,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003149534277,[],[[412949414239300000,0,1,2],[559540813290200000,0,3,4],[44432398060000000,1,5],[2715543518360000000,1,6],[4499334680000000,1,0],[4499334680000000,1,1],[4499334680000000,1,2],[4499334680000000,1,3],[4499334680000000,1,4]]⟩
def wire : List Int := (([7,7,-5557905075193,19,0,0,0,278247258982,0,0,1,1,0,277797325514,0,1,0,449933468,2,1,0,277797325514,0,1,0,449933468,3,2,1,277347392046,0,2,2,899866936,1,899866936,5,2,1,277347392046,0,1,1,4130394009329,7,3,1,276897458578] ++ [0,2,5,1349800404,3,1349800404,13,3,1,276897458578,0,1,5,1349800404,15,4,1,276447525110,0,2,13,1799733872,7,1799733872,19,3,1,276897458578,0,1,3,5596757933306,23,4,1,276447525110,0,2,19,1799733872,7,5597207866774,31,5,1,275997591642,0,2]) ++ ([23,2249667340,15,2249667340,35,3,1,272904152240,0,1,3,13329719418,39,4,1,272454218772,0,2,35,1799733872,7,17772959224,47,5,1,272004285304,0,2,39,2249667340,15,22216199030,51,4,1,272454218772,0,2,35,5597207866774,19,17772959224,55,5,1,272004285304,0,3] ++ [51,2249667340,39,5597657800242,23,22216199030,63,6,1,271554351836,0,3,55,2699600808,47,2699600808,31,26659438836,95,6,1,4443239806,0,1,31,1629326111016,127,7,1,0,0,2,95,31102678642,63,1900880462852]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,95,127],19,127,-5557905075193,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,278247258982,0,1667177791678,[],[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,95,127]⟩] [⟨1,277797325514,0,1666727858210,[(0, 449933468)],[1,3,5,7,13,15,19,23,31,35,39,47,51,55,63,95,127]⟩]) (HAppend.hAppend [⟨2,277797325514,0,1666727858210,[(0, 449933468)],[2,3,7,15,19,23,31,35,39,47,51,55,63,95,127]⟩] [⟨3,277347392046,0,1665827991274,[(2, 899866936),(1, 899866936)],[3,7,15,19,23,31,35,39,47,51,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,277347392046,0,1665827991274,[(1, 4130394009329)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,276897458578,0,1664478190870,[(5, 1349800404),(3, 1349800404)],[7,15,23,31,39,47,55,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,276897458578,0,1664478190870,[(5, 1349800404)],[13,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,276447525110,0,1662678456998,[(13, 1799733872),(7, 1799733872)],[15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,276897458578,0,1664478190870,[(3, 5596757933306)],[19,23,31,51,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,276447525110,0,1662678456998,[(19, 1799733872),(7, 5597207866774)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,275997591642,0,1660428789658,[(23, 2249667340),(15, 2249667340)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,272904152240,0,1907629464872,[(3, 13329719418)],[35,39,47,51,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,272454218772,0,1905829731000,[(35, 1799733872),(7, 17772959224)],[39,47,55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,272004285304,0,1903580063660,[(39, 2249667340),(15, 22216199030)],[47,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,272454218772,0,1905829731000,[(35, 5597207866774),(19, 17772959224)],[51,55,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,272004285304,0,1903580063660,[(51, 2249667340),(39, 5597657800242),(23, 22216199030)],[55,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,271554351836,0,1900880462852,[(55, 2699600808),(47, 2699600808),(31, 26659438836)],[63,127]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,4443239806,0,31102678642,[(31, 1629326111016)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(95, 31102678642),(63, 1900880462852)],[127]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,35,39,47,51,55,63,95]⟩
def initial : Sparse.Cells := [(18, 41, 28570255544282),(17, 9, 5069053432276),(16, 32, -37606896807036),(15, 14, 9106135582258),(14, 4, 223915858288),(13, 9, -37420176590534),(12, 5, -23565655046088),(11, 2, -11086451110742),(10, 9, -9594881566868),(9, 5, 4339506104338),(8, 2, 80405317034),(7, 4, -13954634677266),(6, 1, -1425711331992),(5, 3, -12536122280762),(4, 1, -1427061132396),(3, 2, -11113110549578),(2, 1, -5557455141725),(1, 1, -5557455141725),(0, 1, -5557905075193)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,74,[1,29,41,52,53,71]⟩]
def batchB001 : List Choice := [⟨5,22,[]⟩,⟨7,15,[6,14]⟩,⟨13,7,[]⟩,⟨15,5,[1,4]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,16,[13]⟩,⟨39,7,[4]⟩,⟨47,2,[1]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09794

namespace NOTTKernel.R09794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09794

namespace NOTTKernel.R09794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09794

namespace NOTTKernel.R09794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09794

namespace NOTTKernel.R09794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09794

namespace NOTTKernel.R09794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09794

namespace NOTTKernel.R09794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09794

namespace NOTTKernel.R09794
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,3,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09794
