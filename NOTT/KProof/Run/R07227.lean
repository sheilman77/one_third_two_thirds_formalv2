import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,47,87],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004690819673,[],[[784683307862100000,0,3,4],[122261844116100000,0,5,6],[46527424010850000000,26,8,20,177],[5212021860000000,1,0],[5212021860000000,1,1],[5212021860000000,1,2],[5212021860000000,1,3],[5212021860000000,1,4],[5212021860000000,1,5],[5212021860000000,1,6],[5212021860000000,1,7],[5212021860000000,1,8]]⟩
def wire : List Int := (([9,1,-11291663645204,23,0,0,0,935239299891,0,0,1,1,1,934718097705,0,1,0,521202186,2,1,1,934718097705,0,1,0,521202186,3,2,1,934196895519,0,2,2,1042404372,1,1042404372,5,2,1,934196895519,0,1,1,1042404372,7,3,1,933675693333] ++ [0,2,5,1563606558,3,1563606558,11,3,1,933675693333,0,1,3,1563606558,15,4,1,933154491147,0,2,11,2084808744,7,2084808744,21,3,1,933675693333,0,1,5,7848396685179,23,4,1,933154491147,0,2,21,2084808744,7,7848917887365,31,5,1,932633288961,0,2]) ++ ([23,2606010930,15,2606010930,47,5,1,932633288961,0,1,15,2606010930,63,6,1,932112086775,0,2,47,3127213116,31,3127213116,87,5,1,932633288961,0,1,23,1225224452091,95,6,1,932112086775,0,2,87,3127213116,31,1225745654277,127,7,1,931590884589,0,2,95,3648415302] ++ ([63,3648415302,175,6,1,932112086775,0,1,47,3127213116,191,7,1,931590884589,0,2,175,3648415302,63,3648415302,255,8,1,931069682403,0,2,191,4169617488,127,4169617488,343,6,1,1563606558,0,1,87,5586418094418,351,7,1,1042404372,0,2,343,3648415302,95,6517487776821] ++ [383,8,1,521202186,0,2,351,4169617488,127,7448557459224,511,9,1,0,0,2,383,4690819674,255,8379627141627])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,343,351,383,511],23,511,-11291663645204,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,935239299891,0,7467841940106,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,343,351,383,511]⟩] [⟨1,934718097705,0,7467320737920,[(0, 521202186)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,343,351,383,511]⟩]) (HAppend.hAppend [⟨2,934718097705,0,7467320737920,[(0, 521202186)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,343,351,383,511]⟩] (HAppend.hAppend [⟨3,934196895519,0,7466278333548,[(2, 1042404372),(1, 1042404372)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,934196895519,0,7466278333548,[(1, 1042404372)],[5,7,15,21,23,31,47,63,87,95,127,175,191,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,933675693333,0,7464714726990,[(5, 1563606558),(3, 1563606558)],[7,15,23,31,47,63,87,95,127,175,191,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,933675693333,0,7464714726990,[(3, 1563606558)],[11,15,31,47,63,95,127,175,191,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,933154491147,0,7462629918246,[(11, 2084808744),(7, 2084808744)],[15,31,47,63,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,933675693333,0,6826236207717,[(5, 7848396685179)],[21,23,31,63,87,95,127,191,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,933154491147,0,6824151398973,[(21, 2084808744),(7, 7848917887365)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,932633288961,0,7460023907316,[(23, 2606010930),(15, 2606010930)],[31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,932633288961,0,7460023907316,[(15, 2606010930)],[47,63,127,175,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,932112086775,0,7456896694200,[(47, 3127213116),(31, 3127213116)],[63,127,191,255,383,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,932633288961,0,5598926946882,[(23, 1225224452091)],[87,95,127,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,932112086775,0,6526348213983,[(87, 3127213116),(31, 1225745654277)],[95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,931590884589,0,7453248278898,[(95, 3648415302),(63, 3648415302)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨16,932112086775,0,8387445174417,[(47, 3127213116)],[175,191,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,931590884589,0,8383796759115,[(175, 3648415302),(63, 3648415302)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,931069682403,0,8379627141627,[(191, 4169617488),(127, 4169617488)],[255,511]⟩] (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨19,1563606558,0,12508852464,[(87, 5586418094418)],[343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,1042404372,0,8860437162,[(343, 3648415302),(95, 6517487776821)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,521202186,0,4690819674,[(351, 4169617488),(127, 7448557459224)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(383, 4690819674),(255, 8379627141627)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,343,351,383]⟩
def initial : Sparse.Cells := [(22, 90, 45565674661368),(21, 44, 37006477947209),(20, 17, 30249395940212),(19, 4, 13488096007144),(18, 46, -377110047866339),(17, 19, -182876997381440),(16, 5, -56403591996490),(15, 27, -194424852889347),(14, 13, -67980634826813),(13, 4, -8857576370528),(12, 14, -126542725275688),(11, 5, -56419228062070),(10, 9, -70167278197242),(9, 4, -13758474178892),(8, 1, -3441703353467),(7, 5, -56432258116720),(6, 2, -22577072864176),(5, 3, -33865609296264),(4, 1, -11290100038646),(3, 2, -22580200077292),(2, 1, -11291142443018),(1, 1, -11291142443018),(0, 1, -11291663645204)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,44,[]⟩,⟨2,37,[]⟩]
def batchB002 : List Choice := [⟨3,29,[]⟩,⟨5,22,[]⟩,⟨7,15,[]⟩,⟨11,18,[]⟩]
def batchB006 : List Choice := [⟨15,9,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R07227

namespace NOTTKernel.R07227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07227

namespace NOTTKernel.R07227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07227

namespace NOTTKernel.R07227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07227

namespace NOTTKernel.R07227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07227

namespace NOTTKernel.R07227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07227

namespace NOTTKernel.R07227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07227

namespace NOTTKernel.R07227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R07227

namespace NOTTKernel.R07227
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,47,87],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07227
