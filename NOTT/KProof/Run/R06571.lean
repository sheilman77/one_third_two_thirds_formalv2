import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,11],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004422362161,[],[[544617760513600000,0,2,3],[14862536057000000,0,6,7],[98178554560100000,4,1,2],[9817855456010000,7,2,3],[6910549918150000,7,5,6],[7687854056770000,7,6,7],[981785545601000000,27,8688],[5527952700000000,1,0],[5527952700000000,1,1],[5527952700000000,1,2],[5527952700000000,1,3],[5527952700000000,1,4],[5527952700000000,1,5],[5527952700000000,1,6],[5527952700000000,1,7]]⟩
def wire : List Int := (([8,6,-9227409540474,21,0,0,0,1057681895476,-5890713273606,0,1,1,0,1372625885286,-5890713273606,1,0,-314943989810,2,1,1,3869566886,0,1,0,1053812328590,3,2,1,318813556696,0,2,2,-629887979620,1,2107624657180,5,2,1,1056576304938,-5890713273606,1,1,632099160696,7,3,1,2763976348] ++ [0,2,5,3161436985770,3,948148741044,9,2,1,2353858635617,-5890713273606,1,1,3483712104474,11,3,1,1491127919609,0,2,9,2588192148024,3,1929234516397,13,3,1,2037809055269,-5890713273606,2,9,948148741044,5,-2943698250993,15,4,1,1175078339261,0,3,13,3450922864032,11,1264198321392,7,-4689257451652,23,4]) ++ ([1,2211181078,0,1,7,2211181080,31,5,1,1346287262207,0,2,23,-6720380405645,15,-856044614730,63,6,1,482917756907,0,1,31,5180217031800,95,6,1,1076922440494,0,1,31,1616188930278,127,7,1,213552935194,0,2,95,6043586537100,63,1885553751991,139,4,1,1277574984415,0,1] ++ ([11,1002837101346,143,5,1,961525404067,0,2,139,1580247901740,15,1216390036540,159,6,1,1132734327013,0,2,143,-1027253537676,31,1429942971734,191,7,1,269364821713,0,2,159,6043586537100,63,1643495906928,223,7,1,863369505300,0,2,159,1885553751991,95,1494870546358,255,8,1,0,0,3] ++ [223,6906956042400,191,2154918573704,127,1708423481552])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,139,143,159,191,223,255],21,255,-9227409540474,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1057681895476,-5890713273606,3428098130792,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,139,143,159,191,223,255]⟩] [⟨1,1372625885286,-5890713273606,5111798439002,[(0, -314943989810)],[1,3,5,7,9,11,13,15,23,31,63,95,127,139,143,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,3869566886,0,2374285802202,[(0, 1053812328590)],[2,3,7,11,15,23,31,63,95,127,139,143,159,191,223,255]⟩] [⟨3,318813556696,0,3004173781822,[(2, -629887979620),(1, 2107624657180)],[3,7,11,15,23,31,63,95,127,139,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1056576304938,-5890713273606,5217462026548,[(1, 632099160696)],[5,7,13,15,23,31,63,95,127,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2763976348,0,2056025040778,[(5, 3161436985770),(3, 948148741044)],[7,15,23,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2353858635617,-5890713273606,11770540120029,[(1, 3483712104474)],[9,11,13,15,31,63,95,127,139,143,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1491127919609,0,9182347972005,[(9, 2588192148024),(3, 1929234516397)],[11,15,31,63,95,127,139,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2037809055269,-5890713273606,11369072514645,[(9, 948148741044),(5, -2943698250993)],[13,15,31,63,95,127,143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1175078339261,0,7918149650613,[(13, 3450922864032),(11, 1264198321392),(7, -4689257451652)],[15,31,63,95,127,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2211181078,0,2053813859698,[(7, 2211181080)],[23,31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1346287262207,0,8774194265343,[(23, -6720380405645),(15, -856044614730)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,482917756907,0,3593977233543,[(31, 5180217031800)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1076922440494,0,7752010018652,[(31, 1616188930278)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,213552935194,0,1708423481552,[(95, 6043586537100),(63, 1885553751991)],[127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨15,1277574984415,0,8751499474868,[(11, 1002837101346)],[139,143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,961525404067,0,7171251573128,[(139, 1580247901740),(15, 1216390036540)],[143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1132734327013,0,8198505110804,[(143, -1027253537676),(31, 1429942971734)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,269364821713,0,2154918573704,[(159, 6043586537100),(63, 1643495906928)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,863369505300,0,6906956042400,[(159, 1885553751991),(95, 1494870546358)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 6906956042400),(191, 2154918573704),(127, 1708423481552)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127,139,143,159,191,223]⟩
def initial : Sparse.Cells := [(20, 88, 61660066851427),(19, 33, -181259711294335),(18, 33, -48943801938925),(17, 22, -153591244279259),(16, 11, -54648524252023),(15, 3, -12841683005562),(14, 22, -44763598840889),(13, 11, -85594225568816),(12, 11, -46389916452074),(11, 11, -103372303801874),(10, 3, -20084100423098),(9, 8, -56278705244001),(8, 2, -28745871852559),(7, 3, -15850194309600),(6, 1, -11949354699416),(5, 3, -20090733966338),(4, 1, -14800967643194),(3, 2, -16238214064608),(2, 1, -8173597211884),(1, 1, -15433066803890),(0, 1, -15118122814080)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,47,[]⟩,⟨3,17,[]⟩]
def batchB002 : List Choice := [⟨5,47,[1,27,46]⟩,⟨7,9,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,3,[]⟩,⟨31,0,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06571

namespace NOTTKernel.R06571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06571

namespace NOTTKernel.R06571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06571

namespace NOTTKernel.R06571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06571

namespace NOTTKernel.R06571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06571

namespace NOTTKernel.R06571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06571

namespace NOTTKernel.R06571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06571

namespace NOTTKernel.R06571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,11],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06571
