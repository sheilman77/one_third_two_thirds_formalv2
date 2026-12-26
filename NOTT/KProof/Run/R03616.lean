import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,29,15],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006158540332,[],[[95228405840200000,0,1,2],[697925777112600000,0,5,6],[103422908523600000,4,1,2],[1319890156500000000,1,5],[903119861062000000,27,7958],[8797914760000000,1,0],[8797914760000000,1,1],[8797914760000000,1,2],[8797914760000000,1,3],[8797914760000000,1,4],[8797914760000000,1,6]]⟩
def wire : List Int := (([7,6,-10429545347703,19,0,0,0,1115679502972,-5418719166372,0,1,1,0,1190091588902,-5418719166372,1,0,-74412085930,2,1,1,5278748855,0,1,0,1110400754117,3,2,1,79690834785,0,2,2,-148824171860,1,2220801508234,5,2,1,2148149005257,-5418719166372,1,1,-963830774308,7,3,1,1037748251140] ++ [0,2,5,3331202262351,3,-2874172249065,9,2,1,1189211797426,-5418719166372,1,1,1759582952,11,3,1,78811043309,0,2,9,3331202262351,3,2639374428,13,3,1,2147269213781,-5418719166372,2,9,-1921888190663,5,2639374428,15,4,1,1036868459664,0,3,13,4441603016468,11,-3832229665420,7,3519165904,21,3]) ++ ([1,2147269213781,-5418719166372,1,5,2639374428,23,4,1,1036868459664,0,2,21,4441603016468,7,3519165904,29,4,1,2146389422305,-5418719166372,2,21,3519165904,13,3519165904,31,5,1,1035988668188,0,3,29,5552003770585,23,4398957380,15,4398957380,61,5,1,2014400406655,-5418719166372,1,29,659945078250,63,6] ++ [1,903999652538,0,2,61,6662404524702,31,791934093900,79,5,1,132868807126,0,1,15,11499256033816,95,6,1,131989015650,0,2,79,5278748856,31,12403255686354,127,7,1,0,0,2,95,923923109550,63,6327997567766]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,61,63,79,95,127],19,127,-10429545347703,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1115679502972,-5418719166372,4256316910311,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,61,63,79,95,127]⟩] [⟨1,1190091588902,-5418719166372,5515541836288,[(0, -74412085930)],[1,3,5,7,9,11,13,15,21,23,29,31,61,63,79,95,127]⟩]) (HAppend.hAppend [⟨2,5278748855,0,3145916156194,[(0, 1110400754117)],[2,3,7,11,15,23,31,63,79,95,127]⟩] [⟨3,79690834785,0,3294740328054,[(2, -148824171860),(1, 2220801508234)],[3,7,11,15,23,31,63,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2148149005257,-5418719166372,10459052047301,[(1, -963830774308)],[5,7,13,15,21,23,29,31,61,63,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1037748251140,0,7127849784950,[(5, 3331202262351),(3, -2874172249065)],[7,15,23,31,63,79,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1189211797426,-5418719166372,6623303215977,[(1, 1759582952)],[9,11,13,15,29,31,61,63,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,78811043309,0,3292100953626,[(9, 3331202262351),(3, 2639374428)],[11,15,31,63,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2147269213781,-5418719166372,11565933635514,[(9, -1921888190663),(5, 2639374428)],[13,15,29,31,61,63,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1036868459664,0,7124330619046,[(13, 4441603016468),(11, -3832229665420),(7, 3519165904)],[15,31,63,79,95,127]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2147269213781,-5418719166372,11565933635514,[(5, 2639374428)],[21,23,29,31,61,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,1036868459664,0,7124330619046,[(21, 4441603016468),(7, 3519165904)],[23,31,63,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2146389422305,-5418719166372,12671935432251,[(21, 3519165904),(13, 3519165904)],[29,31,61,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,1035988668188,0,7119931661666,[(29, 5552003770585),(23, 4398957380),(15, 4398957380)],[31,63,95,127]⟩] (List.replicate 29 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2014400406655,-5418719166372,12990402092468,[(29, 659945078250)],[61,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,903999652538,0,6327997567766,[(61, 6662404524702),(31, 791934093900)],[63,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,132868807126,0,929201858406,[(15, 11499256033816)],[79,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,131989015650,0,923923109550,[(79, 5278748856),(31, 12403255686354)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(95, 923923109550),(63, 6327997567766)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,61,63,79,95]⟩
def initial : Sparse.Cells := [(18, 41, 48038222558281),(17, 23, 54710928681739),(16, 8, 8948991265175),(15, 18, -141826893862896),(14, 3, -49620148475024),(13, 15, -140329127869594),(12, 3, -51599983709774),(11, 4, -38649043453898),(10, 1, -16883867999885),(9, 8, -83045057005353),(8, 2, -34726673207601),(7, 3, -24916841530319),(6, 1, -15920917017053),(5, 3, -31636055134565),(4, 1, -16886507374313),(3, 2, -17751124690845),(2, 1, -9319144593586),(1, 1, -15922676600005),(0, 1, -15848264514075)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,46,48,74,76,81,83,91]
def hB000P00000_2 : List Nat := [104,105,107,108,131,153,154,156,166,168,179,181,184]
def hB000P00000_3 : List Nat := [193,194]
def batchB000 : List Choice := [⟨2,195,(HAppend.hAppend hB000P00000_1 (HAppend.hAppend hB000P00000_2 hB000P00000_3))⟩]
def batchB001 : List Choice := [⟨3,59,[1,27,29,34,36,44,57,58]⟩,⟨5,31,[27,30]⟩]
def batchB003 : List Choice := [⟨7,11,[10]⟩,⟨9,37,[10,18,33,36]⟩,⟨11,12,[11]⟩,⟨13,9,[5,8]⟩,⟨15,4,[3]⟩,⟨21,9,[5,8]⟩,⟨23,4,[3]⟩]
def batchB010 : List Choice := [⟨29,7,[3,6]⟩,⟨31,2,[]⟩,⟨61,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R03616

namespace NOTTKernel.R03616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03616

namespace NOTTKernel.R03616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03616

namespace NOTTKernel.R03616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03616

namespace NOTTKernel.R03616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 11, 597427069049421808171307404546853167174705312313455259114953963890799856026119193933292764029246149988314123494221436474873271827742985348406673676052920183883887509023329122645263523024740043987775638154615101088604811714998327535104991518819238652699275684420986105800701096870046259523581265894502317269784554515107855408517302965810009790530860653734563836362770)] 8 9522579054656653480695810)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 11, 2626022861673427637195505508874805847842065539231709678970547537954831519615386788726246022149688261773956408837408727560771007385743785848256464402667115371442866187275380674697103577395589103116860792623880931869995144140187188852171095758974783682362483911019125606837384254411917628239972690733378889127625513821394035671064584750492829990209509996541245597543553732799090706)] 3 264304663),(Sparse.frame 127 [(1125899906842624, 11, 597427069049421808171307404546853167174705312313455259114953963890799856026119193933292764029246149988314123494221436474873271827742985348406673676052920183883887509023329122645263523024740043987775638154615101088604811714998327535104991518819238652699275684420986105800701096870046259523581265894502317269784554515107855408517302965810009790530860653734563836362770)] 7 4649696804031569082371)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 11, 597427069049421808171307404546853167174705312313455259114953963890799856026119193933292764029246149988314123494221436474873271827742985348406673676052920183883887509023329122645263523024740043987775638154615101088604811714998327535104991518819238652699275684420986105800701096870046259523581265894502317269784554515107855408517302965810009790530860653734563836362770)] 1 63)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 hB000P00000_3 [] 195 :=
  FilterStep.segment view sB000P00000_2 192 hB000P00000_3 [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03616

namespace NOTTKernel.R03616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R03616

namespace NOTTKernel.R03616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03616

namespace NOTTKernel.R03616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03616

namespace NOTTKernel.R03616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03616

namespace NOTTKernel.R03616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB010))
end NOTTKernel.R03616

namespace NOTTKernel.R03616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,29,15],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03616
