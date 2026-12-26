import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08881
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,23,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨5700240000000000,57016474648092610560,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,4,13,29,13,42],[[2271239298722832984000000,0,3,4],[82475715467022696000000,0,5,6],[1081457993973664944000000,15],[10232693699030712000000000,1,7],[17593310115763200000000,1,0],[17593310115763200000000,1,1],[17593310115763200000000,1,2],[17593310115763200000000,1,3],[17593310115763200000000,1,4],[17593310115763200000000,1,5],[17593310115763200000000,1,6],[1,33,5,0,32443739819209948320000000000],[1,34,5,1,32443739819209948320000000000],[1,33,7,0,32443739819209948320000000000],[1,34,7,1,10814579939736649440000000000],[1,33,15,0,32443739819209948320000000000],[1,34,15,1,6488747963841989664000000000],[1,33,21,0,32443739819209948320000000000],[1,34,21,1,32443739819209948320000000000],[1,33,23,0,64887479638419896640000000000],[1,34,23,1,16221869909604974160000000000],[1,33,31,0,97331219457629844960000000000],[1,34,31,1,10814579939736649440000000000],[1,33,47,0,32443739819209948320000000000],[1,34,47,1,4634819974172849760000000000],[1,33,63,0,129774959276839793280000000000],[1,34,63,1,8110934954802487080000000000],[1,33,87,0,64887479638419896640000000000],[1,34,87,1,16221869909604974160000000000],[1,33,95,0,162218699096049741600000000000],[1,34,95,1,12478361468926903200000000000],[1,33,127,0,291993658372889534880000000000],[1,34,127,1,10068746840444466720000000000],[1,33,223,0,162218699096049741600000000000],[1,34,223,1,12478361468926903200000000000],[1,33,255,0,454212357468939276480000000000],[1,34,255,1,10814579939736649440000000000]]⟩
def wire : List Int := (([8,7,-1176682139234,19,0,0,0,181673874606,0,0,1,1,0,181365233038,0,1,0,308641568,2,1,0,181365233038,0,1,0,308641568,3,2,1,181056591470,0,2,2,617283136,1,617283136,5,2,1,181056591470,-5691644530618,1,1,617283136,7,3,1,180747949902] ++ [-1897214843540,2,5,925924704,3,925924704,11,3,1,180747949902,0,1,3,925924704,15,4,1,180439308334,-1138328906124,2,11,1234566272,7,1234566272,21,3,1,180747949902,-5691644530618,1,5,3985388506495,23,4,1,180439308334,-2845822265309,2,21,1234566272,7,3985697148063,31,5,1,180130666766,-1897214843540,2]) ++ ([23,1543207840,15,1543207840,43,4,1,180439308334,0,1,11,1234566272,47,5,1,180130666766,-813092075803,2,43,1543207840,15,1543207840,63,6,1,179822025198,-1422911132655,2,47,1851849408,31,1851849408,87,5,1,180130666766,-2845822265309,1,23,146231353369,95,6,1,179822025198,-2189094050238,2,87,1851849408] ++ [31,146539994937,127,7,1,179513383630,-1766372440537,2,95,2160490976,63,2160490976,223,7,1,308641568,-2189094050238,1,95,1256593685410,255,8,1,0,-1897214843540,2,223,2469132544,127,1436107069040]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,223,255],19,255,-1176682139234,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,181673874606,0,1410232436411,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,87,95,127,223,255]⟩] [⟨1,181365233038,0,1409923794843,[(0, 308641568)],[1,3,5,7,11,15,21,23,31,43,47,63,87,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,181365233038,0,1409923794843,[(0, 308641568)],[2,3,7,11,15,23,31,43,47,63,87,95,127,223,255]⟩] [⟨3,181056591470,0,1409306511707,[(2, 617283136),(1, 617283136)],[3,7,11,15,23,31,43,47,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,181056591470,-5691644530618,1409306511707,[(1, 617283136)],[5,7,15,21,23,31,47,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,180747949902,-1897214843540,1408380587003,[(5, 925924704),(3, 925924704)],[7,15,23,31,47,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,180747949902,0,1408380587003,[(3, 925924704)],[11,15,31,43,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,180439308334,-1138328906124,1407146020731,[(11, 1234566272),(7, 1234566272)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,180747949902,-5691644530618,1408380587003,[(5, 3985388506495)],[21,23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,180439308334,-2845822265309,1407146020731,[(21, 1234566272),(7, 3985697148063)],[23,31,63,87,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,180130666766,-1897214843540,1405602812891,[(23, 1543207840),(15, 1543207840)],[31,63,95,127,223,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,180439308334,0,1441662617264,[(11, 1234566272)],[43,47,63,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,180130666766,-813092075803,1440119409424,[(43, 1543207840),(15, 1543207840)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,179822025198,-1422911132655,1438267560016,[(47, 1851849408),(31, 1851849408)],[63,127,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,180130666766,-2845822265309,1260914667362,[(23, 146231353369)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,179822025198,-2189094050238,1259062817954,[(87, 1851849408),(31, 146539994937)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,179513383630,-1766372440537,1436107069040,[(95, 2160490976),(63, 2160490976)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,308641568,-2189094050238,2469132544,[(95, 1256593685410)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,-1897214843540,0,[(223, 2469132544),(127, 1436107069040)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,87,95,127,223]⟩
def initial : Sparse.Cells := [(18, 42, 12697267879908),(17, 13, 6421533141463),(16, 29, -35403468986774),(15, 13, -9914184768867),(14, 4, 445103785188),(13, 16, -25551938456212),(12, 7, -13896012140619),(11, 2, -2347191447108),(10, 9, -11685555906122),(9, 4, -139821628288),(8, 1, -2882012238653),(7, 5, -11559623148390),(6, 2, -2349660579652),(5, 3, -9216135400098),(4, 1, -6867400745148),(3, 2, -2351512429060),(2, 1, -1176373497666),(1, 1, -1176373497666),(0, 1, -1176682139234)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[]⟩]
def batchB001 : List Choice := [⟨5,89,[]⟩]
def batchB002 : List Choice := [⟨7,12,[]⟩,⟨11,6,[]⟩,⟨15,7,[]⟩,⟨21,3,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R08881

namespace NOTTKernel.R08881
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08881

namespace NOTTKernel.R08881
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08881

namespace NOTTKernel.R08881
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08881

namespace NOTTKernel.R08881
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08881

namespace NOTTKernel.R08881
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08881

namespace NOTTKernel.R08881
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08881

namespace NOTTKernel.R08881
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R08881

namespace NOTTKernel.R08881
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,23,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08881
