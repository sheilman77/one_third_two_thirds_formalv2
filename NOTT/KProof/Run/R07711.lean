import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001977418448,[],[[179097457136600000,0,5,6],[370748936638000000,0,6,7],[373117933623000000,0,7,8],[11461364151400000,4,7,8],[32787154225450000000,26,8,20,177],[2197131610000000,1,0],[2197131610000000,1,1],[2197131610000000,1,2],[2197131610000000,1,3],[2197131610000000,1,4],[2197131610000000,1,5],[2197131610000000,1,6],[2197131610000000,1,7],[2197131610000000,1,8]]⟩
def wire : List Int := (([9,1,-8851261404584,26,0,0,0,657720502956,0,0,1,1,1,657500789795,0,1,0,219713161,2,1,1,657500789795,0,1,0,219713161,3,2,1,657281076634,0,2,2,439426322,1,439426322,5,2,1,657281076634,0,1,1,439426322,7,3,1,657061363473] ++ ([0,2,5,659139483,3,659139483,15,4,1,656841650312,0,1,7,878852644,23,4,1,665185523415,0,1,7,-32496639768,31,5,1,664965810254,0,2,23,1098565805,15,-40620799710,47,5,1,664965810254,0,1,15,-40620799710,63,6,1,673089970196,0,2,47,-48744959652] ++ [31,-48744959652,79,5,1,656621937151,0,1,15,1792073137171,95,6,1,664746097093,0,2,79,-48744959652,31,1792292850332,111,6,1,664746097093,0,2,79,-48744959652,47,1318278966,127,7,1,672870257035,0,3,111,-56869119594,95,-56869119594,63,1537992127,151,5,1,542008295638,0,1])) ++ ([23,4323375505265,159,6,1,541788582477,0,2,151,1318278966,31,4446552733042,191,7,1,549912742419,0,2,159,-56869119594,63,4569729960819,223,7,1,541568869316,0,2,159,1792512563493,95,862240594439,255,8,1,549693029258,0,3,223,-64993279536,191,1757705288,127,985417822216,303,6,1,115272780996] ++ ([0,1,47,7029337511778,319,7,1,123396940938,0,2,303,-56869119594,63,7579030541036,367,7,1,115053067835,0,2,303,1537992127,111,7579030541036,383,8,1,123177227777,0,3,367,-64993279536,319,1757705288,127,8128723570294,447,8,1,219713161,0,2,319,4692907188596,191,4397544234064,511,9] ++ [1,0,0,3,447,1977418449,383,1108595049993,255,4947237263322])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,303,319,367,383,447,511],26,511,-8851261404584,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,657720502956,0,5838680576810,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨1,657500789795,0,5838460863649,[(0, 219713161)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,303,319,367,383,447,511]⟩] [⟨2,657500789795,0,5838460863649,[(0, 219713161)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,303,319,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,657281076634,0,5838021437327,[(2, 439426322),(1, 439426322)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,657281076634,0,5838021437327,[(1, 439426322)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,303,319,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,657061363473,0,5837362297844,[(5, 659139483),(3, 659139483)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,303,319,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,656841650312,0,5836483445200,[(7, 878852644)],[15,31,47,63,79,95,111,127,159,191,223,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,665185523415,0,5886546683818,[(7, -32496639768)],[23,31,63,95,127,151,159,191,223,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,664965810254,0,5885448118013,[(23, 1098565805),(15, -40620799710)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,664965810254,0,5877104244910,[(15, -40620799710)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,673089970196,0,5934193077665,[(47, -48744959652),(31, -48744959652)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,656621937151,0,5695739618573,[(15, 1792073137171)],[79,95,111,127,223,255,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,664746097093,0,5744484578225,[(79, -48744959652),(31, 1792292850332)],[95,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,664746097093,0,5875785965944,[(79, -48744959652),(47, 1318278966)],[111,127,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,672870257035,0,5932655085538,[(111, -56869119594),(95, -56869119594),(63, 1537992127)],[127,255,383,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨15,542008295638,0,4343970811885,[(23, 4323375505265)],[151,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,541788582477,0,4342652532919,[(151, 1318278966),(31, 4446552733042)],[159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,549912742419,0,4399521652513,[(159, -56869119594),(63, 4569729960819)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,541568869316,0,4882243983786,[(159, 1792512563493),(95, 862240594439)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,549693029258,0,4947237263322,[(223, -64993279536),(191, 1757705288),(127, 985417822216)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,115272780996,0,1045139762584,[(47, 7029337511778)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,123396940938,0,1110352755281,[(303, -56869119594),(63, 7579030541036)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨22,115053067835,0,1043601770457,[(303, 1537992127),(111, 7579030541036)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,123177227777,0,1108595049993,[(367, -64993279536),(319, 1757705288),(127, 8128723570294)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,219713161,0,1977418449,[(319, 4692907188596),(191, 4397544234064)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 1977418449),(383, 1108595049993),(255, 4947237263322)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(25, 135, 28528663017243),(24, 30, 37397377169715),(23, 45, -24639121542012),(22, 9, -8084554127640),(21, 12, -17961213843891),(20, 3, -5581042682718),(19, 60, -331009928212935),(18, 18, -80290751941788),(17, 18, -80112091462698),(16, 9, -40307000362008),(15, 3, -13677192780363),(14, 24, -193118872205169),(13, 6, -47982308667519),(12, 9, -63876530001168),(11, 3, -21170973407409),(10, 9, -80420838671715),(9, 3, -26669055218052),(8, 6, -53313078816795),(7, 3, -26647319296158),(6, 3, -26547192818922),(5, 3, -26549829376854),(4, 1, -8850602265101),(3, 2, -17701204530202),(2, 1, -8851041691423),(1, 1, -8851041691423),(0, 1, -8851261404584)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,93,[]⟩]
def batchB001 : List Choice := [⟨2,67,[]⟩]
def batchB002 : List Choice := [⟨3,54,[]⟩]
def batchB003 : List Choice := [⟨5,54,[]⟩]
def batchB004 : List Choice := [⟨7,42,[]⟩,⟨15,25,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,12,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,3,[]⟩,⟨127,2,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,1,[]⟩,⟨303,4,[]⟩,⟨319,1,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R07711

namespace NOTTKernel.R07711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07711

namespace NOTTKernel.R07711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07711

namespace NOTTKernel.R07711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07711

namespace NOTTKernel.R07711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07711

namespace NOTTKernel.R07711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07711

namespace NOTTKernel.R07711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07711

namespace NOTTKernel.R07711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07711

namespace NOTTKernel.R07711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07711

namespace NOTTKernel.R07711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07711

namespace NOTTKernel.R07711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB008)))
end NOTTKernel.R07711

namespace NOTTKernel.R07711
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07711
