import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,39],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004780735616,[],[[839962307419200000,0,4,5],[87983149977100000,0,6,7],[993563406700000,4,6,7],[710609791970000000,27,8688],[5975919520000000,1,0],[5975919520000000,1,1],[5975919520000000,1,2],[5975919520000000,1,3],[5975919520000000,1,4],[5975919520000000,1,5],[5975919520000000,1,6],[5975919520000000,1,7]]⟩
def wire : List Int := (([8,6,-9294483016593,27,0,0,0,715390527584,-4263658751820,0,1,1,0,714792935632,-4263658751820,1,0,597591952,2,1,1,714792935632,0,1,0,597591952,3,2,1,714195343680,0,2,2,1195183904,1,1195183904,5,2,1,714195343680,-4263658751820,1,1,1195183904,7,3,1,713597751728] ++ ([0,2,5,1792775856,3,1792775856,9,2,1,714195343680,-4263658751820,1,1,1195183904,11,3,1,714321065889,0,2,9,-377166627,3,-377166627,13,3,1,713597751728,-4263658751820,2,9,1792775856,5,1792775856,15,4,1,713723473937,0,3,13,-502888836,11,2390367808,7,-502888836,23,4] ++ [1,713000159776,0,1,7,2390367808,31,5,1,713125881985,0,2,23,-628611045,15,2987959760,39,4,1,713723473937,0,1,7,8399120185356,47,5,1,713849196146,0,2,39,-628611045,15,8398994463147,55,5,1,713125881985,0,2,39,2987959760,23,-628611045,63,6,1,713251604194])) ++ ([0,3,55,-754333254,47,3585551712,31,-754333254,75,4,1,703064525710,0,1,11,45026160716,79,5,1,702466933758,0,2,75,2987959760,15,56282700895,95,6,1,701869341806,0,2,79,3585551712,31,67539241074,111,6,1,702592655967,0,2,79,8398868740938,47,67539241074,127,7] ++ ([1,701995064015,0,3,111,4183143664,95,-880055463,63,78795781253,167,5,1,11728409922,0,1,39,4389806819846,175,6,1,11854132131,0,2,167,-754333254,47,5091801883861,183,6,1,11130817970,0,2,167,3585551712,55,5091801883861,191,7,1,11256540179,0,3,183,-880055463,175,4183143664] ++ [63,5793796947876,239,7,1,597591952,0,2,175,78795781253,111,4913965448105,255,8,1,0,0,3,239,4780735616,191,90052321432,127,5615960512120])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255],27,255,-9294483016593,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,715390527584,-4263658751820,5186321458305,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,714792935632,-4263658751820,5185723866353,[(0, 597591952)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,714792935632,0,5185723866353,[(0, 597591952)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,714195343680,0,5184528682449,[(2, 1195183904),(1, 1195183904)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,714195343680,-4263658751820,5184528682449,[(1, 1195183904)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,713597751728,0,5182735906593,[(5, 1792775856),(3, 1792775856)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,714195343680,-4263658751820,5666302962218,[(1, 1195183904)],[9,11,13,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,714321065889,0,5666680128845,[(9, -377166627),(3, -377166627)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,713597751728,-4263658751820,5674445820428,[(9, 1792775856),(5, 1792775856)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,713723473937,0,5674948709264,[(13, -502888836),(11, 2390367808),(7, -502888836)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,713000159776,0,5180345538785,[(7, 2390367808)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,713125881985,0,5682619697731,[(23, -628611045),(15, 2987959760)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,713723473937,0,4472629003461,[(7, 8399120185356)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,713849196146,0,4986285424795,[(39, -628611045),(15, 8398994463147)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,713125881985,0,5180974149830,[(39, 2987959760),(23, -628611045)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,713251604194,0,5694756293373,[(55, -754333254),(47, 3585551712),(31, -754333254)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,703064525710,0,5621653968129,[(11, 45026160716)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,702466933758,0,5618666008369,[(75, 2987959760),(15, 56282700895)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,701869341806,0,5615080456657,[(79, 3585551712),(31, 67539241074)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,702592655967,0,4918746183721,[(79, 8398868740938),(47, 67539241074)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,701995064015,0,5615960512120,[(111, 4183143664),(95, -880055463),(63, 78795781253)],[127,255]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨21,11728409922,0,82822183615,[(39, 4389806819846)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,11854132131,0,83576516869,[(167, -754333254),(47, 5091801883861)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,11130817970,0,89172265969,[(167, 3585551712),(55, 5091801883861)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,11256540179,0,90052321432,[(183, -880055463),(175, 4183143664),(63, 5793796947876)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,597591952,0,4780735616,[(175, 78795781253),(111, 4913965448105)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 4780735616),(191, 90052321432),(127, 5615960512120)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(26, 159, 282189256013889),(25, 36, 147599994093325),(24, 51, 86992202170709),(23, 9, 10521881495616),(22, 14, 56687351489885),(21, 3, 10494088620963),(20, 72, -361516871997993),(19, 22, -18297738192412),(18, 22, -203004094753638),(17, 11, -101613931140757),(16, 3, -27744123739944),(15, 28, -142493988867449),(14, 6, -30533775083649),(13, 11, -9814294853787),(12, 3, -2675331838575),(11, 11, -102172536333527),(10, 3, -27865521291219),(9, 8, -74329032887253),(8, 2, -27109112433402),(7, 3, -27879202222092),(6, 1, -13556348992557),(5, 3, -27872692394643),(4, 1, -13556348992557),(3, 2, -18585380481474),(2, 1, -9293885424641),(1, 1, -13557544176461),(0, 1, -13558141768413)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,114,[]⟩]
def batchB001 : List Choice := [⟨3,45,[]⟩]
def batchB002 : List Choice := [⟨5,90,[75]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩]
def batchB004 : List Choice := [⟨9,87,[]⟩]
def batchB005 : List Choice := [⟨11,21,[]⟩,⟨13,23,[]⟩,⟨15,8,[]⟩,⟨23,20,[1,2]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,8,[]⟩]
def batchB015 : List Choice := [⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB005 batchB015)))⟩
end NOTTKernel.R05723

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05723

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05723

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05723

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 22, 13523540763182347324311300098045463357332267624704836265378428164148040980331690069484237873487262096309320635002688016802551818156663033249597472039988372658663229581492492931592356078463903320981874648992106227676362134449343808713400413974936155946559341698169578462772613773071716073758455849082700142912390618125652667060475996171159999884314916253510894551249816546340071997678133807363243150480755386286282906564335226347767847240624214493007209830125275117400862592088294621345936602775111591139371959440475148221683465669946479337703835069915224527796685377991017018862980809860387990393299046079881866994600304572947047112320633774731099599192975593259226290589002240953939608917496538862085052464010278239727857804169762473557715152226495581599745611811371782170)] 10 60237864162584566910119902713858)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 22, 13523540763182347324311300098045463357332267624704836265378428164148040980331690069484237873487262096309320635002688016802551818156663033249597472039988372658663229581492492931592356078463903320981874648992106227676362134449343808713400413974936155946559341698169578462772613773071716073758455849082700142912390618125652667060475996171159999884314916253510894551249816546340071997678133807363243150480755386286282906564335226347767847240624214493007209830125275117400862592088294621345936602775111591139371959440475148221683465669946479337703835069915224527796685377991017018862980809860387990393299046079881866994600304572947047112320633774731099599192975593259226290589002240953939608917496538862085052464010278239727857804169762473557715152226495581599745611811371782170)] 5 1671936593688599)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 114 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 18 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05723

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05723

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05723

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05723

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05723

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05723

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05723

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05723

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB005 passB015)))
end NOTTKernel.R05723

namespace NOTTKernel.R05723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05723
