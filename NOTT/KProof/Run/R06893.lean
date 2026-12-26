import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,39],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018544082448,[],[[219318109732600000,4,3,4],[39034094513370000,7,4,5],[1220380193201000000000,5,5,7],[134151462906800000000,25,7,20,173],[23180103060000000,1,0],[23180103060000000,1,1],[23180103060000000,1,2],[23180103060000000,1,3],[23180103060000000,1,4],[23180103060000000,1,5],[23180103060000000,1,6],[23180103060000000,1,7]]⟩
def wire : List Int := (([8,1,-21163522428578,24,0,0,0,2701573340582,0,0,1,1,1,2699255330276,0,1,0,2318010306,2,1,1,2699255330276,0,1,0,2318010306,3,2,1,2856600903856,0,2,2,-314691147160,1,-314691147160,5,2,1,5047173516187,0,1,1,-4695836371822,7,3,1,5204519089767] ++ [0,2,5,-472036720740,3,-7043754557733,11,3,1,501438212339,0,1,3,7065488074551,15,4,1,2849356398250,0,2,11,-9391672743644,7,9420650766068,21,3,1,2204771148855,0,1,5,8527207101996,23,4,1,2362116722435,0,2,21,-629382294320,7,11369609469328,31,5,1,6954030918,0,2]) ++ ([23,11775813457585,15,14212011836660,37,3,1,6507504570816,0,1,5,-4380993163887,39,4,1,6664850144396,0,2,37,-629382294320,7,-5841324218516,47,5,1,4309687452879,0,2,39,11775813457585,15,-7301655273145,53,4,1,3665102203484,0,2,37,11369609469328,21,-5841324218516,55,5,1,3822447777064,0,3] ++ ([53,-786727867900,39,14212011836660,23,-7301655273145,63,6,1,1467285085547,0,3,55,14130976149102,47,17054414203992,31,-8761986327774,95,6,1,4636020612,0,1,31,13908061836,127,7,1,1464967075241,0,2,95,-10222317382403,63,16226072142,167,5,1,5199883069155,0,1,39,7324835376205,175,6,1,2844720377638] ++ [0,2,167,14130976149102,47,8789802451446,183,6,1,2357480701823,0,2,167,17054414203992,55,8789802451446,191,7,1,2318010306,0,3,183,16486138840619,175,19896816571324,63,10254769526687,255,8,1,0,0,2,191,18544082448,127,11719736601928])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,167,175,183,191,255],24,255,-21163522428578,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2701573340582,0,13084781312074,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,167,175,183,191,255]⟩] [⟨1,2699255330276,0,13082463301768,[(0, 2318010306)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend [⟨2,2699255330276,0,13082463301768,[(0, 2318010306)],[2,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend [⟨3,2856600903856,0,13397154448928,[(2, -314691147160),(1, -314691147160)],[3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5047173516187,0,21184965546622,[(1, -4695836371822)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5204519089767,0,24656750208274,[(5, -472036720740),(3, -7043754557733)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,501438212339,0,6331666374377,[(3, 7065488074551)],[11,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2849356398250,0,15723339118021,[(11, -9391672743644),(7, 9420650766068)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,2204771148855,0,12657758444626,[(5, 8527207101996)],[21,23,31,53,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2362116722435,0,13287140738946,[(21, -629382294320),(7, 11369609469328)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6954030918,0,1511327281361,[(23, 11775813457585),(15, 14212011836660)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,6507504570816,0,34987171359665,[(5, -4380993163887)],[37,39,47,53,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,6664850144396,0,38616301594897,[(37, -629382294320),(7, -5841324218516)],[39,47,55,63,127,167,175,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4309687452879,0,27327727813127,[(39, 11775813457585),(15, -7301655273145)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,3665102203484,0,23617561890337,[(37, 11369609469328),(21, -5841324218516)],[53,55,63,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3822447777064,0,24404289758237,[(53, -786727867900),(39, 14212011836660),(23, -7301655273145)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1467285085547,0,10273313609135,[(55, 14130976149102),(47, 17054414203992),(31, -8761986327774)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,4636020612,0,1497419219525,[(31, 13908061836)],[95,127,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1464967075241,0,11719736601928,[(95, -10222317382403),(63, 16226072142)],[127,255]⟩] (List.replicate 39 (default : Site))) (HAppend.hAppend [⟨19,5199883069155,0,33559097127059,[(39, 7324835376205)],[167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,2844720377638,0,19915360653772,[(167, 14130976149102),(47, 8789802451446)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,2357480701823,0,16504682923067,[(167, 17054414203992),(55, 8789802451446)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,2318010306,0,18544082448,[(183, 16486138840619),(175, 19896816571324),(63, 10254769526687)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 18544082448),(127, 11719736601928)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,167,175,183,191]⟩
def initial : Sparse.Cells := [(23, 92, 166762441607409),(22, 55, 149949599771540),(21, 14, -161294887691383),(20, 13, -190703673621179),(19, 4, -102460425156193),(18, 37, -417837336970107),(17, 9, -51640865689444),(16, 28, -274649944859012),(15, 10, -214950143865618),(14, 2, -42039582391267),(13, 9, -223875375124408),(12, 4, -131759766661013),(11, 1, -30238033953981),(10, 9, -51766038245968),(9, 4, -67218765331598),(8, 1, -17329833688098),(7, 5, -102710585928010),(6, 2, -28820814981762),(5, 3, -83368377757164),(4, 1, -25857040790094),(3, 2, -42951791130864),(2, 1, -21161204418272),(1, 1, -21161204418272),(0, 1, -21163522428578)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,33,[]⟩,⟨2,27,[]⟩,⟨3,23,[]⟩]
def batchB003 : List Choice := [⟨5,19,[]⟩,⟨7,13,[]⟩,⟨11,24,[]⟩,⟨15,8,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩]
def batchB010 : List Choice := [⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R06893

namespace NOTTKernel.R06893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06893

namespace NOTTKernel.R06893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06893

namespace NOTTKernel.R06893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06893

namespace NOTTKernel.R06893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06893

namespace NOTTKernel.R06893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06893

namespace NOTTKernel.R06893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06893

namespace NOTTKernel.R06893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB010))
end NOTTKernel.R06893

namespace NOTTKernel.R06893
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,39],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06893
