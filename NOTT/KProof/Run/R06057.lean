import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,3,255],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[66837274151000000,0,6,7],[1866325451698000000000,5,2,4],[37326509033960000,7,6,7],[18764264617990000000,1,8],[1866325451698000000000,5,7,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := (([9,2,-18115305660062,31,0,0,0,1957234542606,0,0,1,1,0,3813458984203,0,1,0,-1856224441597,2,1,1,1947133532505,0,1,0,10101010101,3,2,1,6597433807840,0,2,2,-9300600550670,1,-5567949647274,5,2,1,70707070706,0,1,1,7485503826994,7,3,1,2854681894343] ++ ([0,2,5,-8351924470911,3,11228255740491,9,2,1,3803357974102,0,1,1,20202020202,11,3,1,6587332797739,0,2,9,-8351924470911,3,30303030303,13,3,1,60606060605,0,2,9,11228255740491,5,30303030303,15,4,1,2844580884242,0,3,13,-11135899294548,11,14971007653988,7,40404040404,23,4] ++ [1,4710906335940,0,1,7,-7424897766388,31,5,1,4700805325839,0,2,23,50505050505,15,-9281122207985,39,4,1,2844580884242,0,1,7,40404040404,47,5,1,2834479874141,0,2,39,50505050505,15,50505050505,55,5,1,4700805325839,0,2,39,-9281122207985,23,50505050505,63,6,1,4690704315738])) ++ (([0,3,55,60606060606,47,-11137346649582,31,60606060606,95,6,1,30303030303,0,1,31,28023013773216,127,7,1,20202020202,0,2,95,70707070707,63,32693516068752,131,3,1,6587332797739,0,1,3,698675771813,135,4,1,2844580884242,0,2,131,14971007653988,7,708776781914,139,4,1,6577231787638] ++ [0,2,131,40404040404,11,708776781914,143,5,1,2834479874141,0,3,139,18713759567485,135,50505050505,15,718877792015,151,5,1,4700805325839,0,2,135,-9281122207985,23,718877792015,159,6,1,4690704315738,0,3,151,60606060606,143,-11137346649582,31,728978802116,167,5,1,2834479874141,0,2,135,50505050505]) ++ ([39,718877792015,175,6,1,2824378864040,0,3,167,60606060606,143,60606060606,47,728978802116,183,6,1,4690704315738,0,3,167,-11137346649582,151,60606060606,55,728978802116,191,7,1,4680603305637,0,4,183,70707070707,175,-12993571091179,159,70707070707,63,739079812217,223,7,1,20202020202,0,2,159,32693516068752] ++ [95,70707070707,255,8,1,10101010101,0,3,223,80808080808,191,37364018364288,127,80808080808,511,9,1,0,0,1,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,511],31,511,-18115305660062,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1957234542606,0,13507998928807,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,511]⟩] (HAppend.hAppend [⟨1,3813458984203,0,15364223370404,[(0, -1856224441597)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,511]⟩] [⟨2,1947133532505,0,20952375037880,[(0, 10101010101)],[2,3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6597433807840,0,30252975588550,[(2, -9300600550670),(1, -5567949647274)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,70707070706,0,7878719543410,[(1, 7485503826994)],[5,7,13,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2854681894343,0,19024719848059,[(5, -8351924470911),(3, 11228255740491)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3803357974102,0,19076672253598,[(1, 20202020202)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6587332797739,0,33955323461643,[(9, -8351924470911),(3, 30303030303)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,60606060605,0,7848416513107,[(9, 11228255740491),(5, 30303030303)],[13,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2844580884242,0,18984315807655,[(13, -11135899294548),(11, 14971007653988),(7, 40404040404)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,4710906335940,0,28315943066145,[(7, -7424897766388)],[23,31,55,63,95,127,151,159,183,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4700805325839,0,28265438015640,[(23, 50505050505),(15, -9281122207985)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2844580884242,0,21778391641392,[(7, 40404040404)],[39,47,55,63,127,167,175,183,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,2834479874141,0,21727886590887,[(39, 50505050505),(15, 50505050505)],[47,63,127,175,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,4700805325839,0,32925839301075,[(39, -9281122207985),(23, 50505050505)],[55,63,127,183,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4690704315738,0,32865233240469,[(55, 60606060606),(47, -11137346649582),(31, 60606060606)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,30303030303,0,242424242424,[(31, 28023013773216)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,20202020202,0,171717171717,[(95, 70707070707),(63, 32693516068752)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,6587332797739,0,36749399295380,[(3, 698675771813)],[131,135,139,143,151,159,167,175,183,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,2844580884242,0,21778391641392,[(131, 14971007653988),(7, 708776781914)],[135,143,151,159,167,175,183,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,6577231787638,0,40441646158372,[(131, 40404040404),(11, 708776781914)],[139,143,159,175,191,223,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,2834479874141,0,21727886590887,[(139, 18713759567485),(135, 50505050505),(15, 718877792015)],[143,159,175,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,4700805325839,0,32925839301075,[(135, -9281122207985),(23, 718877792015)],[151,159,183,191,223,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4690704315738,0,32865233240469,[(151, 60606060606),(143, -11137346649582),(31, 728978802116)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,2834479874141,0,24521962424624,[(135, 50505050505),(39, 718877792015)],[167,175,183,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2824378864040,0,24461356364018,[(167, 60606060606),(143, 60606060606),(47, 728978802116)],[175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,4690704315738,0,37525634525904,[(167, -11137346649582),(151, 60606060606),(55, 728978802116)],[183,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4680603305637,0,37454927455197,[(183, 70707070707),(175, -12993571091179),(159, 70707070707),(63, 739079812217)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,20202020202,0,171717171717,[(159, 32693516068752),(95, 70707070707)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,10101010101,0,90909090909,[(223, 80808080808),(191, 37364018364288),(127, 80808080808)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨30,0,0,0,[(255, 90909090909)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩
def initial : Sparse.Cells := [(30, 211, 2067775625321658),(29, 211, 2048593807139859),(28, 48, 348112195046453),(27, 124, -3151316295294042),(26, 22, -544998205552154),(25, 37, -524282820023599),(24, 8, -119602665430754),(23, 37, -891948934008105),(22, 8, -188656707143580),(21, 18, -232693707707754),(20, 5, -130528726420714),(19, 5, -70806311966378),(18, 2, -51547933405938),(17, 39, 211629327185440),(16, 11, 29623256732957),(15, 28, -734190157250350),(14, 6, -152498781078708),(13, 11, -181580971284123),(12, 3, -51205512092946),(11, 11, -278629894772419),(10, 3, -73601417513322),(9, 8, -130931014746732),(8, 2, -21178795585328),(7, 3, -81187931441326),(6, 1, -19951328081457),(5, 3, -51326724214158),(4, 1, -12486026274665),(3, 2, -52945284949564),(2, 1, -18105204649961),(1, 1, -19971530101659),(0, 1, -18115305660062)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06057

namespace NOTTKernel.R06057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06057

namespace NOTTKernel.R06057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06057

namespace NOTTKernel.R06057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06057

namespace NOTTKernel.R06057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06057

namespace NOTTKernel.R06057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06057

namespace NOTTKernel.R06057
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,3,255],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06057
