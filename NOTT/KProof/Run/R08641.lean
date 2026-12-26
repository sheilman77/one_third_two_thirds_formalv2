import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,11,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30078567148053,[],[[209132507293600000,17],[262140536578050000,2,2,3],[83287269307680000,7,5,6],[61655117191140000000,1,7],[3085916199207000000000,5,6,7],[912880094046000,28,4,6,5],[98208935070000000,1,0],[98208935070000000,1,1],[98208935070000000,1,2],[98208935070000000,1,3],[98208935070000000,1,4],[98208935070000000,1,5],[98208935070000000,1,6]]⟩
def wire : List Int := (([8,7,-23843954606761,22,0,0,0,4169411064156,0,0,1,1,0,4166137432987,0,1,0,3273631169,2,1,0,4166137432987,0,1,0,3273631169,3,2,1,4162863801818,0,2,2,6547262338,1,6547262338,5,2,1,323935151695,0,1,1,7684404562584,7,3,1,320661520526] ++ [0,2,5,9820893507,3,11526606843876,11,3,1,7625867507120,0,1,3,-10389011115906,15,4,1,3783665225828,0,2,11,15368809125168,7,-13852014821208,21,3,1,16368155844,0,1,5,922700987553,23,4,1,13094524675,0,2,21,13094524676,7,1230267983404,31,5,1,3476098229977,0,2]) ++ ([23,-17315018526510,15,1537834979255,43,4,1,4156316539481,0,1,11,13878203870556,47,5,1,314114258189,0,2,43,19211011406460,15,17347754838195,63,6,1,6547262338,0,2,47,1845401975106,31,20817305805834,75,4,1,8645852084751,0,1,11,-4079938310524,79,5,1,4803649803459,0,2,75,19211011406460] ++ ([15,-5099922888155,95,6,1,4496082807608,0,2,79,1845401975106,31,-6119907465786,107,5,1,5176301117112,0,2,75,17347754838195,43,-5099922888155,111,6,1,1334098835820,0,3,107,23053213687752,79,20817305805834,47,-6119907465786,127,7,1,1026531839969,0,3,111,2152968970957,95,24286856773473,63,-7139892043417,223,7] ++ [1,3469550967639,0,1,95,7185722879783,255,8,1,0,0,2,223,27756407741112,127,8212254719752])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,223,255],22,255,-23843954606761,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4169411064156,0,13198123661641,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,223,255]⟩] [⟨1,4166137432987,0,13194850030472,[(0, 3273631169)],[1,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,4166137432987,0,17338072045277,[(0, 3273631169)],[2,3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,223,255]⟩] (HAppend.hAppend [⟨3,4162863801818,0,17331524782939,[(2, 6547262338),(1, 6547262338)],[3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,323935151695,0,5510445467888,[(1, 7684404562584)],[5,7,15,21,23,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,320661520526,0,5804917939063,[(5, 9820893507),(3, 11526606843876)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,7625867507120,0,35634328614804,[(3, -10389011115906)],[11,15,31,43,47,63,75,79,95,107,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3783665225828,0,20265519489636,[(11, 15368809125168),(7, -13852014821208)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,16368155844,0,4587744480335,[(5, 922700987553)],[21,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,13094524675,0,4574649955659,[(21, 13094524676),(7, 1230267983404)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,3476098229977,0,21889668482169,[(23, -17315018526510),(15, 1537834979255)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,4156316539481,0,22128776057901,[(11, 13878203870556)],[43,47,63,107,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,314114258189,0,2917764651441,[(43, 19211011406460),(15, 17347754838195)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,6547262338,0,1072362676335,[(47, 1845401975106),(31, 20817305805834)],[63,127,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,8645852084751,0,50393540903003,[(11, -4079938310524)],[75,79,95,107,111,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,4803649803459,0,31182529496543,[(75, 19211011406460),(15, -5099922888155)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4496082807608,0,32499111493225,[(79, 1845401975106),(31, -6119907465786)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨17,5176301117112,0,33418437378461,[(75, 17347754838195),(43, -5099922888155)],[107,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,1334098835820,0,10365223690709,[(107, 23053213687752),(79, 20817305805834),(47, -6119907465786)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1026531839969,0,8212254719752,[(111, 2152968970957),(95, 24286856773473),(63, -7139892043417)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,3469550967639,0,27756407741112,[(95, 7185722879783)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 27756407741112),(127, 8212254719752)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,223]⟩
def initial : Sparse.Cells := [(21, 66, 177131320417492),(20, 16, -344788080875346),(19, 50, -332795858552554),(18, 18, -116971034245418),(17, 4, -92800384296496),(16, 16, -459759646951874),(15, 7, -183709983037088),(14, 2, -76606166279368),(13, 16, -69170054513384),(12, 7, -35555310043178),(11, 2, -40689881917208),(10, 9, -233888310548454),(9, 4, -52291186208824),(8, 1, -15233575425455),(7, 5, -120026225129865),(6, 2, -68446289658320),(5, 3, -40761509258257),(4, 1, -16156276413008),(3, 2, -47668267426508),(2, 1, -23840680975592),(1, 1, -23840680975592),(0, 1, -23843954606761)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,56,[]⟩,⟨7,19,[]⟩,⟨11,0,[]⟩]
def batchB004 : List Choice := [⟨15,6,[]⟩,⟨21,13,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨43,3,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R08641

namespace NOTTKernel.R08641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08641

namespace NOTTKernel.R08641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08641

namespace NOTTKernel.R08641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08641

namespace NOTTKernel.R08641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08641

namespace NOTTKernel.R08641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08641

namespace NOTTKernel.R08641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R08641

namespace NOTTKernel.R08641
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,11,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08641
