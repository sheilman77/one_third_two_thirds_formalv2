import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,5,15,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002154735835,[],[[603518584524300000,0,0,1],[361436916645800000,0,3,4],[10638213453300000,0,5,6],[743270566600000,4,5,6],[11831507405000000000,25,6,20,157],[3078194050000000,1,0],[3078194050000000,1,1],[3078194050000000,1,2],[3078194050000000,1,3],[3078194050000000,1,4],[3078194050000000,1,5],[3078194050000000,1,6]]⟩
def wire : List Int := (([7,1,-5121761703128,18,0,0,0,238784883933,0,0,1,1,1,238477064528,0,1,0,307819405,2,1,1,238477064528,0,1,0,6035493664648,3,2,1,238169245123,0,2,2,615638810,1,615638810,5,2,1,238169245123,0,1,1,615638810,7,3,1,237861425718] ++ [0,2,5,923458215,3,923458215,10,2,1,238169245123,0,1,2,615638810,11,3,1,237861425718,0,2,10,923458215,3,923458215,15,4,1,238094707286,0,2,11,-933126272,7,-933126272,21,3,1,238402526691,0,1,5,3613669321754,23,4,1,238094707286,0,2]) ++ ([21,1231277620,7,3613436040186,31,5,1,238327988854,0,2,23,-1166407840,15,-1166407840,47,5,1,229813081243,0,1,15,41408130215,63,6,1,230046362811,0,2,47,-1399689408,31,49689756258,85,4,1,8356163880,0,1,21,1026567585777,87,5,1,8048344475,0,2,85,1539097025] ++ [23,1256613948588,95,6,1,8281626043,0,2,87,-1399689408,31,1486660311399,127,7,1,0,0,2,95,57971382301,63,1610324539677]))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,21,23,31,47,63,85,87,95,127],18,127,-5121761703128,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,238784883933,0,1544379076018,[],[0,1,2,3,5,7,10,11,15,21,23,31,47,63,85,87,95,127]⟩] (HAppend.hAppend [⟨1,238477064528,0,1544071256613,[(0, 307819405)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127]⟩] [⟨2,238477064528,0,1544071256613,[(0, 6035493664648)],[2,3,7,10,11,15,23,31,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,238169245123,0,1543455617803,[(2, 615638810),(1, 615638810)],[3,7,11,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,238169245123,0,1543455617803,[(1, 615638810)],[5,7,15,21,23,31,47,63,85,87,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,237861425718,0,1542532159588,[(5, 923458215),(3, 923458215)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨6,238169245123,0,1543455617803,[(2, 615638810)],[10,11,15,31,47,63,95,127]⟩] [⟨7,237861425718,0,1542532159588,[(10, 923458215),(3, 923458215)],[11,15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,238094707286,0,1543465285860,[(11, -933126272),(7, -933126272)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨9,238402526691,0,1084678375695,[(5, 3613669321754)],[21,23,31,63,85,87,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,238094707286,0,1313185641481,[(21, 1231277620),(7, 3613436040186)],[23,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,238327988854,0,1544631693700,[(23, -1166407840),(15, -1166407840)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,229813081243,0,1608924850269,[(15, 41408130215)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,230046362811,0,1610324539677,[(47, -1399689408),(31, 49689756258)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨14,8356163880,0,58110789918,[(21, 1026567585777)],[85,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,8048344475,0,56571692893,[(85, 1539097025),(23, 1256613948588)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,8281626043,0,57971382301,[(87, -1399689408),(31, 1486660311399)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(95, 57971382301),(63, 1610324539677)],[127]⟩])))))).toArray,[1,2,3,5,7,10,11,15,21,23,31,47,63,85,87,95]⟩
def initial : Sparse.Cells := [(17, 31, 8926227695145),(16, 15, 6795428120790),(15, 5, 4557205514163),(14, 1, -480601337382),(13, 16, -24503963794992),(12, 6, -12371081160801),(11, 10, -12621382060323),(10, 4, 9811960168),(9, 1, -1507168923159),(8, 6, -12619529942091),(7, 3, -3289372669608),(6, 1, 914347600330),(5, 3, -9324558514851),(4, 1, -5120838244913),(3, 2, -4206490644583),(2, 1, 913731961520),(1, 1, -5121453883723),(0, 1, -5121761703128)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1]
def hB000P00000_2 : List Nat := [120,121,122,123,124]
def batchB000 : List Choice := [⟨1,127,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,3,[]⟩,⟨3,5,[]⟩,⟨5,32,[24,25,26,27,28,29]⟩,⟨7,6,[]⟩,⟨10,0,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,13,[2,3,4,5,6,7,8]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨85,15,[1,2,3,4,5,6,7,8,9,10,11,12]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R06657

namespace NOTTKernel.R06657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06657

namespace NOTTKernel.R06657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06657

namespace NOTTKernel.R06657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06657

namespace NOTTKernel.R06657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 15, 49364859701886826853135189209922570569044246498201091470787168970412653320950442908760579971101968442095827905910444165115248090385904760643214878899530285005714045456736215156600039195977895571141041934413799385842808275795392626441768898713039810349545008904762997212235615168505711833226225128588506438249755319336793260821062091165733268429486830654372014235363998050187191339257814200345367069485094097010230670213739408164826977952319378728898634164924052417978845444503805969)] 9 26313329824071694509091592193)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 12, 9456059852960924597414202584448807905791281802670414560885008000510207047463701974917376350626460759808335091183185653198832043498525787333153321476788484141628043183277465080209577010233073402559998051432351673946542486132715294126489162354742262054836778038122351201010944174240023014329568316179805199617869854782588414878718620283138472509754132700771599801337607250919835669176665456657)] 3 197163015),(Sparse.frame 127 [(281474976710656, 15, 49364859701886826853135189209922570569044246498201091470787168970412653320950442908760579971101968442095827905910444165115248090385904760643214878899530285005714045456736215156600039195977895571141041934413799385842808275795392626441768898713039810349545008904762997212235615168505711833226225128588506438249755319336793260821062091165733268429486830654372014235363998050187191339257814200345367069485094097010230670213739408164826977952319378728898634164924052417978845444503805969)] 6 3063274759807588359)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 127 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 31 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06657

namespace NOTTKernel.R06657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06657

namespace NOTTKernel.R06657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06657

namespace NOTTKernel.R06657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R06657

namespace NOTTKernel.R06657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,5,15,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06657
