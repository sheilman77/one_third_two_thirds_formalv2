import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,85],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[47785621331840000,7,5,6],[31259767748440000000,1,7],[2107961091972000000000,5,6,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,7,-28136164647970,25,0,0,0,3213476774843,0,0,1,1,0,3200976774843,0,1,0,12500000000,2,1,0,3200976774843,0,1,0,12500000000,3,2,1,3188476774843,0,2,2,25000000000,1,25000000000,5,2,1,6484149485018,0,1,1,-6566345420350,7,3,1,6471649485018] ++ [0,2,5,37500000000,3,-9849518130525,11,3,1,3175976774843,0,1,3,37500000000,15,4,1,6459149485018,0,2,11,-13132690840700,7,50000000000,21,3,1,6471649485018,0,1,5,37500000000,23,4,1,6459149485018,0,2,21,50000000000,7,50000000000,31,5,1,6446649485018,0,2]) ++ ([23,62500000000,15,62500000000,47,5,1,480375733632,0,1,15,29893868756930,63,6,1,467875733632,0,2,47,75000000000,31,35872642508316,69,3,1,7034289434258,0,1,5,-1650419847720,71,4,1,7021789434258,0,2,69,50000000000,7,-2200559796960,79,5,1,7009289434258,0,2,71,62500000000] ++ ([15,-2750699746200,85,4,1,7021789434258,0,2,69,50000000000,21,-2200559796960,87,5,1,7009289434258,0,3,85,62500000000,71,62500000000,23,-2750699746200,95,6,1,6996789434258,0,3,87,75000000000,79,75000000000,31,-3300839695440,111,6,1,1030515682872,0,2,79,35872642508316,47,-3300839695440,127,7] ++ [1,1018015682872,0,3,111,87500000000,95,41851416259702,63,-3850979644680,213,5,1,6003773751386,0,1,85,5090078414360,215,6,1,5991273751386,0,2,213,75000000000,87,6108094097232,223,7,1,5978773751386,0,2,215,87500000000,95,7126109780104,255,8,1,0,0,2,223,47830190011088,127,8144125462976])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,213,215,223,255],25,255,-28136164647970,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3213476774843,0,21204323734526,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,213,215,223,255]⟩] [⟨1,3200976774843,0,21191823734526,[(0, 12500000000)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,213,215,223,255]⟩]) (HAppend.hAppend [⟨2,3200976774843,0,21191823734526,[(0, 12500000000)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend [⟨3,3188476774843,0,21166823734526,[(2, 25000000000),(1, 25000000000)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6484149485018,0,34349514575226,[(1, -6566345420350)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,213,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6471649485018,0,34312014575226,[(5, 37500000000),(3, -9849518130525)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3175976774843,0,21129323734526,[(3, 37500000000)],[11,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6459149485018,0,34262014575226,[(11, -13132690840700),(7, 50000000000)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6471649485018,0,40278288326612,[(5, 37500000000)],[21,23,31,63,85,87,95,127,213,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6459149485018,0,40228288326612,[(21, 50000000000),(7, 50000000000)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6446649485018,0,40165788326612,[(23, 62500000000),(15, 62500000000)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,480375733632,0,4368145818296,[(15, 29893868756930)],[47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,467875733632,0,4293145818296,[(47, 75000000000),(31, 35872642508316)],[63,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,7034289434258,0,44216767971292,[(5, -1650419847720)],[69,71,79,85,87,95,111,127,213,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,7021789434258,0,44166767971292,[(69, 50000000000),(7, -2200559796960)],[71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,7009289434258,0,44104267971292,[(71, 62500000000),(15, -2750699746200)],[79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,7021789434258,0,50133041722678,[(69, 50000000000),(21, -2200559796960)],[85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,7009289434258,0,50070541722678,[(85, 62500000000),(71, 62500000000),(23, -2750699746200)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,6996789434258,0,49995541722678,[(87, 75000000000),(79, 75000000000),(31, -3300839695440)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,1030515682872,0,8231625462976,[(79, 35872642508316),(47, -3300839695440)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,1018015682872,0,8144125462976,[(111, 87500000000),(95, 41851416259702),(63, -3850979644680)],[127,255]⟩] (HAppend.hAppend (List.replicate 85 (default : Site)) [⟨21,6003773751386,0,47992690011088,[(85, 5090078414360)],[213,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,5991273751386,0,47917690011088,[(213, 75000000000),(87, 6108094097232)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,5978773751386,0,47830190011088,[(215, 87500000000),(95, 7126109780104)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 47830190011088),(127, 8144125462976)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,213,215,223]⟩
def initial : Sparse.Cells := [(24, 96, 936146369135092),(23, 40, -1290817766742448),(22, 12, -383946071372260),(21, 2, -62963342952600),(20, 56, -142314490492636),(19, 14, -96698728986236),(18, 28, -1107452769213100),(17, 10, -382213669391980),(16, 2, -73143499781320),(15, 9, -359731070265880),(14, 4, -153440984932230),(13, 1, -36340429916040),(12, 14, -57313932539436),(11, 5, -43317242818000),(10, 9, -337225472296280),(9, 4, -145001385693630),(8, 1, -34652510068320),(7, 5, -192786586602650),(6, 2, -56122329295940),(5, 3, -110548875625310),(4, 1, -34690010068320),(3, 2, -56197329295940),(2, 1, -28123664647970),(1, 1, -28123664647970),(0, 1, -28136164647970)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09130

namespace NOTTKernel.R09130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09130

namespace NOTTKernel.R09130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09130

namespace NOTTKernel.R09130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09130

namespace NOTTKernel.R09130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09130

namespace NOTTKernel.R09130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09130

namespace NOTTKernel.R09130
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,85],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09130
