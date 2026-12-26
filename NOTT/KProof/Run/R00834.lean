import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,31,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011786069504,[],[[394246628062700000,0,1,2],[152915191415000000,4,1,2],[15291519141500000,7,2,3],[14700779769220000,7,5,6],[76457595707500000000,25,6,20,157],[16837242150000000,1,0],[16837242150000000,1,1],[16837242150000000,1,2],[16837242150000000,1,3],[16837242150000000,1,4],[16837242150000000,1,5],[16837242150000000,1,6]]⟩
def wire : List Int := (([7,4,-11788736248858,19,0,0,0,1652260243003,0,0,1,1,1,2141969486401,0,1,0,-489709243398,2,1,1,10102345288,0,1,0,1642157897715,3,2,1,499811588686,0,2,2,-979418486796,1,3284315795430,5,2,1,1648892794574,0,1,1,4928619664281,7,3,1,6734896859] ++ [0,2,5,4926473693145,3,1479230075481,9,2,1,3669437676336,0,1,1,-3054936379870,11,3,1,2392667659785,0,2,9,3830310049653,3,-5678568213297,13,3,1,3176360984509,0,2,9,5421696356108,5,-4582404569805,15,4,1,1899590967958,0,3,13,5107080066204,11,1972306767308,7,-7571424284396,21,3]) ++ ([1,1647209070359,0,1,5,5051172645,23,4,1,5051172644,0,2,21,6568631590860,7,6734896860,29,4,1,3174677260294,0,2,21,-6109872759740,13,6734896860,31,5,1,1897907243743,0,3,29,6383850082755,23,-9464280355495,15,8418621075,63,6,1,60757661443,0,1,31,11022897493800,75,4] ++ [1,2331909998342,0,1,11,243030645772,79,5,1,1838833306515,0,2,75,2465383459135,15,303788307215,95,6,1,1837149582300,0,2,79,10102345290,31,364545968658,127,7,1,0,0,2,95,12860047076100,63,425303630101]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,75,79,95,127],19,127,-11788736248858,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1652260243003,0,4132625151666,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,75,79,95,127]⟩] [⟨1,2141969486401,0,6754201536177,[(0, -489709243398)],[1,3,5,7,9,11,13,15,21,23,29,31,63,75,79,95,127]⟩]) (HAppend.hAppend [⟨2,10102345288,0,2490467253951,[(0, 1642157897715)],[2,3,7,11,15,23,31,63,75,79,95,127]⟩] [⟨3,499811588686,0,3469885740747,[(2, -979418486796),(1, 3284315795430)],[3,7,11,15,23,31,63,75,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1648892794574,0,6917129358411,[(1, 4928619664281)],[5,7,13,15,21,23,29,31,63,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6734896859,0,1990655665266,[(5, 4926473693145),(3, 1479230075481)],[7,15,23,31,63,79,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3669437676336,0,17259236561937,[(1, -3054936379870)],[9,11,13,15,29,31,63,75,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2392667659785,0,13428926512284,[(9, 3830310049653),(3, -5678568213297)],[11,15,31,63,75,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3176360984509,0,16563699811180,[(9, 5421696356108),(5, -4582404569805)],[13,15,29,31,63,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1899590967958,0,11456619744976,[(13, 5107080066204),(11, 1972306767308),(7, -7571424284396)],[15,31,63,79,95,127]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1647209070359,0,8552552359266,[(5, 5051172645)],[21,23,29,31,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,5051172644,0,1983920768406,[(21, 6568631590860),(7, 6734896860)],[23,31,63,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3174677260294,0,17832051206656,[(21, -6109872759740),(13, 6734896860)],[29,31,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,1897907243743,0,11448201123901,[(29, 6383850082755),(23, -9464280355495),(15, 8418621075)],[31,63,95,127]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,60757661443,0,425303630101,[(31, 11022897493800)],[63,127]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨15,2331909998342,0,15335532880525,[(11, 243030645772)],[75,79,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1838833306515,0,12870149421390,[(75, 2465383459135),(15, 303788307215)],[79,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,1837149582300,0,12860047076100,[(79, 10102345290),(31, 364545968658)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(95, 12860047076100),(63, 425303630101)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,63,75,79,95]⟩
def initial : Sparse.Cells := [(18, 41, 57732839982855),(17, 26, -283094666586355),(16, 11, -123417247646510),(15, 3, -42251242846516),(14, 15, 86728139095),(13, 15, -165256734267905),(12, 3, -35285093535148),(11, 4, -20340956892523),(10, 1, -7344774655330),(9, 8, -90992461635119),(8, 2, -21843915913798),(7, 3, -42980334783832),(6, 1, -15333381872126),(5, 3, -19585018518633),(4, 1, -7349825827975),(3, 2, -20120126534765),(2, 1, -10146578351143),(1, 1, -12278445492256),(0, 1, -11788736248858)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,27,[]⟩]
def batchB001 : List Choice := [⟨2,90,[1,50,51,52,53,54,56,73,74,75,87,88,89]⟩]
def batchB002 : List Choice := [⟨3,16,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R00834

namespace NOTTKernel.R00834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00834

namespace NOTTKernel.R00834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00834

namespace NOTTKernel.R00834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00834

namespace NOTTKernel.R00834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00834

namespace NOTTKernel.R00834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00834

namespace NOTTKernel.R00834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00834

namespace NOTTKernel.R00834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R00834

namespace NOTTKernel.R00834
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,31,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00834
