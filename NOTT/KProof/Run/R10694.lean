import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017284420152,[],[[37676511672270000,7,5,6],[32222454089180000,7,6,7],[301010342385500000,6,7],[21605525190000000,1,0],[21605525190000000,1,1],[21605525190000000,1,2],[21605525190000000,1,3],[21605525190000000,1,4],[21605525190000000,1,5],[21605525190000000,1,6],[21605525190000000,1,7]]⟩
def wire : List Int := (([8,7,-26172017010118,19,0,0,0,3027387844004,0,0,1,1,0,3025227291485,0,1,0,2160552519,2,1,0,3025227291485,0,1,0,2160552519,3,2,1,3023066738966,0,2,2,4321105038,1,4321105038,5,2,1,3023066738966,0,1,1,4321105038,7,3,1,4101734901253] ++ [0,2,5,-3236004486861,3,-3236004486861,15,4,1,5036024046349,0,1,7,-3737156580384,31,5,1,5033863493830,0,1,15,10802762595,63,6,1,327602076470,0,1,31,28237568504160,79,5,1,4778380155753,0,1,15,1288219452980,95,6,1,4776219603234,0,2,79,12963315114,31,1545863343576]) ++ ([127,7,1,69958185874,0,2,95,32943829921520,63,1803507234172,135,4,1,4031776715379,0,1,7,279832743496,143,5,1,4966065860475,0,2,135,-4671445725480,15,349790929370,159,6,1,4963905307956,0,2,143,12963315114,31,419749115244,191,7,1,257643890596,0,2,159,32943829921520,63,489707301118] ++ [207,6,1,4708421969879,0,2,143,1545863343576,79,419749115244,223,7,1,4706261417360,0,3,207,15123867633,159,1803507234172,95,489707301118,255,8,1,0,0,3,223,37650091338880,191,2061151124768,127,559665486992]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,135,143,159,191,207,223,255],19,255,-26172017010118,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3027387844004,0,23644864578231,[],[0,1,2,3,5,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩] [⟨1,3025227291485,0,23642704025712,[(0, 2160552519)],[1,3,5,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend [⟨2,3025227291485,0,23642704025712,[(0, 2160552519)],[2,3,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩] [⟨3,3023066738966,0,23638382920674,[(2, 4321105038),(1, 4321105038)],[3,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3023066738966,0,23638382920674,[(1, 4321105038)],[5,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4101734901253,0,26874387407535,[(5, -3236004486861),(3, -3236004486861)],[7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5036024046349,0,30611543987919,[(7, -3737156580384)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5033863493830,0,30600741225324,[(15, 10802762595)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,327602076470,0,2363172721164,[(31, 28237568504160)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4778380155753,0,33516458723626,[(15, 1288219452980)],[79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4776219603234,0,33503495408512,[(79, 12963315114),(31, 1545863343576)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,69958185874,0,559665486992,[(95, 32943829921520),(63, 1803507234172)],[127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4031776715379,0,30346498635922,[(7, 279832743496)],[135,143,159,191,207,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4966065860475,0,35017944361402,[(135, -4671445725480),(15, 349790929370)],[143,159,191,207,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4963905307956,0,35004981046288,[(143, 12963315114),(31, 419749115244)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,257643890596,0,2061151124768,[(159, 32943829921520),(63, 489707301118)],[191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,4708421969879,0,37665215206513,[(143, 1545863343576),(79, 419749115244)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,4706261417360,0,37650091338880,[(207, 15123867633),(159, 1803507234172),(95, 489707301118)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 37650091338880),(191, 2061151124768),(127, 559665486992)],[255]⟩]))))))).toArray,[3,5,7,15,31,63,79,95,127,135,143,159,191,207,223]⟩
def initial : Sparse.Cells := [(18, 45, 163507960684197),(17, 24, -753508715272647),(16, 9, -284763178428816),(15, 12, -14500212932862),(14, 9, -297792828670743),(13, 6, -199746174935526),(12, 3, -87365121287778),(11, 9, -1856106123558),(10, 6, -190258631896041),(9, 3, -95551430900478),(8, 3, -14670975459153),(7, 3, -99383680971633),(6, 3, -99416089259418),(5, 3, -88204619518266),(4, 1, -26165535352561),(3, 2, -52331070705122),(2, 1, -26169856457599),(1, 1, -26169856457599),(0, 1, -26172017010118)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,47,[1,2,3,4,8,9,10,11,12,13,14,15,17,18,19,20,21,22,23,24,25,27,28,29,30,31,32,33,34,36,37,38,39,40,41,42,44,45,46]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10694

namespace NOTTKernel.R10694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10694

namespace NOTTKernel.R10694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10694

namespace NOTTKernel.R10694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10694

namespace NOTTKernel.R10694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10694

namespace NOTTKernel.R10694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10694

namespace NOTTKernel.R10694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10694
