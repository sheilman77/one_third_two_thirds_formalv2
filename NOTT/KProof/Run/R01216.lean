import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,255],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042756680907,[],[[50000000000000000,7,6,7],[250000000000000000000,26,8,20,177],[47507423230000000,1,0],[47507423230000000,1,1],[47507423230000000,1,2],[47507423230000000,1,3],[47507423230000000,1,4],[47507423230000000,1,5],[47507423230000000,1,6],[47507423230000000,1,7],[47507423230000000,1,8]]⟩
def wire : List Int := (([9,4,-42856182500612,23,0,0,0,5042756680907,0,0,1,1,1,5038005938584,0,1,0,4750742323,2,1,1,5038005938584,0,1,0,4750742323,3,2,1,5033255196261,0,2,2,9501484646,1,9501484646,5,2,1,5033255196261,0,1,1,9501484646,7,3,1,5028504453938] ++ [0,2,5,14252226969,3,14252226969,9,2,1,5033255196261,0,1,1,9501484646,11,3,1,5028504453938,0,2,9,14252226969,3,14252226969,13,3,1,5028504453938,0,2,9,14252226969,5,14252226969,15,4,1,5023753711615,0,3,13,19002969292,11,19002969292,7,19002969292,23,4]) ++ ([1,5023753711615,0,1,7,19002969292,31,5,1,6261752969292,0,2,23,-6189996288385,15,-6189996288385,39,4,1,5023753711615,0,1,7,19002969292,47,5,1,5019002969292,0,2,39,23753711615,15,23753711615,55,5,1,5019002969292,0,2,39,23753711615,23,23753711615,63,6,1,6257002226969] ++ ([0,3,55,-7427995546062,47,-7427995546062,31,28504453938,95,6,1,14252226969,0,1,31,37485004453938,127,7,1,9501484646,0,2,95,33255196261,63,43732505196261,159,6,1,11257002226969,0,1,31,-29971495546062,191,7,1,11252251484646,0,2,159,33255196261,63,-34966744803739,223,7,1,5009501484646] ++ [0,2,159,43732505196261,95,-34966744803739,255,8,1,5004750742323,0,3,223,38005938584,191,49980005938584,127,-39961994061416,511,9,1,0,0,1,255,45042756680907])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,511],23,511,-42856182500612,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5042756680907,0,36456533404535,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] [⟨1,5038005938584,0,36451782662212,[(0, 4750742323)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,5038005938584,0,36451782662212,[(0, 4750742323)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend [⟨3,5033255196261,0,36442281177566,[(2, 9501484646),(1, 9501484646)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5033255196261,0,36442281177566,[(1, 9501484646)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5028504453938,0,36428028950597,[(5, 14252226969),(3, 14252226969)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5033255196261,0,36442281177566,[(1, 9501484646)],[9,11,13,15,31,47,63,95,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5028504453938,0,36428028950597,[(9, 14252226969),(3, 14252226969)],[11,15,31,47,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5028504453938,0,36428028950597,[(9, 14252226969),(5, 14252226969)],[13,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5023753711615,0,36409025981305,[(13, 19002969292),(11, 19002969292),(7, 19002969292)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5023753711615,0,36409025981305,[(7, 19002969292)],[23,31,55,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6261752969292,0,42599022269690,[(23, -6189996288385),(15, -6189996288385)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5023753711615,0,41409025981305,[(7, 19002969292)],[39,47,55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5019002969292,0,41385272269690,[(39, 23753711615),(15, 23753711615)],[47,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5019002969292,0,41385272269690,[(39, 23753711615),(23, 23753711615)],[55,63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6257002226969,0,48813267815752,[(55, -7427995546062),(47, -7427995546062),(31, 28504453938)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,14252226969,0,5114017815752,[(31, 37485004453938)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,9501484646,0,5080762619491,[(95, 33255196261),(63, 43732505196261)],[127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,11257002226969,0,88813267815752,[(31, -29971495546062)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,11252251484646,0,95022762619491,[(159, 33255196261),(63, -34966744803739)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,5009501484646,0,45080762619491,[(159, 43732505196261),(95, -34966744803739)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,5004750742323,0,45042756680907,[(223, 38005938584),(191, 49980005938584),(127, -39961994061416)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨22,0,0,0,[(255, 45042756680907)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(22, 100, 463183340392300),(21, 100, -4041092327698400),(20, 22, -898898807742496),(19, 39, -3239666306907152),(18, 11, -868671836030119),(17, 39, -294065806907152),(16, 11, -126650336030119),(15, 28, -1392291423531212),(14, 6, -256709528194602),(13, 11, -470634135023437),(12, 3, -128426025232146),(11, 11, -538985385023437),(10, 3, -128426025232146),(9, 8, -342469400619056),(8, 2, -85655356093348),(7, 3, -128483034140022),(6, 1, -42841930273643),(5, 3, -128483034140022),(4, 1, -42841930273643),(3, 2, -85683860547286),(2, 1, -42851431758289),(1, 1, -42851431758289),(0, 1, -42856182500612)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,13,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def batchB014 : List Choice := [⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R01216

namespace NOTTKernel.R01216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01216

namespace NOTTKernel.R01216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01216

namespace NOTTKernel.R01216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01216

namespace NOTTKernel.R01216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01216

namespace NOTTKernel.R01216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01216

namespace NOTTKernel.R01216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R01216

namespace NOTTKernel.R01216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,255],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01216
