import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,5,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10093884293968,[],[[40000640010240000,7,5,6],[25117355367460000000,1,7],[2500000000000000000000,5,6,7],[999935998976000,28,4,6,3],[117355367460000000,1,0],[117355367460000000,1,1],[117355367460000000,1,2],[117355367460000000,1,3],[117355367460000000,1,4],[117355367460000000,1,5],[117355367460000000,1,6]]⟩
def wire : List Int := (([8,7,-20419814655190,24,0,0,0,2593884293967,0,0,1,1,0,2582148757221,0,1,0,11735536746,2,1,0,2582148757221,0,1,0,11735536746,3,2,1,2570413220475,0,2,2,23471073492,1,23471073492,5,2,1,6064629127930,0,1,1,-6964960741418,7,3,1,6052893591184] ++ [0,2,5,35206610238,3,-10447441112127,15,4,1,6041158054438,0,1,7,46942146984,23,4,1,5041222055462,0,1,7,4046686142888,31,5,1,5029486518716,0,2,23,58677683730,15,5058357678610,47,5,1,1035142609214,0,1,15,25030077226120,63,6,1,23471073492,0,2,47,6070029214332]) ++ ([31,30036092671344,69,3,1,6052893591184,0,1,5,35206610238,71,4,1,6041158054438,0,2,69,46942146984,7,46942146984,79,5,1,6029422517692,0,2,71,58677683730,15,58677683730,87,5,1,5029486518716,0,2,71,5058357678610,23,58677683730,95,6,1,5017750981970,0,3,87,70413220476] ++ ([79,6070029214332,31,70413220476,111,6,1,1023407072468,0,2,79,30036092671344,47,70413220476,127,7,1,11735536746,0,3,111,7081700750054,95,35042108116568,63,82148757222,199,5,1,6029422517692,0,1,71,58677683730,207,6,1,6017686980946,0,2,199,70413220476,79,70413220476,215,6,1,5017750981970] ++ [0,2,199,6070029214332,87,70413220476,223,7,1,5006015445224,0,3,215,82148757222,207,7081700750054,95,82148757222,239,7,1,1011671535722,0,2,207,35042108116568,111,82148757222,255,8,1,0,0,3,239,8093372285776,223,40048123561792,127,93884293968])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,199,207,215,223,239,255],24,255,-20419814655190,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2593884293967,0,20910847136737,[],[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,199,207,215,223,239,255]⟩] [⟨1,2582148757221,0,20899111599991,[(0, 11735536746)],[1,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,199,207,215,223,239,255]⟩]) (HAppend.hAppend [⟨2,2582148757221,0,20899111599991,[(0, 11735536746)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨3,2570413220475,0,20875640526499,[(2, 23471073492),(1, 23471073492)],[3,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6064629127930,0,31358288248864,[(1, -6964960741418)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6052893591184,0,31323081638626,[(5, 35206610238),(3, -10447441112127)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6041158054438,0,31276139491642,[(7, 46942146984)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5041222055462,0,30270803406264,[(7, 4046686142888)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,5029486518716,0,30212125722534,[(23, 58677683730),(15, 5058357678610)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1035142609214,0,6246062265522,[(15, 25030077226120)],[47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,23471073492,0,176033051190,[(47, 6070029214332),(31, 30036092671344)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,6052893591184,0,37317297546080,[(5, 35206610238)],[69,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,6041158054438,0,37270355399096,[(69, 46942146984),(7, 46942146984)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6029422517692,0,37211677715366,[(71, 58677683730),(15, 58677683730)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,5029486518716,0,35206405631012,[(71, 5058357678610),(23, 58677683730)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,5017750981970,0,35135992410536,[(87, 70413220476),(79, 6070029214332),(31, 70413220476)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1023407072468,0,7175585044022,[(79, 30036092671344),(47, 70413220476)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,11735536746,0,93884293968,[(111, 7081700750054),(95, 35042108116568),(63, 82148757222)],[127,255]⟩] (List.replicate 71 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6029422517692,0,43205893622820,[(71, 58677683730)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,6017686980946,0,43135480402344,[(199, 70413220476),(79, 70413220476)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5017750981970,0,40130272319014,[(199, 6070029214332),(87, 70413220476)],[215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,5006015445224,0,40048123561792,[(215, 82148757222),(207, 7081700750054),(95, 82148757222)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,1011671535722,0,8093372285776,[(207, 35042108116568),(111, 82148757222)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 8093372285776),(223, 40048123561792),(127, 93884293968)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(23, 102, 1241652218188184),(22, 21, 58630236581140),(21, 42, -987221518549440),(20, 11, -263748681684848),(19, 11, -319745097627504),(18, 4, -115917285490550),(17, 39, 314600005095172),(16, 10, -7909342645824),(15, 20, -484173058961564),(14, 7, -172604405594958),(13, 7, -204602357562190),(12, 4, -116151996225470),(11, 1, -27337833249624),(10, 9, 34283898055662),(9, 3, -13770873444470),(8, 6, -150371872170928),(7, 3, -76861873135118),(6, 3, -88861105122830),(5, 3, -89001931563782),(4, 1, -27373039859862),(3, 2, -40769216089904),(2, 1, -20408079118444),(1, 1, -20408079118444),(0, 1, -20419814655190)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10209

namespace NOTTKernel.R10209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10209

namespace NOTTKernel.R10209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10209

namespace NOTTKernel.R10209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10209

namespace NOTTKernel.R10209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10209

namespace NOTTKernel.R10209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10209

namespace NOTTKernel.R10209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,5,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10209
