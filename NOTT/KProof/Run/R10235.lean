import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057957502905,[],[[48976459361150000,7,5,6],[1479515653858000000000,5,6,8],[10235406388500000,32,7,20000,171607,9245,3],[17090651411285000000,32,8,200,1849,9245,3],[64397225450000000,1,0],[64397225450000000,1,1],[64397225450000000,1,2],[64397225450000000,1,3],[64397225450000000,1,4],[64397225450000000,1,5],[64397225450000000,1,6],[64397225450000000,1,7],[64397225450000000,1,8]]⟩
def wire : List Int := (([9,7,-31073861180002,21,0,0,0,3680795912931,0,0,1,1,0,3674356190386,0,1,0,6439722545,2,1,0,3674356190386,0,1,0,6439722545,3,2,1,3667916467841,0,2,2,12879445090,1,12879445090,5,2,1,3667916467841,0,1,1,12879445090,7,3,1,6358302296576] ++ [0,2,5,-8071157486205,3,-8071157486205,15,4,1,6351862574031,0,1,7,25758890180,23,4,1,6351862574031,0,1,7,25758890180,31,5,1,6345422851486,0,2,23,32198612725,15,32198612725,47,5,1,230467017950,0,1,15,30606977780405,63,6,1,224027295405,0,2,47,38638335270]) ++ ([31,36728373336486,71,4,1,8290477202430,0,1,7,-7728699623416,79,5,1,8284037479885,0,2,71,32198612725,15,-9660874529270,87,5,1,8284037479885,0,2,71,32198612725,23,-9660874529270,95,6,1,8277597757340,0,3,87,38638335270,79,38638335270,31,-11593049435124,111,6,1,2162641923804,0,2] ++ ([79,36728373336486,47,-11593049435124,127,7,1,2156202201259,0,3,111,45078057815,95,42849768892567,63,-13525224340978,191,7,1,12879445090,0,1,63,1478034952205,255,8,1,1945054350944,0,2,191,-15457399246832,127,1689182802520,383,8,1,211147850315,0,1,127,15560434807552,511,9,1,0,0,2] ++ [383,1900330652835,255,17505489158496])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,383,511],21,511,-31073861180002,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3680795912931,0,26145661551154,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,383,511]⟩] [⟨1,3674356190386,0,26139221828609,[(0, 6439722545)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,3674356190386,0,26139221828609,[(0, 6439722545)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,383,511]⟩] [⟨3,3667916467841,0,26126342383519,[(2, 12879445090),(1, 12879445090)],[3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3667916467841,0,26126342383519,[(1, 12879445090)],[5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6358302296576,0,34197499869724,[(5, -8071157486205),(3, -8071157486205)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6351862574031,0,34171740979544,[(7, 25758890180)],[15,31,47,63,79,95,111,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6351862574031,0,40286696813080,[(7, 25758890180)],[23,31,63,87,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6345422851486,0,40254498200355,[(23, 32198612725),(15, 32198612725)],[31,63,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,230467017950,0,3564763199139,[(15, 30606977780405)],[47,63,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,224027295405,0,3526124863869,[(47, 38638335270),(31, 36728373336486)],[63,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,8290477202430,0,54266415467413,[(7, -7728699623416)],[71,79,87,95,111,127,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,8284037479885,0,54234216854688,[(71, 32198612725),(15, -9660874529270)],[79,95,111,127,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,8284037479885,0,60349172688224,[(71, 32198612725),(23, -9660874529270)],[87,95,127,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,8277597757340,0,60310534352954,[(87, 38638335270),(79, 38638335270),(31, -11593049435124)],[95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,2162641923804,0,17505843518202,[(79, 36728373336486),(47, -11593049435124)],[111,127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2156202201259,0,17460765460387,[(111, 45078057815),(95, 42849768892567),(63, -13525224340978)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,12879445090,0,2048089911664,[(63, 1478034952205)],[191,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1945054350944,0,17505489158496,[(191, -15457399246832),(127, 1689182802520)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨19,211147850315,0,1900330652835,[(127, 15560434807552)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 1900330652835),(255, 17505489158496)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,383]⟩
def initial : Sparse.Cells := [(20, 81, 525810309372600),(19, 36, 167114965002126),(18, 45, -497463571263906),(17, 9, -26096870863392),(16, 36, -393060688069746),(15, 9, -126636843711192),(14, 18, -876999182443056),(13, 6, -286749046940775),(12, 6, -286749046940775),(11, 3, -140563197365964),(10, 9, -39399185433237),(9, 3, -25478888483961),(8, 6, -234406451974002),(7, 3, -117299821825176),(6, 3, -117299821825176),(5, 3, -117377098495716),(4, 1, -31054542012367),(3, 2, -62109084024734),(2, 1, -31067421457457),(1, 1, -31067421457457),(0, 1, -31073861180002)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,6,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10235

namespace NOTTKernel.R10235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10235

namespace NOTTKernel.R10235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10235

namespace NOTTKernel.R10235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10235

namespace NOTTKernel.R10235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10235

namespace NOTTKernel.R10235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10235

namespace NOTTKernel.R10235
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10235
