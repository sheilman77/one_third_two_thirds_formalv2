import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027703930504,[],[[50000000000000000,7,4,5],[2012633692868000000000,5,5,7],[149368315356600000000,25,7,20,173],[34629913130000000,1,0],[34629913130000000,1,1],[34629913130000000,1,2],[34629913130000000,1,3],[34629913130000000,1,4],[34629913130000000,1,5],[34629913130000000,1,6],[34629913130000000,1,7]]⟩
def wire : List Int := (([8,4,-24337313599473,21,0,0,0,3015070237636,0,0,1,1,1,3011607246323,0,1,0,3462991313,2,1,1,3011607246323,0,1,0,3462991313,3,2,1,6263527947878,0,2,2,-6503841403110,1,-6503841403110,5,2,1,3008144255010,0,1,1,6925982626,7,3,1,6260064956565] ++ [0,2,5,-9755762104665,3,10388973939,9,2,1,3008144255010,0,1,1,6925982626,11,3,1,6260064956565,0,2,9,-9755762104665,3,10388973939,13,3,1,3004681263697,0,2,9,10388973939,5,10388973939,15,4,1,6256601965252,0,3,13,-13007682806220,11,13851965252,7,13851965252,23,4]) ++ ([1,13851965252,0,1,7,24984851965252,31,5,1,10388973939,0,2,23,17314956565,15,31231064956565,35,3,1,7234797570829,0,1,3,-2913808868853,39,4,1,7231334579516,0,2,35,13851965252,7,-3885078491804,43,4,1,7231334579516,0,2,35,13851965252,11,-3885078491804,47,5,1,7227871588203] ++ ([0,3,43,17314956565,39,17314956565,15,-4856348114755,55,5,1,985121588203,0,2,39,31231064956565,23,-4856348114755,63,6,1,981658596890,0,3,55,20777947878,47,37477277947878,31,-5827617737706,95,6,1,6925982626,0,1,31,20777947878,127,7,1,978195605577,0,2,95,-6798887360657,63,24240939191] ++ [255,8,1,0,0,1,127,7825564844616])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,255],21,255,-24337313599473,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3015070237636,0,16304249222928,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,255]⟩] [⟨1,3011607246323,0,16300786231615,[(0, 3462991313)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,3011607246323,0,19556169924483,[(0, 3462991313)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,255]⟩] [⟨3,6263527947878,0,26060011327593,[(2, -6503841403110),(1, -6503841403110)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3008144255010,0,16293860248989,[(1, 6925982626)],[5,7,13,15,23,31,39,47,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6260064956565,0,26049622353654,[(5, -9755762104665),(3, 10388973939)],[7,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3008144255010,0,19281226556121,[(1, 6925982626)],[9,11,13,15,31,43,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6260064956565,0,32292372353654,[(9, -9755762104665),(3, 10388973939)],[11,15,31,43,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3004681263697,0,19270837582182,[(9, 10388973939),(5, 10388973939)],[13,15,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6256601965252,0,32278520388402,[(13, -13007682806220),(11, 13851965252),(7, 13851965252)],[15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,13851965252,0,1064770388402,[(7, 24984851965252)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,10388973939,0,1047455431837,[(23, 17314956565),(15, 31231064956565)],[31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,7234797570829,0,39115500653502,[(3, -2913808868853)],[35,39,43,47,55,63,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,7231334579516,0,39101648688250,[(35, 13851965252),(7, -3885078491804)],[39,47,55,63,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,7231334579516,0,45344398688250,[(35, 13851965252),(11, -3885078491804)],[43,47,63,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,7227871588203,0,45327083731685,[(43, 17314956565),(39, 17314956565),(15, -4856348114755)],[47,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,985121588203,0,7870583731685,[(39, 31231064956565),(23, -4856348114755)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,981658596890,0,7849805783807,[(55, 20777947878),(47, 37477277947878),(31, -5827617737706)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6925982626,0,1026677483959,[(31, 20777947878)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,978195605577,0,7825564844616,[(95, -6798887360657),(63, 24240939191)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(127, 7825564844616)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127]⟩
def initial : Sparse.Cells := [(20, 48, 130256408152848),(19, 48, -245370704388720),(18, 11, -36693625694072),(17, 37, -134786232477488),(16, 8, -54064282580560),(15, 18, -654453198306260),(14, 5, -174867826110015),(13, 5, -174867826110015),(12, 2, -67503001760246),(11, 11, -36922183120730),(10, 3, -20782736909105),(9, 8, -266039910733840),(8, 2, -48633071303190),(7, 3, -95737292804861),(6, 1, -24326924625534),(5, 3, -95737292804861),(4, 1, -24326924625534),(3, 2, -61675384022540),(2, 1, -24333850608160),(1, 1, -24333850608160),(0, 1, -24337313599473)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,15,[]⟩,⟨7,12,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨23,14,[]⟩]
def batchB010 : List Choice := [⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R00970

namespace NOTTKernel.R00970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00970

namespace NOTTKernel.R00970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00970

namespace NOTTKernel.R00970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00970

namespace NOTTKernel.R00970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00970

namespace NOTTKernel.R00970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00970

namespace NOTTKernel.R00970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R00970

namespace NOTTKernel.R00970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00970
