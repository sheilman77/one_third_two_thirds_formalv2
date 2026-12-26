import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,5,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072273393832,[],[[100432672438900000,3,4,5,4],[44978366378050000,7,5,6],[22579524931320000000,1,7],[2248918318903000000000,5,6,7],[90341742290000000,1,0],[90341742290000000,1,1],[90341742290000000,1,2],[90341742290000000,1,3],[90341742290000000,1,4],[90341742290000000,1,5],[90341742290000000,1,6]]⟩
def wire : List Int := (([8,7,-18594533233831,19,0,0,0,2321191712733,0,0,1,1,0,2312157538504,0,1,0,9034174229,2,1,0,2312157538504,0,1,0,9034174229,3,2,1,2303123364275,0,2,2,18068348458,1,18068348458,5,2,1,5669978979505,0,1,1,-6715642882002,7,3,1,5754347190645] ++ [0,2,5,-253104633420,3,-10353671479110,15,4,1,5745313016416,0,1,7,36136696916,23,4,1,4647583906659,0,1,7,4427053135944,31,5,1,4638549732430,0,2,23,45170871145,15,5533816419930,47,5,1,1124831632445,0,1,15,23102406919855,63,6,1,18068348459,0,2,47,6640579703916]) ++ ([31,27722888303826,69,3,1,5660944805275,0,1,5,27102522690,71,4,1,5745313016415,0,2,69,-337472844560,7,36136696920,79,5,1,5736278842186,0,2,71,45170871145,15,45170871150,87,5,1,4638549732429,0,2,71,5533816419930,23,45170871150,95,6,1,4629515558200,0,3,87,54205045374] ++ [79,6640579703916,31,54205045380,111,6,1,1115797458215,0,2,79,27722888303826,47,54205045380,127,7,1,9034174229,0,3,111,7747342987902,95,32343369687797,63,63239219610,255,8,1,0,0,1,127,72273393832]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,255],19,255,-18594533233831,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2321191712733,0,19588066977706,[],[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,255]⟩] [⟨1,2312157538504,0,19579032803477,[(0, 9034174229)],[1,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2312157538504,0,19579032803477,[(0, 9034174229)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,255]⟩] [⟨3,2303123364275,0,19560964455019,[(2, 18068348458),(1, 18068348458)],[3,7,15,23,31,47,63,71,79,87,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5669978979505,0,29661531300709,[(1, -6715642882002)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5754347190645,0,29914635934129,[(5, -253104633420),(3, -10353671479110)],[7,15,23,31,47,63,71,79,87,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5745313016416,0,29878499237213,[(7, 36136696916)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4647583906659,0,27903571788413,[(7, 4427053135944)],[23,31,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4638549732430,0,27858400917268,[(23, 45170871145),(15, 5533816419930)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1124831632445,0,6776092317358,[(15, 23102406919855)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,18068348459,0,135512613442,[(47, 6640579703916),(31, 27722888303826)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,5660944805275,0,35250202712145,[(5, 27102522690)],[69,71,79,87,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5745313016415,0,35587675556705,[(69, -337472844560),(7, 36136696920)],[71,79,87,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5736278842186,0,35542504685560,[(71, 45170871145),(15, 45170871150)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4638549732429,0,32469848127003,[(71, 5533816419930),(23, 45170871150)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4629515558200,0,32415643081629,[(87, 54205045374),(79, 6640579703916),(31, 54205045380)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1115797458215,0,7819616381734,[(79, 27722888303826),(47, 54205045380)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,9034174229,0,72273393832,[(111, 7747342987902),(95, 32343369687797),(63, 63239219610)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(127, 72273393832)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,69,71,79,87,95,111,127]⟩
def initial : Sparse.Cells := [(18, 39, 313618021224102),(17, 39, 310799358864654),(16, 10, -11629384737297),(15, 20, -438093111299725),(14, 7, -156744066382776),(13, 7, -191871397895000),(12, 4, -108899553128246),(11, 1, -25274039418914),(10, 9, 35611878290226),(9, 3, -13980820105219),(8, 6, -136666370539259),(7, 3, -70115291547700),(6, 3, -83288040864784),(5, 3, -83396450955532),(4, 1, -25301141941604),(3, 2, -37134861422288),(2, 1, -18585499059602),(1, 1, -18585499059602),(0, 1, -18594533233831)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10214

namespace NOTTKernel.R10214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10214

namespace NOTTKernel.R10214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10214

namespace NOTTKernel.R10214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10214

namespace NOTTKernel.R10214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10214

namespace NOTTKernel.R10214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10214

namespace NOTTKernel.R10214
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,5,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10214
