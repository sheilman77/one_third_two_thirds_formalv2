import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,223],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052507004382,[],[[14765457420450000,7,6,7],[3523454257955000,12,5,7],[250000000000000000000,26,8,20,177],[58341115980000000,1,0],[58341115980000000,1,1],[58341115980000000,1,2],[58341115980000000,1,3],[58341115980000000,1,4],[58341115980000000,1,5],[58341115980000000,1,6],[58341115980000000,1,7],[58341115980000000,1,8]]⟩
def wire : List Int := (([9,1,-39283927663555,18,0,0,0,5052507004381,0,0,1,1,1,5046672892783,0,1,0,5834111598,2,1,1,5046672892783,0,1,0,5834111598,3,2,1,5040838781185,0,2,2,11668223196,1,11668223196,5,2,1,5040838781185,0,1,1,11668223196,7,3,1,5035004669587] ++ [0,2,5,17502334794,3,17502334794,15,4,1,5029170557989,0,1,7,23336446392,31,5,1,5390331890577,0,1,15,-1805806662940,47,5,1,1499882188436,0,1,15,17646441847765,63,6,1,1861043521024,0,2,47,-2166967995528,31,21175730217318,95,6,1,3540956592749,0,1,31,11096251786968]) ++ ([127,7,1,11668223196,0,2,95,24705018586871,63,12945627084796,159,6,1,10384497778979,0,1,31,-29964995330412,191,7,1,6855209409426,0,2,159,24705018586871,63,-34959161218814,223,7,1,8535122481151,0,2,159,12945627084796,95,-34959161218814,255,8,1,5005834111598,0,3,223,28234306956424,191,14795002382624] ++ [127,-39953327107216,479,8,1,3529288369553,0,1,223,40046672892784,511,9,1,0,0,2,479,31763595325977,255,45052507004382]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,479,511],18,511,-39283927663555,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5052507004381,0,33582621950179,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,479,511]⟩] [⟨1,5046672892783,0,33576787838581,[(0, 5834111598)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,5046672892783,0,33576787838581,[(0, 5834111598)],[2,3,7,15,31,47,63,95,127,159,191,223,255,479,511]⟩] [⟨3,5040838781185,0,33565119615385,[(2, 11668223196),(1, 11668223196)],[3,7,15,31,47,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5040838781185,0,33565119615385,[(1, 11668223196)],[5,7,15,31,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5035004669587,0,33547617280591,[(5, 17502334794),(3, 17502334794)],[7,15,31,47,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5029170557989,0,33524280834199,[(7, 23336446392)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5390331890577,0,39220537199280,[(15, -1805806662940)],[31,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,1499882188436,0,15877838986434,[(15, 17646441847765)],[47,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1861043521024,0,18044806981962,[(47, -2166967995528),(31, 21175730217318)],[63,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,3540956592749,0,29804198484037,[(31, 11096251786968)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,11668223196,0,5099179897166,[(95, 24705018586871),(63, 12945627084796)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,10384497778979,0,84552527973877,[(31, -29964995330412)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,6855209409426,0,59847509387006,[(159, 24705018586871),(63, -34959161218814)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,8535122481151,0,71810268218761,[(159, 12945627084796),(95, -34959161218814)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,5005834111598,0,45052507004382,[(223, 28234306956424),(191, 14795002382624),(127, -39953327107216)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨16,3529288369553,0,31763595325977,[(223, 40046672892784)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(479, 31763595325977),(255, 45052507004382)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(17, 30, 169175974736484),(16, 6, -128555154938772),(15, 24, -974110610385774),(14, 6, -368835192295476),(13, 9, -479434404240657),(12, 3, -212989165622781),(11, 9, -68821933066857),(10, 3, -89805424270641),(9, 6, -130805327065605),(8, 3, -64737434099430),(7, 3, -123094179631545),(6, 3, -117676759642725),(5, 3, -117746768981901),(4, 1, -39266425328761),(3, 2, -78532850657522),(2, 1, -39278093551957),(1, 1, -39278093551957),(0, 1, -39283927663555)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,4,[]⟩,⟨31,2,[]⟩,⟨47,8,[]⟩,⟨63,4,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07937

namespace NOTTKernel.R07937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07937

namespace NOTTKernel.R07937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07937

namespace NOTTKernel.R07937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07937

namespace NOTTKernel.R07937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07937

namespace NOTTKernel.R07937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07937

namespace NOTTKernel.R07937
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,223],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07937
