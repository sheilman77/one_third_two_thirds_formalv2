import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026770491905,[],[[30611045348790000,7,5,6],[34694477325610000,7,6,7],[173472386628050000000,25,7,20,173],[33463114880000000,1,0],[33463114880000000,1,1],[33463114880000000,1,2],[33463114880000000,1,3],[33463114880000000,1,4],[33463114880000000,1,5],[33463114880000000,1,6],[33463114880000000,1,7]]⟩
def wire : List Int := (([8,1,-26546572565955,17,0,0,0,3496218224463,0,0,1,1,1,3492871912975,0,1,0,3346311488,2,1,1,3492871912975,0,1,0,3346311488,3,2,1,3489525601487,0,2,2,6692622976,1,6692622976,5,2,1,3489525601487,0,1,1,6692622976,7,3,1,4348510523928] ++ [0,2,5,-2576954767323,3,-2576954767323,15,4,1,4345164212440,0,1,7,13385245952,31,5,1,5102655433097,0,1,15,-3787456103285,63,6,1,1277367054586,0,1,31,22951730271066,95,6,1,3828634689999,0,1,31,7644124458588,127,7,1,3346311488,0,2,95,26777018649577,63,8918145201686]) ++ ([135,4,1,4345164212440,0,1,7,13385245952,143,5,1,4341817900952,0,2,135,16731557440,15,16731557440,159,6,1,5099309121609,0,2,143,-4544947323942,31,20077868928,191,7,1,1274020743098,0,2,159,26777018649577,63,23424180416,223,7,1,3825288378511,0,2,159,8918145201686,95,23424180416] ++ [255,8,1,0,0,3,223,30602307028088,191,10192165944784,127,26770491904]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,135,143,159,191,223,255],17,255,-26546572565955,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3496218224463,0,25555659274464,[],[0,1,2,3,5,7,15,31,63,95,127,135,143,159,191,223,255]⟩] (HAppend.hAppend [⟨1,3492871912975,0,25552312962976,[(0, 3346311488)],[1,3,5,7,15,31,63,95,127,135,143,159,191,223,255]⟩] [⟨2,3492871912975,0,25552312962976,[(0, 3346311488)],[2,3,7,15,31,63,95,127,135,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3489525601487,0,25545620340000,[(2, 6692622976),(1, 6692622976)],[3,7,15,31,63,95,127,135,143,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3489525601487,0,25545620340000,[(1, 6692622976)],[5,7,15,31,63,95,127,135,143,159,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4348510523928,0,28122575107323,[(5, -2576954767323),(3, -2576954767323)],[7,15,31,63,95,127,135,143,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,4345164212440,0,28109189861371,[(7, 13385245952)],[15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5102655433097,0,31896645964656,[(15, -3787456103285)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,1277367054586,0,8944915693590,[(31, 22951730271066)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3828634689999,0,26803789141481,[(31, 7644124458588)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,3346311488,0,26770491904,[(95, 26777018649577),(63, 8918145201686)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4345164212440,0,32440968827859,[(7, 13385245952)],[135,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4341817900952,0,32424237270419,[(135, 16731557440),(15, 16731557440)],[143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5099309121609,0,36969184594361,[(143, -4544947323942),(31, 20077868928)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1274020743098,0,10192165944784,[(159, 26777018649577),(63, 23424180416)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,3825288378511,0,30602307028088,[(159, 8918145201686),(95, 23424180416)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(223, 30602307028088),(191, 10192165944784),(127, 26770491904)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,95,127,135,143,159,191,223]⟩
def initial : Sparse.Cells := [(16, 30, 106356511872018),(15, 12, -295769082714096),(14, 12, -89116404245643),(13, 9, -300372357677841),(12, 6, -174500229572532),(11, 3, -87300309458586),(10, 6, 1547700205869),(9, 3, -75730304392677),(8, 3, -29807486955243),(7, 3, -98662677768441),(6, 3, -87300309458586),(5, 3, -87340465196442),(4, 1, -26536533631491),(3, 2, -53073067262982),(2, 1, -26543226254467),(1, 1, -26543226254467),(0, 1, -26546572565955)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07988

namespace NOTTKernel.R07988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07988

namespace NOTTKernel.R07988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07988

namespace NOTTKernel.R07988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07988

namespace NOTTKernel.R07988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07988

namespace NOTTKernel.R07988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07988

namespace NOTTKernel.R07988
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07988
