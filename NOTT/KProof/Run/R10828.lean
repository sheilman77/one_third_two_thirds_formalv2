import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,0,3,3,15,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002238939969,[],[[751842753101300000,0,1,2],[95632384241900000,0,3,4],[7626243132840000,8,1,2],[5669494266680000000,1,5],[1963145837500000000,1,6],[3198485670000000,1,0],[3198485670000000,1,1],[3198485670000000,1,2],[3198485670000000,1,3],[3198485670000000,1,4]]⟩
def wire : List Int := (([7,3,-7762002866155,16,0,0,0,764863253253,0,0,1,1,1,764543404686,0,1,0,319848567,3,2,1,1599242835,0,1,1,1525888323702,4,1,1,1527167717970,0,1,0,6756123066296,5,2,1,1526847869403,0,2,4,639697134,1,5993818601579,7,3,1,763903707552] ++ [0,2,5,2288832485553,3,-2286913394151,11,3,1,1279394268,0,1,3,959545701,15,4,1,763583858985,0,2,11,-3049217858868,7,1279394268,19,3,1,1279394268,0,1,3,957283388120,23,4,1,763583858985,0,2,19,-3049217858868,7,957603236687,27,4,1,959545701,0,2]) ++ ([19,1279394268,11,1279394268,31,5,1,763264010418,0,3,27,-3811522323585,23,1599242835,15,1599242835,47,5,1,196634432317,0,1,15,2834747133340,63,6,1,196314583750,0,2,47,1919091402,31,3401696560008,95,6,1,566949426668,0,1,31,1177887502500,127,7,1,0,0,2] ++ [95,3968645986676,63,1374202086250]))
def view : Image := ⟨[0,1,3,4,5,7,11,15,19,23,27,31,47,63,95,127],16,127,-7762002866155,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,764863253253,0,2492823434911,[],[0,1,3,4,5,7,11,15,19,23,27,31,47,63,95,127]⟩] (HAppend.hAppend [⟨1,764543404686,0,2492503586344,[(0, 319848567)],[1,3,5,7,11,15,19,23,27,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨2,1599242835,0,966615262642,[(1, 1525888323702)],[3,7,11,15,19,23,27,31,47,63,95,127]⟩] [⟨3,1527167717970,0,6501619887947,[(0, 6756123066296)],[4,5,7,15,23,31,47,63,95,127]⟩]) (HAppend.hAppend [⟨4,1526847869403,0,6500980190813,[(4, 639697134),(1, 5993818601579)],[5,7,15,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,763903707552,0,4212147705260,[(5, 2288832485553),(3, -2286913394151)],[7,15,23,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1279394268,0,965655716941,[(3, 959545701)],[11,15,27,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,763583858985,0,4210868310992,[(11, -3049217858868),(7, 1279394268)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,1279394268,0,965655716941,[(3, 957283388120)],[19,23,27,31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,763583858985,0,4777497889093,[(19, -3049217858868),(7, 957603236687)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,959545701,0,964376322673,[(19, 1279394268),(11, 1279394268)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,763264010418,0,4775898646258,[(27, -3811522323585),(23, 1599242835),(15, 1599242835)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,196634432317,0,1376121177652,[(15, 2834747133340)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,196314583750,0,1374202086250,[(47, 1919091402),(31, 3401696560008)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,566949426668,0,3968645986676,[(31, 1177887502500)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(95, 3968645986676),(63, 1374202086250)],[127]⟩])))))).toArray,[1,3,4,5,7,11,15,19,23,27,31,47,63,95]⟩
def initial : Sparse.Cells := [(15, 24, 5484496298280),(14, 10, -35513592895057),(13, 14, -17927199880923),(12, 4, -4659373926554),(11, 10, -47292467920057),(10, 2, -11510787665415),(9, 4, -12173067090238),(8, 1, -5278511305766),(7, 4, -15998362459914),(6, 1, -6234835148185),(5, 3, -6718147635665),(4, 2, -2773104518734),(3, 1, -1005879799859),(2, 1, -6235794693886),(1, 1, -7761683017588),(0, 1, -7762002866155)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,64,[]⟩]
def batchB001 : List Choice := [⟨3,43,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,14,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,0,[]⟩,⟨27,4,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R10828

namespace NOTTKernel.R10828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10828

namespace NOTTKernel.R10828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10828

namespace NOTTKernel.R10828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10828

namespace NOTTKernel.R10828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10828

namespace NOTTKernel.R10828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10828

namespace NOTTKernel.R10828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R10828

namespace NOTTKernel.R10828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,0,3,3,15,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10828
