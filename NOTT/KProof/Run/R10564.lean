import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,7,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068066111656,[],[[28374685407200000,7,4,5],[35812657296400000,7,5,6],[17991411287770000000,1,7],[1790632864820000000000,5,6,7],[85082639570000000,1,0],[85082639570000000,1,1],[85082639570000000,1,2],[85082639570000000,1,3],[85082639570000000,1,4],[85082639570000000,1,5],[85082639570000000,1,6]]⟩
def wire : List Int := (([8,7,-14274812065433,17,0,0,0,1858698976474,0,0,1,1,0,1850190712517,0,1,0,8508263957,2,1,0,1850190712517,0,1,0,8508263957,3,2,1,1841682448560,0,2,2,17016527914,1,17016527914,5,2,1,1841682448560,0,1,1,17016527914,7,3,1,4513930646526] ++ [0,2,5,-8016744593898,3,-8016744593898,15,4,1,5210675188365,0,1,7,-2786978167356,31,5,1,1659445577893,0,1,15,17756148052360,47,5,1,3568246138386,0,1,15,8212145249895,63,6,1,17016527914,0,2,47,21307377662832,31,9854574299874,71,4,1,4505422382569,0,1,7,34033055828]) ++ ([79,5,1,5202166924408,0,2,71,-3483722709195,15,42541319785,95,6,1,1650937313936,0,2,79,21307377662832,31,51049583742,111,6,1,3559737874429,0,2,79,9854574299874,47,51049583742,127,7,1,8508263957,0,3,111,24858607273304,95,11497003349853,63,59557847699,239,7,1,3551229610472,0,1] ++ [111,59557847699,255,8,1,0,0,2,239,28409836883776,127,68066111656]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,239,255],17,255,-14274812065433,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1858698976474,0,16960148342206,[],[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨1,1850190712517,0,16951640078249,[(0, 8508263957)],[1,3,5,7,15,31,47,63,71,79,95,111,127,239,255]⟩] [⟨2,1850190712517,0,16951640078249,[(0, 8508263957)],[2,3,7,15,31,47,63,71,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1841682448560,0,16934623550335,[(2, 17016527914),(1, 17016527914)],[3,7,15,31,47,63,71,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1841682448560,0,16934623550335,[(1, 17016527914)],[5,7,15,31,47,63,71,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4513930646526,0,24951368144233,[(5, -8016744593898),(3, -8016744593898)],[7,15,31,47,63,71,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5210675188365,0,27738346311589,[(7, -2786978167356)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1659445577893,0,9982198259229,[(15, 17756148052360)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,3568246138386,0,21435001622187,[(15, 8212145249895)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,17016527914,0,127623959355,[(47, 21307377662832),(31, 9854574299874)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4505422382569,0,29388724415146,[(7, 34033055828)],[71,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5202166924408,0,32872447124341,[(71, -3483722709195),(15, 42541319785)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1650937313936,0,11565069461509,[(79, 21307377662832),(31, 51049583742)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3559737874429,0,24926673384960,[(79, 9854574299874),(47, 51049583742)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,8508263957,0,68066111656,[(111, 24858607273304),(95, 11497003349853),(63, 59557847699)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨15,3551229610472,0,28409836883776,[(111, 59557847699)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,0,0,[(239, 28409836883776),(127, 68066111656)],[255]⟩])))))).toArray,[3,5,7,15,31,47,63,71,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(16, 33, 273575774593155),(15, 9, -142884549882576),(14, 24, 159138205842003),(13, 9, -143420570511867),(12, 9, -46071741926724),(11, 6, -152178570707574),(10, 3, -66695996434896),(9, 6, 21072675585987),(8, 3, -50522594354763),(7, 3, -21890585947368),(6, 3, -75159030104448),(5, 3, -66798095602380),(4, 1, -14249287273562),(3, 2, -28498574547124),(2, 1, -14266303801476),(1, 1, -14266303801476),(0, 1, -14274812065433)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10564

namespace NOTTKernel.R10564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10564

namespace NOTTKernel.R10564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10564

namespace NOTTKernel.R10564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10564

namespace NOTTKernel.R10564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10564

namespace NOTTKernel.R10564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10564

namespace NOTTKernel.R10564
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,7,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10564
