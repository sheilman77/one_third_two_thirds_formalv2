import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,31,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029761280641,[],[[29227616473830000,7,5,6],[3538619176309000,12,1,3],[176930958815450000000,25,6,20,157],[42516115200000000,1,0],[42516115200000000,1,1],[42516115200000000,1,2],[42516115200000000,1,3],[42516115200000000,1,4],[42516115200000000,1,5],[42516115200000000,1,6]]⟩
def wire : List Int := (([7,4,-22135163237469,22,0,0,0,3568380456948,0,0,1,1,1,3564128845428,0,1,0,4251611520,2,1,1,25509669119,0,1,0,3542870787829,3,2,1,21258057599,0,2,2,8503223040,1,7085741575658,5,2,1,3559877233908,0,1,1,8503223040,7,3,1,17006446079] ++ [0,2,5,10628612363487,3,12754834560,9,2,1,7824948817675,0,1,1,-8521639944494,11,3,1,4282078029846,0,2,9,10628612363487,3,-12782459916741,13,3,1,7820697206155,0,2,9,12754834560,5,-12782459916741,15,4,1,4277826418326,0,3,13,14171483151316,11,17006446080,7,-17043279888988,21,3]) ++ ([1,3555625622388,0,1,5,12754834560,23,4,1,12754834559,0,2,21,14171483151316,7,17006446080,29,4,1,7816445594635,0,2,21,-17043279888988,13,17006446080,31,5,1,4273574806806,0,3,29,17714353939145,23,-21304099861235,15,21258057600,63,6,1,620109140446,0,1,31,21920793998160,73,3] ++ ([1,7204839677229,0,1,9,1860327421338,75,4,1,3661968889400,0,2,73,14171483151316,11,2480436561784,77,4,1,7200588065709,0,2,73,17006446080,13,2480436561784,79,5,1,3657717277880,0,3,77,17714353939145,75,21258057600,15,3100545702230,93,5,1,7196336454189,0,2,77,21258057600,29,3100545702230] ++ [95,6,1,3653465666360,0,3,93,21257224726974,79,25509669120,31,3720654842676,127,7,1,0,0,2,95,25574259664520,63,4340763983122])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,73,75,77,79,93,95,127],22,127,-22135163237469,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3568380456948,0,8538593411556,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,73,75,77,79,93,95,127]⟩] [⟨1,3564128845428,0,12072960976345,[(0, 4251611520)],[1,3,5,7,9,11,13,15,21,23,29,31,63,73,75,77,79,93,95,127]⟩]) (HAppend.hAppend [⟨2,25509669119,0,4995722623727,[(0, 3542870787829)],[2,3,7,11,15,23,31,63,75,79,95,127]⟩] (HAppend.hAppend [⟨3,21258057599,0,4987219400687,[(2, 8503223040),(1, 7085741575658)],[3,7,11,15,23,31,63,75,79,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3559877233908,0,15603076929614,[(1, 8503223040)],[5,7,13,15,21,23,29,31,63,77,79,93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,17006446079,0,4974464566127,[(5, 10628612363487),(3, 12754834560)],[7,15,23,31,63,79,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,7824948817675,0,36928434848449,[(1, -8521639944494)],[9,11,13,15,29,31,63,73,75,77,79,93,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4282078029846,0,26299822484962,[(9, 10628612363487),(3, -12782459916741)],[11,15,31,63,75,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7820697206155,0,40454299190198,[(9, 12754834560),(5, -12782459916741)],[13,15,29,31,63,77,79,93,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4277826418326,0,26282816038882,[(13, 14171483151316),(11, 17006446080),(7, -17043279888988)],[15,31,63,79,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,3555625622388,0,19128941271363,[(5, 12754834560)],[21,23,29,31,63,93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,12754834559,0,4957458120047,[(21, 14171483151316),(7, 17006446080)],[23,31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,7816445594635,0,43975911920427,[(21, -17043279888988),(13, 17006446080)],[29,31,63,93,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,4273574806806,0,26261557981282,[(29, 17714353939145),(23, -21304099861235),(15, 21258057600)],[31,63,95,127]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,620109140446,0,4340763983122,[(31, 21920793998160)],[63,127]⟩] (List.replicate 9 (default : Site))) (HAppend.hAppend [⟨15,7204839677229,0,39792510542556,[(9, 1860327421338)],[73,75,77,79,93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,3661968889400,0,25621027391240,[(73, 14171483151316),(11, 2480436561784)],[75,79,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,7200588065709,0,43314123272785,[(73, 17006446080),(13, 2480436561784)],[77,79,93,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,3657717277880,0,25599769333640,[(77, 17714353939145),(75, 21258057600),(15, 3100545702230)],[79,95,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,7196336454189,0,46831484391494,[(77, 21258057600),(29, 3100545702230)],[93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,3653465666360,0,25574259664520,[(93, 21257224726974),(79, 25509669120),(31, 3720654842676)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(95, 25574259664520),(63, 4340763983122)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,63,73,75,77,79,93,95]⟩
def initial : Sparse.Cells := [(21, 51, 199062289940200),(20, 36, -713387589142202),(19, 6, -184657183976210),(18, 15, -310319382645228),(17, 3, -89359009634990),(16, 4, -86397249629766),(15, 1, -28792224149105),(14, 15, -73334928587148),(13, 15, -402146838559548),(12, 3, -104663585620710),(11, 4, -52984396725986),(10, 1, -22109653568349),(9, 8, -212595583046147),(8, 2, -65544665055533),(7, 3, -79217818317329),(6, 1, -30652551570443),(5, 3, -45097245647193),(4, 1, -22122408402909),(3, 2, -33628959276891),(2, 1, -18592292449640),(1, 1, -22130911625949),(0, 1, -22135163237469)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,36,[]⟩,⟨2,54,[53]⟩]
def batchB002 : List Choice := [⟨3,17,[]⟩,⟨5,10,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00833

namespace NOTTKernel.R00833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00833

namespace NOTTKernel.R00833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00833

namespace NOTTKernel.R00833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00833

namespace NOTTKernel.R00833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00833

namespace NOTTKernel.R00833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00833

namespace NOTTKernel.R00833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00833

namespace NOTTKernel.R00833
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,31,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00833
