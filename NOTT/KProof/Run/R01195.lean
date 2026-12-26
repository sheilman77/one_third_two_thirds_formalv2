import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,255],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063164287629,[],[[50000000000000000,7,6,7],[250000000000000000000,26,8,20,177],[70182541810000000,1,0],[70182541810000000,1,1],[70182541810000000,1,2],[70182541810000000,1,3],[70182541810000000,1,4],[70182541810000000,1,5],[70182541810000000,1,6],[70182541810000000,1,7],[70182541810000000,1,8]]⟩
def wire : List Int := (([9,4,-42985974879384,25,0,0,0,5063164287629,0,0,1,1,1,5056146033448,0,1,0,7018254181,2,1,1,5056146033448,0,1,0,7018254181,3,2,1,5049127779267,0,2,2,14036508362,1,14036508362,5,2,1,5049127779267,0,1,1,14036508362,7,3,1,5042109525086] ++ [0,2,5,21054762543,3,21054762543,9,2,1,5049127779267,0,1,1,14036508362,11,3,1,5042109525086,0,2,9,21054762543,3,21054762543,13,3,1,5042109525086,0,2,9,21054762543,5,21054762543,15,4,1,5035091270905,0,3,13,28073016724,11,28073016724,7,28073016724,23,4]) ++ ([1,6277841270905,0,1,7,-4942926983276,31,5,1,6270823016724,0,2,23,35091270905,15,-6178658729095,39,4,1,5035091270905,0,1,7,28073016724,47,5,1,5028073016724,0,2,39,35091270905,15,35091270905,55,5,1,6270823016724,0,2,39,-6178658729095,23,35091270905,63,6,1,6263804762543] ++ ([0,3,55,42109525086,47,-7414390474914,31,42109525086,95,6,1,21054762543,0,1,31,37498609525086,127,7,1,14036508362,0,2,95,49127779267,63,43748377779267,151,5,1,11270823016724,0,1,23,-24964908729095,159,6,1,11263804762543,0,2,151,42109525086,31,-29957890474914,183,6,1,11263804762543] ++ [0,2,151,42109525086,55,-29957890474914,191,7,1,11256786508362,0,3,183,49127779267,159,49127779267,63,-34950872220733,223,7,1,5014036508362,0,2,159,43748377779267,95,-34950872220733,255,8,1,5007018254181,0,3,223,56146033448,191,49998146033448,127,-39943853966552,511,9,1,0,0,1,255,45063164287629])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511],25,511,-42985974879384,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5063164287629,0,36558571438145,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] [⟨1,5056146033448,0,36551553183964,[(0, 7018254181)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,5056146033448,0,36551553183964,[(0, 7018254181)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend [⟨3,5049127779267,0,36537516675602,[(2, 14036508362),(1, 14036508362)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5049127779267,0,36537516675602,[(1, 14036508362)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5042109525086,0,36516461913059,[(5, 21054762543),(3, 21054762543)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5049127779267,0,36537516675602,[(1, 14036508362)],[9,11,13,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5042109525086,0,36516461913059,[(9, 21054762543),(3, 21054762543)],[11,15,31,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5042109525086,0,36516461913059,[(9, 21054762543),(5, 21054762543)],[13,15,31,47,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5035091270905,0,36488388896335,[(13, 28073016724),(11, 28073016724),(7, 28073016724)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6277841270905,0,42702138896335,[(7, -4942926983276)],[23,31,55,63,95,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6270823016724,0,42667047625430,[(23, 35091270905),(15, -6178658729095)],[31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,5035091270905,0,41488388896335,[(7, 28073016724)],[39,47,55,63,127,183,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5028073016724,0,41453297625430,[(39, 35091270905),(15, 35091270905)],[47,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,6270823016724,0,48909797625430,[(39, -6178658729095),(23, 35091270905)],[55,63,127,183,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6263804762543,0,48867688100344,[(55, 42109525086),(47, -7414390474914),(31, 42109525086)],[63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,21054762543,0,5168438100344,[(31, 37498609525086)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,14036508362,0,5119310321077,[(95, 49127779267),(63, 43748377779267)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,11270823016724,0,88909797625430,[(23, -24964908729095)],[151,159,183,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,11263804762543,0,88867688100344,[(151, 42109525086),(31, -29957890474914)],[159,191,223,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨20,11263804762543,0,95110438100344,[(151, 42109525086),(55, -29957890474914)],[183,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,11256786508362,0,95061310321077,[(183, 49127779267),(159, 49127779267),(63, -34950872220733)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,5014036508362,0,45119310321077,[(159, 43748377779267),(95, -34950872220733)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,5007018254181,0,45063164287629,[(223, 56146033448),(191, 49998146033448),(127, -39943853966552)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨24,0,0,0,[(255, 45063164287629)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩
def initial : Sparse.Cells := [(24, 115, 787203104257515),(23, 115, -4395060788819820),(22, 25, -980084594057900),(21, 51, -4130464651878116),(20, 9, -689014573874247),(19, 14, -1084276281582162),(18, 3, -218555103200007),(17, 39, -278010336730324),(16, 11, -123826006957413),(15, 28, -1379679313164324),(14, 6, -290838456400014),(13, 11, -471687711733359),(12, 3, -128747377012722),(11, 11, -536310711733359),(10, 3, -143660377012722),(9, 8, -343326338700592),(8, 2, -85887730708596),(7, 3, -128831596062894),(6, 1, -42964920116841),(5, 3, -128831596062894),(4, 1, -42964920116841),(3, 2, -85929840233682),(2, 1, -42978956625203),(1, 1, -42978956625203),(0, 1, -42985974879384)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,13,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def batchB014 : List Choice := [⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R01195

namespace NOTTKernel.R01195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01195

namespace NOTTKernel.R01195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01195

namespace NOTTKernel.R01195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01195

namespace NOTTKernel.R01195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01195

namespace NOTTKernel.R01195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01195

namespace NOTTKernel.R01195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R01195

namespace NOTTKernel.R01195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,255],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01195
