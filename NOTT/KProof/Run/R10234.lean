import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,63,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055118603322,[],[[113129468371900000,3,4,5,4],[44343526581400000,7,5,6],[1735262160013000000000,5,6,8],[13495452490640000000,32,8,200,1849,9245,3],[61242892580000000,1,0],[61242892580000000,1,1],[61242892580000000,1,2],[61242892580000000,1,3],[61242892580000000,1,4],[61242892580000000,1,5],[61242892580000000,1,6],[61242892580000000,1,7],[61242892580000000,1,8]]⟩
def wire : List Int := (([9,7,-22403086003297,22,0,0,0,2754209101448,0,0,1,1,0,2748084812190,0,1,0,6124289258,2,1,0,2748084812190,0,1,0,6124289258,3,2,1,2741960522932,0,2,2,12248578516,1,12248578516,5,2,1,2741960522932,0,1,1,12248578516,7,3,1,5678467152454] ++ [0,2,5,-8809519888566,3,-8809519888566,15,4,1,5672342863196,0,1,7,24497157032,23,4,1,4435837773892,0,1,7,4970517514248,31,5,1,4429713484634,0,2,23,30621446290,15,6213146892810,47,5,1,1261002246337,0,1,15,22056703084295,63,6,1,18372867775,0,2,47,7455776271372]) ++ ([31,26468043701154,71,4,1,6636171201310,0,1,7,-3830816195424,79,5,1,6630046912052,0,2,71,30621446290,15,-4788520244280,87,5,1,5393541822748,0,2,71,6213146892810,23,-4788520244280,95,6,1,5387417533490,0,3,87,36745735548,79,7455776271372,31,-5746224293136,111,6,1,2218706295193,0,2] ++ ([79,26468043701154,47,-5746224293136,127,7,1,976076916631,0,3,111,8698405649934,95,30879384318013,63,-6703928341992,191,7,1,12248578517,0,1,63,42870024806,255,8,1,969952627373,0,2,191,-7661632390848,127,48994314064,367,7,1,1248753667820,0,1,111,6789668391611,383,8,1,6124289258,0,2] ++ [367,9941035028496,127,7759621018984,511,9,1,0,0,2,383,55118603322,255,8729573646357])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,367,383,511],22,511,-22403086003297,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2754209101448,0,21856640772221,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,367,383,511]⟩] [⟨1,2748084812190,0,21850516482963,[(0, 6124289258)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend [⟨2,2748084812190,0,21850516482963,[(0, 6124289258)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,367,383,511]⟩] (HAppend.hAppend [⟨3,2741960522932,0,21838267904447,[(2, 12248578516),(1, 12248578516)],[3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2741960522932,0,21838267904447,[(1, 12248578516)],[5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,367,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5678467152454,0,30647787793013,[(5, -8809519888566),(3, -8809519888566)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5672342863196,0,30623290635981,[(7, 24497157032)],[15,31,47,63,79,95,111,127,191,255,367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4435837773892,0,27609476427758,[(7, 4970517514248)],[23,31,63,87,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4429713484634,0,27578854981468,[(23, 30621446290),(15, 6213146892810)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1261002246337,0,8566587551686,[(15, 22056703084295)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,18372867775,0,1110811280314,[(47, 7455776271372),(31, 26468043701154)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6636171201310,0,43011810419684,[(7, -3830816195424)],[71,79,87,95,111,127,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,6630046912052,0,42981188973394,[(71, 30621446290),(15, -4788520244280)],[79,95,111,127,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,5393541822748,0,38730869675867,[(71, 6213146892810),(23, -4788520244280)],[87,95,127,255,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5387417533490,0,38694123940319,[(87, 36745735548),(79, 7455776271372),(31, -5746224293136)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,2218706295193,0,16513145272240,[(79, 26468043701154),(47, -5746224293136)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,976076916631,0,7814739622306,[(111, 8698405649934),(95, 30879384318013),(63, -6703928341992)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,12248578517,0,1067941255509,[(63, 42870024806)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,969952627373,0,8729573646357,[(191, -7661632390848),(127, 48994314064)],[255,511]⟩] (List.replicate 111 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1248753667820,0,9996153631818,[(111, 6789668391611)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,6124289258,0,55118603322,[(367, 9941035028496),(127, 7759621018984)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 55118603322),(255, 8729573646357)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,367,383]⟩
def initial : Sparse.Cells := [(21, 90, 540663390904338),(20, 45, 271532494443717),(19, 9, -37520545149951),(18, 45, -126180254774934),(17, 9, 773273782614),(16, 36, -59762632346220),(15, 9, -98627560674450),(14, 18, -535301728726842),(13, 6, -179472414242472),(12, 6, -212858051653680),(11, 3, -105075147658539),(10, 9, 387443559360),(9, 3, -27339098348286),(8, 6, -153449049113394),(7, 3, -78671146529523),(6, 3, -93509207601171),(5, 3, -93582699072267),(4, 1, -22384713135523),(3, 2, -44769426271046),(2, 1, -22396961714039),(1, 1, -22396961714039),(0, 1, -22403086003297)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10234

namespace NOTTKernel.R10234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10234

namespace NOTTKernel.R10234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10234

namespace NOTTKernel.R10234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10234

namespace NOTTKernel.R10234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10234

namespace NOTTKernel.R10234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10234

namespace NOTTKernel.R10234
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,63,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10234
