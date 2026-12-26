import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,43],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10076538907039,[],[[30671867984460000,7,4,5],[1505571036413000000000,5,5,6],[1932813201554000,12,2,5],[174721448179350000000,25,6,20,157],[109341295770000000,1,0],[109341295770000000,1,1],[109341295770000000,1,2],[109341295770000000,1,3],[109341295770000000,1,4],[109341295770000000,1,5],[109341295770000000,1,6]]⟩
def wire : List Int := (([7,4,-22460609020597,29,0,0,0,3570967870625,0,0,1,1,1,3560033741048,0,1,0,10934129577,2,1,1,5827954056215,0,1,0,-2256986185590,3,2,1,5817019926638,0,2,2,21868259154,1,-4513972371180,5,2,1,1616286409917,0,1,1,3887494662262,7,3,1,3873272595507] ++ ([0,2,5,-6770958556770,3,5831241993393,9,2,1,3549099611471,0,1,1,21868259154,11,3,1,5806085797061,0,2,9,-6770958556770,3,32802388731,13,3,1,1605352280340,0,2,9,5831241993393,5,32802388731,15,4,1,3862338465930,0,3,13,-9027944742360,11,7774989324524,7,43736518308,18,2] ++ [1,1987483849439,0,1,2,7680940413552,19,3,1,1976549719862,0,2,18,32802388731,3,11521410620328,23,4,1,32802388731,0,2,19,7774989324524,7,15361880827104,27,4,1,1965615590285,0,2,19,43736518308,11,15361880827104,31,5,1,21868259154,0,3,27,9718736655655,23,54670647885,15,19202351033880])) ++ (([34,2,1,7805877853812,0,1,2,-3955847595194,35,3,1,7794943724235,0,2,34,32802388731,3,-5933771392791,39,4,1,5851196393104,0,2,35,7774989324524,7,-7911695190388,43,4,1,7784009594658,0,2,35,43736518308,11,-7911695190388,47,5,1,5840262263527,0,3,43,9718736655655,39,54670647885] ++ [15,-9889618987985,50,3,1,3965407647036,0,2,34,11521410620328,18,-5933771392791,51,4,1,3954473517459,0,3,50,43736518308,35,15361880827104,19,-7911695190388,55,5,1,2010726186328,0,3,51,9718736655655,39,19202351033880,23,-9889618987985,59,5,1,3943539387882,0,3,51,54670647885,43,19202351033880,27,-9889618987985]) ++ ([63,6,1,1999792056751,0,4,59,11662483986786,55,65604777462,47,23042821240656,31,-11867542785582,107,5,1,5784217537907,0,1,43,9998960283755,111,6,1,3840470206776,0,2,107,11662483986786,47,11998752340506,123,6,1,1943747331131,0,2,107,23042821240656,59,11998752340506,127,7,1,0,0,3] ++ [123,13606231317917,111,26883291447432,63,13998544397257])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,107,111,123,127],29,127,-22460609020597,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3570967870625,0,14675023321733,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend [⟨1,3560033741048,0,14664089192156,[(0, 10934129577)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] [⟨2,5827954056215,0,17674404386367,[(0, -2256986185590)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend [⟨3,5817019926638,0,21482072204412,[(2, 21868259154),(1, -4513972371180)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1616286409917,0,10776594529894,[(1, 3887494662262)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3873272595507,0,17547553086664,[(5, -6770958556770),(3, 5831241993393)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3549099611471,0,18136649896588,[(1, 21868259154)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5806085797061,0,27211619094434,[(9, -6770958556770),(3, 32802388731)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1605352280340,0,12305407903195,[(9, 5831241993393),(5, 32802388731)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3862338465930,0,21333352645555,[(13, -9027944742360),(11, 7774989324524),(7, 43736518308)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,1987483849439,0,9993463972815,[(2, 7680940413552)],[18,19,23,27,31,50,51,55,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,1976549719862,0,9960661584084,[(18, 32802388731),(3, 11521410620328)],[19,23,27,31,51,55,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,32802388731,0,2185672259560,[(19, 7774989324524),(7, 15361880827104)],[23,31,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1965615590285,0,11849738267330,[(19, 43736518308),(11, 15361880827104)],[27,31,59,63,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,21868259154,0,2131001611675,[(27, 9718736655655),(23, 54670647885),(15, 19202351033880)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨15,7805877853812,0,35348032969010,[(2, -3955847595194)],[34,35,39,43,47,50,51,55,59,63,107,111,123,127]⟩] [⟨16,7794943724235,0,39144766657478,[(34, 32802388731),(3, -5933771392791)],[35,39,43,47,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,5851196393104,0,33266500208599,[(35, 7774989324524),(7, -7911695190388)],[39,47,55,63,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,7784009594658,0,44807334692303,[(35, 43736518308),(11, -7911695190388)],[43,47,59,63,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,5840262263527,0,37041365637913,[(43, 9718736655655),(39, 54670647885),(15, -9889618987985)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,3965407647036,0,23826622348682,[(34, 11521410620328),(18, -5933771392791)],[50,51,55,59,63,123,127]⟩]) (HAppend.hAppend [⟨21,3954473517459,0,23782885830374,[(50, 43736518308),(35, 15361880827104),(19, -7911695190388)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,2010726186328,0,14064149174719,[(51, 9718736655655),(39, 19202351033880),(23, -9889618987985)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,3943539387882,0,25604983658423,[(51, 54670647885),(43, 19202351033880),(27, -9889618987985)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,1999792056751,0,13998544397257,[(59, 11662483986786),(55, 65604777462),(47, 23042821240656),(31, -11867542785582)],[63,127]⟩] (List.replicate 43 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,5784217537907,0,36649052558573,[(43, 9998960283755)],[107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,3840470206776,0,26883291447432,[(107, 11662483986786),(47, 11998752340506)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨27,1943747331131,0,13606231317917,[(107, 23042821240656),(59, 11998752340506)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,0,0,0,[(123, 13606231317917),(111, 26883291447432),(63, 13998544397257)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,107,111,123]⟩
def initial : Sparse.Cells := [(28, 132, 885671313007367),(27, 26, -134256921829501),(26, 26, -377416653813636),(25, 6, -136570206341582),(24, 80, -775266255029130),(23, 20, -375918689741975),(22, 20, -221293633617655),(21, 8, -155472391199661),(20, 2, -40122458366479),(19, 20, -550796398202890),(18, 6, -196563968044112),(17, 6, -157907704013032),(16, 3, -92167557407465),(15, 1, -28673442801381),(14, 20, -85324877853050),(13, 6, -80196087956652),(12, 6, -41539823925572),(11, 3, -45620405372481),(10, 1, -17036654792635),(9, 8, -175848218063106),(8, 2, -35125942478500),(7, 3, -80792534620407),(6, 1, -22427806631866),(5, 3, -65330029007975),(4, 1, -18562180228758),(3, 2, -51659374209233),(2, 1, -24717595206187),(1, 1, -22449674891020),(0, 1, -22460609020597)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,20,[]⟩,⟨19,12,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩]
def batchB013 : List Choice := [⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R00443

namespace NOTTKernel.R00443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00443

namespace NOTTKernel.R00443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00443

namespace NOTTKernel.R00443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00443

namespace NOTTKernel.R00443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00443

namespace NOTTKernel.R00443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00443

namespace NOTTKernel.R00443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R00443

namespace NOTTKernel.R00443
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,43],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00443
