import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[35996123019660000,7,6,7],[177436048521000000000,5,7,8],[1400387698034000,28,5,7,3],[24112819757395000000,32,8,200,1849,9245,3],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-41302806426059,20,0,0,0,4913473042387,0,0,1,1,0,4903372032286,0,1,0,10101010101,2,1,0,4903372032286,0,1,0,10101010101,3,2,1,4893271022185,0,2,2,20202020202,1,20202020202,5,2,1,4893271022185,0,1,1,20202020202,7,3,1,4883170012084] ++ [0,2,5,30303030303,3,30303030303,15,4,1,5945188688158,0,1,7,-4248074704296,31,5,1,5935087678057,0,1,15,50505050505,63,6,1,4524598969922,0,1,31,8462932248810,95,6,1,1430690728337,0,1,31,27026381698320,127,7,1,20202020202,0,2,95,9873420956945,63,31530778648040]) ++ ([143,5,1,10580215581015,0,1,15,-23175134464285,159,6,1,10570114570914,0,2,143,60606060606,31,-27810161357142,191,7,1,9159625862779,0,2,159,9873420956945,63,-32445188249999,223,7,1,6065717621194,0,2,159,31530778648040,95,-32445188249999,255,8,1,4655228913059,0,3,223,11283909665080,191,36035175597760] ++ [127,-37080215142856,415,7,1,5914885657855,0,1,159,32586602391413,447,8,1,4504396949720,0,2,415,11283909665080,191,37241831304472,479,8,1,1410488708135,0,2,415,36035175597760,223,37241831304472,511,9,1,0,0,3,479,12694398373215,447,40539572547480,255,41897060217531]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,415,447,479,511],20,511,-41302806426059,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4913473042387,0,37579684136755,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,415,447,479,511]⟩] [⟨1,4903372032286,0,37569583126654,[(0, 10101010101)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,4903372032286,0,37569583126654,[(0, 10101010101)],[2,3,7,15,31,63,95,127,143,159,191,223,255,415,447,479,511]⟩] [⟨3,4893271022185,0,37549381106452,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,63,95,127,143,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4893271022185,0,37549381106452,[(1, 20202020202)],[5,7,15,31,63,95,127,143,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4883170012084,0,37519078076149,[(5, 30303030303),(3, 30303030303)],[7,15,31,63,95,127,143,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5945188688158,0,41767152780445,[(7, -4248074704296)],[15,31,63,95,127,143,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5935087678057,0,41716647729940,[(15, 50505050505)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4524598969922,0,36347623722715,[(31, 8462932248810)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨9,1430690728337,0,14690266031620,[(31, 27026381698320)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,20202020202,0,4816845074675,[(95, 9873420956945),(63, 31530778648040)],[127,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,10580215581015,0,81376782422994,[(15, -23175134464285)],[143,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,10570114570914,0,81316176362388,[(143, 60606060606),(31, -27810161357142)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,9159625862779,0,77781403851952,[(159, 9873420956945),(63, -32445188249999)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,6065717621194,0,49936229677687,[(159, 31530778648040),(95, -32445188249999)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4655228913059,0,41897060217531,[(223, 11283909665080),(191, 36035175597760),(127, -37080215142856)],[255,511]⟩] (List.replicate 159 (default : Site))) (HAppend.hAppend [⟨16,5914885657855,0,48729573970975,[(159, 32586602391413)],[415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4504396949720,0,40539572547480,[(415, 11283909665080),(191, 37241831304472)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1410488708135,0,12694398373215,[(415, 36035175597760),(223, 37241831304472)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(479, 12694398373215),(447, 40539572547480),(255, 41897060217531)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,143,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(19, 54, 532559662249998),(18, 15, -67612317248127),(17, 15, -401754407339307),(16, 6, -230044590200964),(15, 24, -802112622193737),(14, 9, -388955262373971),(13, 9, -574589756869071),(12, 6, -425564204549442),(11, 3, -205996228602102),(10, 6, -41958079459119),(9, 3, -55240164962772),(8, 3, -110930513311302),(7, 3, -136319310057732),(6, 3, -136470825209247),(5, 3, -123726601096359),(4, 1, -41272503395756),(3, 2, -82545006791512),(2, 1, -41292705415958),(1, 1, -41292705415958),(0, 1, -41302806426059)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,2,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10723

namespace NOTTKernel.R10723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10723

namespace NOTTKernel.R10723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10723

namespace NOTTKernel.R10723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10723

namespace NOTTKernel.R10723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10723

namespace NOTTKernel.R10723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10723

namespace NOTTKernel.R10723
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10723
