import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030400946225,[],[[350002081696400000,4,4,5],[29999583660730000,7,6,7],[175001040848200000000,25,7,20,173],[38001182780000000,1,0],[38001182780000000,1,1],[38001182780000000,1,2],[38001182780000000,1,3],[38001182780000000,1,4],[38001182780000000,1,5],[38001182780000000,1,6],[38001182780000000,1,7]]⟩
def wire : List Int := (([8,1,-27467844068615,22,0,0,0,3530421763185,0,0,1,1,1,3526621644907,0,1,0,3800118278,2,1,1,3526621644907,0,1,0,3800118278,3,2,1,3522821526629,0,2,2,7600236556,1,7600236556,5,2,1,3777623042104,0,1,1,-502002794394,7,3,1,3773822923826] ++ [0,2,5,11400354834,3,-753004191591,11,3,1,4264661060239,0,1,3,-2225518600830,15,4,1,4770463972911,0,2,11,-2023211650688,7,-3986564196340,21,3,1,19000591388,0,1,5,11275867352148,23,4,1,15200473110,0,2,21,15200473112,7,15034489802864,31,5,1,1011841522195,0,2]) ++ ([23,-4983205245425,15,18793112253580,47,5,1,8011883156123,0,1,15,-16207095916060,63,6,1,4253260705407,0,2,47,22551734704296,31,-19448515099272,111,6,1,4262485019885,0,1,47,22496388817428,127,7,1,503862569169,0,2,111,26310357155012,63,26245786953666,139,4,1,3760798491070,0,1,11,2015450276676] ++ ([143,5,1,4266601403742,0,2,139,-2529014563360,15,2519312845845,159,6,1,507978953026,0,2,143,22551734704296,31,3023175415014,175,6,1,7508020586954,0,2,143,-19448515099272,47,3023175415014,191,7,1,3749398136238,0,3,175,26310357155012,159,-22689934282484,63,3527037984183,239,7,1,3758622450716,0,2] ++ [175,26245786953666,111,3527037984183,255,8,1,0,0,3,239,30068979605728,191,29995185089904,127,4030900553352])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,139,143,159,175,191,239,255],22,255,-27467844068615,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3530421763185,0,16138086126153,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,139,143,159,175,191,239,255]⟩] [⟨1,3526621644907,0,16134286007875,[(0, 3800118278)],[1,3,5,7,11,15,21,23,31,47,63,111,127,139,143,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3526621644907,0,19634306824838,[(0, 3800118278)],[2,3,7,11,15,23,31,47,63,111,127,139,143,159,175,191,239,255]⟩] (HAppend.hAppend [⟨3,3522821526629,0,19626706588282,[(2, 7600236556),(1, 7600236556)],[3,7,11,15,23,31,47,63,111,127,139,143,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3777623042104,0,16636288802269,[(1, -502002794394)],[5,7,15,21,23,31,47,63,111,127,143,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3773822923826,0,20379710779873,[(5, 11400354834),(3, -753004191591)],[7,15,23,31,47,63,111,127,143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4264661060239,0,27098326825326,[(3, -2225518600830)],[11,15,31,47,63,111,127,139,143,159,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4770463972911,0,29121538476014,[(11, -2023211650688),(7, -3986564196340)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,19000591388,0,5360421450121,[(5, 11275867352148)],[21,23,31,63,127,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,15200473110,0,5345220977009,[(21, 15200473112),(7, 15034489802864)],[23,31,63,127,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1011841522195,0,10328426222434,[(23, -4983205245425),(15, 18793112253580)],[31,63,127,159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,8011883156123,0,52828422211314,[(15, -16207095916060)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4253260705407,0,30276687507018,[(47, 22551734704296),(31, -19448515099272)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨13,4262485019885,0,30341257708364,[(47, 22496388817428)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,503862569169,0,4030900553352,[(111, 26310357155012),(63, 26245786953666)],[127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨15,3760798491070,0,27327970948356,[(11, 2015450276676)],[139,143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,4266601403742,0,29856985511716,[(139, -2529014563360),(15, 2519312845845)],[143,159,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,507978953026,0,7305250807420,[(143, 22551734704296),(31, 3023175415014)],[159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,7508020586954,0,56305542244916,[(143, -19448515099272),(47, 3023175415014)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3749398136238,0,29995185089904,[(175, 26310357155012),(159, -22689934282484),(63, 3527037984183)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨20,3758622450716,0,30068979605728,[(175, 26245786953666),(111, 3527037984183)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 30068979605728),(191, 29995185089904),(127, 4030900553352)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,111,127,139,143,159,175,191,239]⟩
def initial : Sparse.Cells := [(21, 78, 232373799732196),(20, 17, -365053347462529),(19, 42, -1176113156487166),(18, 12, -569340862614017),(17, 16, -164123244174005),(16, 7, -207538071693624),(15, 2, -55333024075870),(14, 19, -74017233905141),(13, 5, -128297118213419),(12, 14, -444712918818106),(11, 5, -240779062300559),(10, 9, -141655894145579),(9, 4, -55945051711520),(8, 1, -16690179392583),(7, 5, -159743582720259),(6, 2, -59363924629222),(5, 3, -84373542200641),(4, 1, -27966046744731),(3, 2, -54912887427562),(2, 1, -27464043950337),(1, 1, -27464043950337),(0, 1, -27467844068615)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,54,[]⟩,⟨2,21,[]⟩,⟨3,16,[]⟩]
def batchB003 : List Choice := [⟨5,39,[]⟩,⟨7,13,[]⟩,⟨11,3,[]⟩,⟨15,4,[]⟩]
def batchB007 : List Choice := [⟨21,48,[46]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨139,3,[]⟩,⟨143,2,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R07287

namespace NOTTKernel.R07287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07287

namespace NOTTKernel.R07287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07287

namespace NOTTKernel.R07287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07287

namespace NOTTKernel.R07287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07287

namespace NOTTKernel.R07287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07287

namespace NOTTKernel.R07287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07287

namespace NOTTKernel.R07287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB007))
end NOTTKernel.R07287

namespace NOTTKernel.R07287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07287
