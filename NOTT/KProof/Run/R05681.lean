import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002349127480,[],[[553743708718500000,0,1,2],[355391238003700000,0,4,5],[50374598169100000,0,6,7],[404904551087000000,27,8688],[2936409350000000,1,0],[2936409350000000,1,1],[2936409350000000,1,2],[2936409350000000,1,3],[2936409350000000,1,4],[2936409350000000,1,5],[2936409350000000,1,6],[2936409350000000,1,7]]⟩
def wire : List Int := (([8,6,-6733459988182,25,0,0,0,407253678567,-2429427306522,0,1,1,0,406960037632,-2429427306522,1,0,293640935,2,1,1,406960037632,0,1,0,293640935,3,2,1,406666396697,0,2,2,587281870,1,587281870,5,2,1,406666396697,-2429427306522,1,1,5538024369055,7,3,1,406372755762] ++ ([0,2,5,880922805,3,880922805,9,2,1,406666396697,-2429427306522,1,1,587281870,11,3,1,406372755762,0,2,9,880922805,3,880922805,13,3,1,406372755762,-2429427306522,2,9,5538318009990,5,880922805,15,4,1,406079114827,0,3,13,1174563740,11,1174563740,7,1174563740,23,4] ++ [1,406079114827,0,1,7,1174563740,31,5,1,405785473892,0,2,23,1468204675,15,1468204675,39,4,1,406079114827,0,1,7,3555086943777,47,5,1,405785473892,0,2,39,1468204675,15,3555380584712,55,5,1,405785473892,0,2,39,1468204675,23,1468204675,63,6,1,405491832957])) ++ ([0,3,55,1761845610,47,1761845610,31,1761845610,73,3,1,406372755762,-2429427306522,1,9,880922805,75,4,1,406079114827,0,2,73,1174563740,11,1174563740,77,4,1,406079114827,-2429427306522,2,73,5538611650925,13,1174563740,79,5,1,405785473892,0,3,77,1468204675,75,1468204675,15,1468204675] ++ ([95,6,1,405491832957,0,2,79,1761845610,31,1761845610,111,6,1,405491832957,0,2,79,3555674225647,47,1761845610,127,7,1,405198192022,0,3,111,2055486545,95,2055486545,63,2055486545,191,7,1,293640935,0,1,63,3340133325845,255,8,1,0,0,2,191,2349127480] ++ [127,3241585536176])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,191,255],25,255,-6733459988182,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,407253678567,-2429427306522,3249807482356,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,191,255]⟩] [⟨1,406960037632,-2429427306522,3249513841421,[(0, 293640935)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,406960037632,0,3249513841421,[(0, 293640935)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,406666396697,0,3248926559551,[(2, 587281870),(1, 587281870)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,406666396697,-2429427306522,3248926559551,[(1, 5538024369055)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,406372755762,0,3248045636746,[(5, 880922805),(3, 880922805)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,406666396697,-2429427306522,3248926559551,[(1, 587281870)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,406372755762,0,3248045636746,[(9, 880922805),(3, 880922805)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,406372755762,-2429427306522,3248045636746,[(9, 5538318009990),(5, 880922805)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,406079114827,0,3246871073006,[(13, 1174563740),(11, 1174563740),(7, 1174563740)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,406079114827,0,3246871073006,[(7, 1174563740)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,405785473892,0,3245402868331,[(23, 1468204675),(15, 1468204675)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,406079114827,0,3246871073006,[(7, 3555086943777)],[39,47,55,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,405785473892,0,3245402868331,[(39, 1468204675),(15, 3555380584712)],[47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,405785473892,0,3245402868331,[(39, 1468204675),(23, 1468204675)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,405491832957,0,3243641022721,[(55, 1761845610),(47, 1761845610),(31, 1761845610)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨16,406372755762,-2429427306522,3248045636746,[(9, 880922805)],[73,75,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,406079114827,0,3246871073006,[(73, 1174563740),(11, 1174563740)],[75,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,406079114827,-2429427306522,3246871073006,[(73, 5538611650925),(13, 1174563740)],[77,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,405785473892,0,3245402868331,[(77, 1468204675),(75, 1468204675),(15, 1468204675)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,405491832957,0,3243641022721,[(79, 1761845610),(31, 1761845610)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,405491832957,0,3243641022721,[(79, 3555674225647),(47, 1761845610)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,405198192022,0,3241585536176,[(111, 2055486545),(95, 2055486545),(63, 2055486545)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,293640935,0,2349127480,[(63, 3340133325845)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 2349127480),(127, 3241585536176)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(24, 108, 39941841437102),(23, 28, 10288658516712),(22, 80, -229739435543130),(21, 26, -27133538989410),(20, 26, -119535260870372),(19, 15, -67711208089245),(18, 3, -10867541394507),(17, 4, -26922094315328),(16, 1, -9161125449094),(15, 28, -83235074606948),(14, 6, -18637720930461),(13, 11, -12776824586580),(12, 3, -3992396509200),(11, 11, -51869860766987),(10, 3, -14654133649311),(9, 8, -37231877369101),(8, 2, -7247376723818),(7, 3, -20195094427716),(6, 1, -9162006371899),(5, 3, -14657657340531),(4, 1, -3624569284714),(3, 2, -13465158130754),(2, 1, -6733166347247),(1, 1, -9162593653769),(0, 1, -9162887294704)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,144,[]⟩]
def batchB001 : List Choice := [⟨3,84,[]⟩]
def batchB002 : List Choice := [⟨5,24,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,90,[]⟩]
def batchB005 : List Choice := [⟨11,21,[]⟩,⟨13,6,[]⟩,⟨15,8,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨73,15,[]⟩,⟨75,6,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB005)))⟩
end NOTTKernel.R05681

namespace NOTTKernel.R05681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05681

namespace NOTTKernel.R05681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05681

namespace NOTTKernel.R05681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05681

namespace NOTTKernel.R05681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 18, 380806713767680895547844706310871068505346199012910571122179250327212108983528251354049171436902954705424002559790936139503048611385705146569337821723956997937361486087282234868382696521245420047160421425898971846849872305104673561875527560541266221585598484987417361849887828862806693357394441426425531134110382774407695666659447342877519368102081276086189268976512350809063072608181617742558824692783314874106120658231447494097295793270965631011568602541702775523110174497705161070510077808240902306615379794177296704455470600836099677176748505293833396958304484524367935183813489163565375512769662076366181860322828312)] 10 60237864162584566910119902713858)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 14, 6616814469592698728713924394011545200124755117531285104736710682816788598651623637588413249922509950503757342983646144278708301693987284722900462762614154250920750227837110821228252457535176142757602211309086423209831183701912579039486051526236127168061047988835541020796556102235579536352908175006887758786824244712854027590935134365122502788387636574621669103350926972140643358292769738221960935944122320285932045267408358821783019917633483471408532725050678676928577840587856787566329880)] 5 1671936409122831),(Sparse.frame 127 [(4503599627370496, 18, 380806713767680895547844706310871068505346199012910571122179250327212108983528251354049171436902954705424002559790936139503048611385705146569337821723956997937361486087282234868382696521245420047160421425898971846849872305104673561875527560541266221585598484987417361849887828862806693357394441426425531134110382774407695666659447342877519368102081276086189268976512350809063072608181617742558824692783314874106120658231447494097295793270965631011568602541702775523110174497705161070510077808240902306615379794177296704455470600836099677176748505293833396958304484524367935183813489163565375512769662076366181860322828312)] 7 7012610342654465570827)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 144 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 48 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05681

namespace NOTTKernel.R05681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05681

namespace NOTTKernel.R05681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05681

namespace NOTTKernel.R05681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05681

namespace NOTTKernel.R05681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05681

namespace NOTTKernel.R05681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05681

namespace NOTTKernel.R05681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB005)))
end NOTTKernel.R05681

namespace NOTTKernel.R05681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05681
