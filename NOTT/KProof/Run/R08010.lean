import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024397574760,[],[[49494949494950000,8,6,7],[252525252525250000000,25,7,20,173],[30496968450000000,1,0],[30496968450000000,1,1],[30496968450000000,1,2],[30496968450000000,1,3],[30496968450000000,1,4],[30496968450000000,1,5],[30496968450000000,1,6],[30496968450000000,1,7]]⟩
def wire : List Int := ([8,1,-35606995050643,14,0,0,0,5074902625265,0,0,1,1,1,5071852928420,0,1,0,3049696845,2,1,1,5071852928420,0,1,0,3049696845,3,2,1,5068803231575,0,2,2,6099393690,1,6099393690,5,2,1,5068803231575,0,1,1,6099393690,7,3,1,5065753534730] ++ ([0,2,5,9149090535,3,9149090535,15,4,1,5062703837885,0,1,7,12198787380,31,5,1,5059654141040,0,1,15,15248484225,63,6,1,5056604444195,0,1,31,18298181070,127,7,1,104059797855,0,1,63,34667812524380,143,5,1,4958644040030,0,1,15,520298989275,159,6] ++ [1,4955594343185,0,2,143,18298181070,31,624358787130,191,7,1,4952544646340,0,2,159,21347877915,63,728418584985,255,8,1,0,0,2,191,39620357170720,127,832478382840]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,143,159,191,255],14,255,-35606995050643,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5074902625265,0,35564334540965,[],[0,1,2,3,5,7,15,31,63,127,143,159,191,255]⟩] (HAppend.hAppend [⟨1,5071852928420,0,35561284844120,[(0, 3049696845)],[1,3,5,7,15,31,63,127,143,159,191,255]⟩] [⟨2,5071852928420,0,35561284844120,[(0, 3049696845)],[2,3,7,15,31,63,127,143,159,191,255]⟩])) (HAppend.hAppend [⟨3,5068803231575,0,35555185450430,[(2, 6099393690),(1, 6099393690)],[3,7,15,31,63,127,143,159,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5068803231575,0,35555185450430,[(1, 6099393690)],[5,7,15,31,63,127,143,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5065753534730,0,35546036359895,[(5, 9149090535),(3, 9149090535)],[7,15,31,63,127,143,159,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5062703837885,0,35533837572515,[(7, 12198787380)],[15,31,63,127,143,159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5059654141040,0,35518589088290,[(15, 15248484225)],[31,63,127,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,5056604444195,0,35500290907220,[(31, 18298181070)],[63,127,191,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨9,104059797855,0,832478382840,[(63, 34667812524380)],[127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4958644040030,0,39660003229705,[(15, 520298989275)],[143,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4955594343185,0,39641705048635,[(143, 18298181070),(31, 624358787130)],[159,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,4952544646340,0,39620357170720,[(159, 21347877915),(63, 728418584985)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,0,0,0,[(191, 39620357170720),(127, 832478382840)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,143,159,191]⟩
def initial : Sparse.Cells := [(13, 12, 42215346611139),(12, 9, -314239886396307),(11, 6, -209924375168058),(10, 3, -105168597278754),(9, 3, -2625416677554),(8, 3, -106628854250694),(7, 3, -106683748793904),(6, 3, -106729494246579),(5, 3, -106766090608719),(4, 1, -35597845960108),(3, 2, -71195691920216),(2, 1, -35603945353798),(1, 1, -35603945353798),(0, 1, -35606995050643)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08010

namespace NOTTKernel.R08010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08010

namespace NOTTKernel.R08010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08010

namespace NOTTKernel.R08010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08010

namespace NOTTKernel.R08010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08010

namespace NOTTKernel.R08010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08010

namespace NOTTKernel.R08010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08010
