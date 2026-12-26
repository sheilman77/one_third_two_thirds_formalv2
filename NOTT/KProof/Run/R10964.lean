import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,15,15,31,15],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218458780077023168693888,[],[[15218903901542957025731500000,4,5,6],[5043148216372993332740470000,7,6,7],[459539392541400000,24,7,1214711769170000,9492800247880647],[4683763633778960867360000000,1,0],[4683763633778960867360000000,1,1],[4683763633778960867360000000,1,2],[4683763633778960867360000000,1,3],[4683763633778960867360000000,1,4],[4683763633778960867360000000,1,5],[4683763633778960867360000000,1,6],[4683763633778960867360000000,1,7]]⟩
def wire : List Int := (([8,0,-33357918067112,18,0,0,1,4626240839076,0,0,1,1,1,4622384974868,0,1,0,3855864208,3,2,1,4618529110660,0,1,1,7711728416,5,2,1,4618529110660,0,1,1,7711728416,7,3,1,4614673246452,0,2,5,11567592624,3,11567592624,11,3,1,4614673246452] ++ [0,1,3,11567592624,15,4,1,5733938228036,0,2,11,-4477059926336,7,-4477059926336,31,5,1,5821292166199,0,1,15,-436769690815,47,5,1,4385990660763,0,1,15,6739737836365,63,6,1,4473344598926,0,2,47,-524123628978,31,8087685403638,95,6,1,1795473183004,0,1,31,24154913899170]) ++ ([127,7,1,447525615731,0,2,95,9435632970911,63,28180732882365,143,5,1,5286412612305,0,1,15,2237628078655,159,6,1,5373766550468,0,2,143,-524123628978,31,2685153694386,175,6,1,3938465045032,0,2,143,8087685403638,47,2685153694386,191,7,1,4025818983195,0,3,175,-611477567141,159,9435632970911] ++ [63,3132679310117,223,7,1,1347947567273,0,2,159,28180732882365,95,3132679310117,255,8,1,0,0,3,223,10783580538184,191,32206551865560,127,3580204925848]))
def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,95,127,143,159,175,191,223,255],18,255,-33357918067112,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4626240839076,0,32280057364026,[],[0,1,3,5,7,11,15,31,47,63,95,127,143,159,175,191,223,255]⟩] [⟨1,4622384974868,0,32276201499818,[(0, 3855864208)],[1,3,5,7,11,15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,4618529110660,0,32268489771402,[(1, 7711728416)],[3,7,11,15,31,47,63,95,127,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,4618529110660,0,32268489771402,[(1, 7711728416)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4614673246452,0,32256922178778,[(5, 11567592624),(3, 11567592624)],[7,15,31,47,63,95,127,143,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,4614673246452,0,32256922178778,[(3, 11567592624)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5733938228036,0,36733982105114,[(11, -4477059926336),(7, -4477059926336)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5821292166199,0,37170751795929,[(15, -436769690815)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,4385990660763,0,31236814179235,[(15, 6739737836365)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4473344598926,0,31760937808213,[(47, -524123628978),(31, 8087685403638)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,1795473183004,0,13015837896759,[(31, 24154913899170)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,447525615731,0,3580204925848,[(95, 9435632970911),(63, 28180732882365)],[127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,5286412612305,0,38440189791571,[(15, 2237628078655)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5373766550468,0,38964313420549,[(143, -524123628978),(31, 2685153694386)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,3938465045032,0,31595074298419,[(143, 8087685403638),(47, 2685153694386)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,4025818983195,0,32206551865560,[(175, -611477567141),(159, 9435632970911),(63, 3132679310117)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,1347947567273,0,10783580538184,[(159, 28180732882365),(95, 3132679310117)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 10783580538184),(191, 32206551865560),(127, 3580204925848)],[255]⟩]))))))).toArray,[0,1,3,5,7,11,15,31,47,63,95,127,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(17, 36, 103910391905964),(16, 9, -78784052064450),(15, 18, -496136292104772),(14, 6, -167620441810068),(13, 6, -214985391489456),(12, 3, -106722644188635),(11, 9, -30161266681182),(10, 3, -42281095799535),(9, 6, -185271467088570),(8, 3, -93216314915505),(7, 3, -114745837497045),(6, 3, -113435528424600),(5, 1, -33334782881864),(4, 2, -66669565763728),(3, 1, -33346350474488),(2, 1, -33346350474488),(1, 1, -33354062202904),(0, 1, -33357918067112)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10964

namespace NOTTKernel.R10964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10964

namespace NOTTKernel.R10964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10964

namespace NOTTKernel.R10964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10964

namespace NOTTKernel.R10964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10964

namespace NOTTKernel.R10964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10964

namespace NOTTKernel.R10964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,15,15,31,15],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10964
