import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,63,11],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012953986096,[],[[35802318208020000,7,2,3],[28395363583960000,7,6,7],[3580231820802000000,27,8688],[16192482620000000,1,0],[16192482620000000,1,1],[16192482620000000,1,2],[16192482620000000,1,3],[16192482620000000,1,4],[16192482620000000,1,5],[16192482620000000,1,6],[16192482620000000,1,7]]⟩
def wire : List Int := (([8,6,-28450743235310,19,0,0,0,3593185806896,-21481390924812,0,1,1,0,4481433177695,-21481390924812,1,0,-888247370799,2,1,1,3591566558634,0,1,0,1619248262,3,2,1,4479813929433,0,2,2,-1776494741598,1,3238496524,5,2,1,9715489571,-21481390924812,1,1,8943435376248,7,3,1,8096241309] ++ [0,2,5,4857744786,3,13415153064372,9,2,1,8060045750235,-21481390924812,1,1,-7157225145080,11,3,1,8764193263853,0,2,9,-2112442540854,3,-12853138003260,13,3,1,3588328062111,-21481390924812,2,9,13415153064372,5,-10735837717620,15,4,1,4292475575729,0,3,13,-2816590054472,11,17886870752496,7,-17137517337680,23,4]) ++ ([1,6476993047,0,1,7,6476993048,31,5,1,4290856327467,0,2,23,-21421896672100,15,8096241310,63,6,1,4289237079205,0,1,31,9715489572,127,7,1,742314710668,0,1,63,24828456579759,139,4,1,8021878553185,0,1,11,2969258842672,143,5,1,3550160865061,0,2,139,22358588440620] ++ [15,3711573553340,159,6,1,3548541616799,0,2,143,9715489572,31,4453888264008,191,7,1,3546922368537,0,2,159,11334737834,63,5196202974676,255,8,1,0,0,2,191,28375378948296,127,5938517685344]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,127,139,143,159,191,255],19,255,-28450743235310,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3593185806896,-21481390924812,17421315825858,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,127,139,143,159,191,255]⟩] [⟨1,4481433177695,-21481390924812,18309563196657,[(0, -888247370799)],[1,3,5,7,9,11,13,15,23,31,63,127,139,143,159,191,255]⟩]) (HAppend.hAppend [⟨2,3591566558634,0,20999928398397,[(0, 1619248262)],[2,3,7,11,15,23,31,63,127,139,143,159,191,255]⟩] [⟨3,4479813929433,0,22776423139995,[(2, -1776494741598),(1, 3238496524)],[3,7,11,15,23,31,63,127,139,143,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,9715489571,-21481390924812,9366127820409,[(1, 8943435376248)],[5,7,13,15,23,31,63,127,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,8096241309,0,9361270075623,[(5, 4857744786),(3, 13415153064372)],[7,15,23,31,63,127,143,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,8060045750235,-21481390924812,41383349005885,[(1, -7157225145080)],[9,11,13,15,31,63,127,139,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,8764193263853,0,48671656748481,[(9, -2112442540854),(3, -12853138003260)],[11,15,31,63,127,139,143,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3588328062111,-21481390924812,27968195941513,[(9, 13415153064372),(5, -10735837717620)],[13,15,31,63,127,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4292475575729,0,30784785995985,[(13, -2816590054472),(11, 17886870752496),(7, -17137517337680)],[15,31,63,127,143,159,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6476993047,0,9354793082575,[(7, 6476993048)],[23,31,63,127,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4290856327467,0,30776689754675,[(23, -21421896672100),(15, 8096241310)],[31,63,127,159,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4289237079205,0,30766974265103,[(31, 9715489572)],[63,127,191,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,742314710668,0,5938517685344,[(63, 24828456579759)],[127,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,8021878553185,0,50755017616322,[(11, 2969258842672)],[139,143,159,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,3550160865061,0,28396429175702,[(139, 22358588440620),(15, 3711573553340)],[143,159,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,3548541616799,0,28386713686130,[(143, 9715489572),(31, 4453888264008)],[159,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,3546922368537,0,28375378948296,[(159, 11334737834),(63, 5196202974676)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(191, 28375378948296),(127, 5938517685344)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,127,139,143,159,191]⟩
def initial : Sparse.Cells := [(18, 44, 73052701139137),(17, 33, -849979497324668),(16, 22, -555595070532356),(15, 11, -252795817690348),(14, 3, -114968528608778),(13, 11, -78679001368747),(12, 11, -351792023746096),(11, 11, -351898894131388),(10, 3, -53102331215418),(9, 8, -234595642830150),(8, 2, -97175237483922),(7, 3, -123876305136794),(6, 1, -57977606676001),(5, 3, -53121762194562),(4, 1, -41876946154673),(3, 2, -59561370838231),(2, 1, -28449123987048),(1, 1, -50820381530921),(0, 1, -49932134160122)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,13,[]⟩,⟨3,8,[]⟩,⟨5,37,[1,24,36]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06598

namespace NOTTKernel.R06598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06598

namespace NOTTKernel.R06598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06598

namespace NOTTKernel.R06598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06598

namespace NOTTKernel.R06598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06598

namespace NOTTKernel.R06598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06598

namespace NOTTKernel.R06598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,63,11],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06598
