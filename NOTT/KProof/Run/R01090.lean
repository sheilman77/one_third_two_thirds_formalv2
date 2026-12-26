import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01090
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005385243935,[],[[632997849239000000,0,4,5],[274520299068100000,0,6,7],[46240925846400000000,25,7,20,173],[6731554920000000,1,0],[6731554920000000,1,1],[6731554920000000,1,2],[6731554920000000,1,3],[6731554920000000,1,4],[6731554920000000,1,5],[6731554920000000,1,6],[6731554920000000,1,7]]⟩
def wire : List Int := (([8,4,-11059625771799,26,0,0,0,930203760864,0,0,1,1,1,929530605372,0,1,0,673155492,2,1,1,929530605372,0,1,0,673155492,3,2,1,928857449880,0,2,2,1346310984,1,1346310984,5,2,1,928857449880,0,1,1,1346310984,7,3,1,928184294388] ++ ([0,2,5,2019466476,3,2019466476,9,2,1,928857449880,0,1,1,1346310984,11,3,1,928184294388,0,2,9,2019466476,3,2019466476,13,3,1,928184294388,0,2,9,2019466476,5,2019466476,15,4,1,927511138896,0,3,13,2692621968,11,2692621968,7,2692621968,23,4] ++ [1,927511138896,0,1,7,2692621968,31,5,1,926837983404,0,2,23,3365777460,15,3365777460,39,4,1,927511138896,0,1,7,6332671114358,47,5,1,926837983404,0,2,39,3365777460,15,6333344269850,55,5,1,926837983404,0,2,39,3365777460,23,3365777460,63,6,1,926164827912])) ++ ([0,3,55,4038932952,47,4038932952,31,4038932952,79,5,1,926837983404,0,1,15,3365777460,95,6,1,926164827912,0,2,79,4038932952,31,4038932952,111,6,1,926164827912,0,2,79,6334017425342,47,4038932952,127,7,1,925491672420,0,3,111,4712088444,95,4712088444,63,4712088444] ++ ([167,5,1,2019466476,0,1,39,7372661352781,175,6,1,1346310984,0,2,167,4038932952,47,8298153025201,183,6,1,1346310984,0,2,167,4038932952,55,8298153025201,191,7,1,673155492,0,3,183,4712088444,175,4712088444,63,9223644697621,239,7,1,673155492,0,2,175,4712088444] ++ [111,6478441706940,255,8,1,0,0,3,239,5385243936,191,5385243936,127,7403933379360])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255],26,255,-11059625771799,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,930203760864,0,7422781733136,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,929530605372,0,7422108577644,[(0, 673155492)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,929530605372,0,7422108577644,[(0, 673155492)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,928857449880,0,7420762266660,[(2, 1346310984),(1, 1346310984)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,928857449880,0,7420762266660,[(1, 1346310984)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,928184294388,0,7418742800184,[(5, 2019466476),(3, 2019466476)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,928857449880,0,7420762266660,[(1, 1346310984)],[9,11,13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,928184294388,0,7418742800184,[(9, 2019466476),(3, 2019466476)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,928184294388,0,7418742800184,[(9, 2019466476),(5, 2019466476)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,927511138896,0,7416050178216,[(13, 2692621968),(11, 2692621968),(7, 2692621968)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,927511138896,0,7416050178216,[(7, 2692621968)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,926837983404,0,7412684400756,[(23, 3365777460),(15, 3365777460)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,927511138896,0,6491231661288,[(7, 6332671114358)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,926837983404,0,6487865883828,[(39, 3365777460),(15, 6333344269850)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,926837983404,0,7412684400756,[(39, 3365777460),(23, 3365777460)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,926164827912,0,7408645467804,[(55, 4038932952),(47, 4038932952),(31, 4038932952)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,926837983404,0,7412684400756,[(15, 3365777460)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,926164827912,0,7408645467804,[(79, 4038932952),(31, 4038932952)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,926164827912,0,6483826950876,[(79, 6334017425342),(47, 4038932952)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,925491672420,0,7403933379360,[(111, 4712088444),(95, 4712088444),(63, 4712088444)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) (HAppend.hAppend [⟨20,2019466476,0,14136265332,[(39, 7372661352781)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,1346310984,0,10097332380,[(167, 4038932952),(47, 8298153025201)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1346310984,0,10097332380,[(167, 4038932952),(55, 8298153025201)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,673155492,0,5385243936,[(183, 4712088444),(175, 4712088444),(63, 9223644697621)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨24,673155492,0,5385243936,[(175, 4712088444),(111, 6478441706940)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 5385243936),(191, 5385243936),(127, 7403933379360)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(25, 150, 145683030633175),(24, 33, 80887639946237),(23, 51, 95485446499202),(22, 9, 10443036675594),(21, 14, 47325987543624),(20, 3, 7949236884876),(19, 66, -519802019340648),(18, 19, -89594709267463),(17, 19, -209864300622873),(16, 8, -88396227515352),(15, 28, -220654007287616),(14, 6, -47307235159344),(13, 11, -51915049417319),(12, 3, -14168747173467),(11, 11, -121544812833609),(10, 3, -33158682650637),(9, 8, -88423153735032),(8, 2, -22111173677694),(7, 3, -33166760516541),(6, 1, -11057606305323),(5, 3, -33166760516541),(4, 1, -11057606305323),(3, 2, -22115212610646),(2, 1, -11058952616307),(1, 1, -11058952616307),(0, 1, -11059625771799)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,70,[]⟩]
def batchB001 : List Choice := [⟨2,44,[]⟩,⟨3,34,[]⟩]
def batchB003 : List Choice := [⟨5,34,[]⟩,⟨7,16,[]⟩,⟨9,28,[]⟩,⟨11,14,[]⟩]
def batchB007 : List Choice := [⟨13,14,[]⟩,⟨15,8,[]⟩,⟨23,8,[5]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R01090

namespace NOTTKernel.R01090
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01090

namespace NOTTKernel.R01090
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01090

namespace NOTTKernel.R01090
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01090

namespace NOTTKernel.R01090
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01090

namespace NOTTKernel.R01090
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01090

namespace NOTTKernel.R01090
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01090

namespace NOTTKernel.R01090
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01090

namespace NOTTKernel.R01090
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R01090

namespace NOTTKernel.R01090
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01090
