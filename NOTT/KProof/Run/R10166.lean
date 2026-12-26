import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,15,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004103335207,[],[[278875526585100000,0,3,4],[438386540973400000,0,4,5],[76131654301400000,0,5,6],[7943812821420000,7,3,4],[6358407496290000,7,4,5],[6363536665300000000,1,7],[5129169010000000,1,0],[5129169010000000,1,1],[5129169010000000,1,2],[5129169010000000,1,3],[5129169010000000,1,4],[5129169010000000,1,5],[5129169010000000,1,6]]⟩
def wire : List Int := (([8,7,-8146591350813,19,0,0,0,639944084835,0,0,1,1,0,639431167934,0,1,0,512916901,2,1,0,639431167934,0,1,0,512916901,3,2,1,638918251033,0,2,2,1025833802,1,1025833802,5,2,1,638918251033,0,1,1,1025833802,7,3,1,993887020130] ++ [0,2,5,-1064906307291,3,-1064906307291,15,4,1,1549353411,0,1,7,3969350666876,23,4,1,993876417422,0,1,7,2788797676683,31,5,1,1538750703,0,2,23,4961688333595,15,53013540,39,4,1,1629214852858,0,1,7,1842554078822,47,5,1,636877186139,0,2,39,4961688333595]) ++ ([15,1207226246094,55,5,1,1629204250150,0,2,39,2788808279391,23,-3176639163640,63,6,1,636866583431,0,3,55,5954026000314,47,63616248,31,-3811966996368,79,5,1,1036436510,0,1,15,763881127519,95,6,1,1025833802,0,2,79,63616248,31,764394044420,111,6,1,636364269238,0,2] ++ [79,571898413366,47,3077501406,127,7,1,636353666530,0,3,111,74218956,95,-4447294829096,63,3590418307,239,7,1,10602708,0,1,111,4454475665710,255,8,1,0,0,2,239,84821664,127,5090829332240]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,79,95,111,127,239,255],19,255,-8146591350813,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,639944084835,0,4188488878007,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] [⟨1,639431167934,0,4187975961106,[(0, 512916901)],[1,3,5,7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,639431167934,0,4187975961106,[(0, 512916901)],[2,3,7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] [⟨3,638918251033,0,4186950127304,[(2, 1025833802),(1, 1025833802)],[3,7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,638918251033,0,4186950127304,[(1, 1025833802)],[5,7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,993887020130,0,5251856434595,[(5, -1064906307291),(3, -1064906307291)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1549353411,0,1282505767719,[(7, 3969350666876)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,993876417422,0,6244141087774,[(7, 2788797676683)],[23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1538750703,0,1282452754179,[(23, 4961688333595),(15, 53013540)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,1629214852858,0,9419326322375,[(7, 1842554078822)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,636877186139,0,4457637988780,[(39, 4961688333595),(15, 1207226246094)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,1629204250150,0,11048445750861,[(39, 2788808279391),(23, -3176639163640)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,636866583431,0,5094419750547,[(55, 5954026000314),(47, 63616248),(31, -3811966996368)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1036436510,0,643598119392,[(15, 763881127519)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1025833802,0,643534503144,[(79, 63616248),(31, 764394044420)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,636364269238,0,4454560487374,[(79, 571898413366),(47, 3077501406)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,636353666530,0,5090829332240,[(111, 74218956),(95, -4447294829096),(63, 3590418307)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨17,10602708,0,84821664,[(111, 4454475665710)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(239, 84821664),(127, 5090829332240)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,39,47,55,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(18, 45, 23336363721693),(17, 9, 9076964432661),(16, 36, -169011220066584),(15, 9, -31013316558729),(14, 9, -28943710596078),(13, 3, -13430181339018),(12, 18, -69093834950043),(11, 6, -42529190830638),(10, 6, -19317295468245),(9, 3, -22102214485737),(8, 6, -20100084372324),(7, 3, -19263483692154),(6, 3, -15721824721575),(5, 3, -27629876722203),(4, 1, -8145052600110),(3, 2, -16290105200220),(2, 1, -8146078433912),(1, 1, -8146078433912),(0, 1, -8146591350813)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,96,[]⟩]
def batchB001 : List Choice := [⟨5,96,[]⟩]
def batchB002 : List Choice := [⟨7,55,[]⟩,⟨15,21,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB010 : List Choice := [⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB010))⟩
end NOTTKernel.R10166

namespace NOTTKernel.R10166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10166

namespace NOTTKernel.R10166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10166

namespace NOTTKernel.R10166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10166

namespace NOTTKernel.R10166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10166

namespace NOTTKernel.R10166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10166

namespace NOTTKernel.R10166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10166

namespace NOTTKernel.R10166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10166

namespace NOTTKernel.R10166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB010))
end NOTTKernel.R10166

namespace NOTTKernel.R10166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,15,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10166
