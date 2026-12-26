import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002899635424,[],[[211952623346400000,0,3,4],[336782555313600000,0,4,5],[421642929742600000,0,5,6],[2965813704020000000,1,7],[3624544280000000,1,0],[3624544280000000,1,1],[3624544280000000,1,2],[3624544280000000,1,3],[3624544280000000,1,4],[3624544280000000,1,5],[3624544280000000,1,6]]⟩
def wire : List Int := (([8,7,-6027752674844,21,0,0,0,299118551398,0,0,1,1,0,298756096970,0,1,0,362454428,2,1,0,298756096970,0,1,0,362454428,3,2,1,298393642542,0,2,2,724908856,1,724908856,5,2,1,298393642542,0,1,1,724908856,7,3,1,298031188114] ++ [0,2,5,1087363284,3,1087363284,11,3,1,298031188114,0,1,3,1087363284,15,4,1,297668733686,0,2,11,1449817712,7,1449817712,21,3,1,298031188114,0,1,5,2120613596748,23,4,1,297668733686,0,2,21,1449817712,7,2120976051176,31,5,1,297306279258,0,2]) ++ ([23,1812272140,15,1812272140,39,4,1,297668733686,0,1,7,3369275370848,47,5,1,297306279258,0,2,39,1812272140,15,3369637825276,55,5,1,297306279258,0,2,39,2121338505604,23,1812272140,63,6,1,296943824830,0,3,55,2174726568,47,2174726568,31,2174726568,79,5,1,297306279258] ++ ([0,1,15,4218241569566,95,6,1,296943824830,0,2,79,2174726568,31,4218604023994,111,6,1,296943824830,0,2,79,3370000279704,47,2174726568,127,7,1,296581370402,0,3,111,2537180996,95,2537180996,63,2537180996,223,7,1,362454428,0,1,95,2076069592814,255,8,1,0] ++ [0,2,223,2899635424,127,2372650963216])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,223,255],21,255,-6027752674844,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,299118551398,0,2382799687200,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,223,255]⟩] [⟨1,298756096970,0,2382437232772,[(0, 362454428)],[1,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,298756096970,0,2382437232772,[(0, 362454428)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] [⟨3,298393642542,0,2381712323916,[(2, 724908856),(1, 724908856)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,298393642542,0,2381712323916,[(1, 724908856)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,298031188114,0,2380624960632,[(5, 1087363284),(3, 1087363284)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,298031188114,0,2380624960632,[(3, 1087363284)],[11,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,297668733686,0,2379175142920,[(11, 1449817712),(7, 1449817712)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,298031188114,0,2380624960632,[(5, 2120613596748)],[21,23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,297668733686,0,2379175142920,[(21, 1449817712),(7, 2120976051176)],[23,31,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,297306279258,0,2377362870780,[(23, 1812272140),(15, 1812272140)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,297668733686,0,2379175142920,[(7, 3369275370848)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,297306279258,0,2377362870780,[(39, 1812272140),(15, 3369637825276)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,297306279258,0,2377362870780,[(39, 2121338505604),(23, 1812272140)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,296943824830,0,2375188144212,[(55, 2174726568),(47, 2174726568),(31, 2174726568)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,297306279258,0,2081143954806,[(15, 4218241569566)],[79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,296943824830,0,2078969228238,[(79, 2174726568),(31, 4218604023994)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,296943824830,0,2375188144212,[(79, 3370000279704),(47, 2174726568)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,296581370402,0,2372650963216,[(111, 2537180996),(95, 2537180996),(63, 2537180996)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨19,362454428,0,2899635424,[(95, 2076069592814)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 2899635424),(127, 2372650963216)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(20, 65, 19171969505642),(19, 14, 12291113551232),(18, 51, -114164938065542),(17, 13, -13397956036230),(16, 14, -16773860748164),(15, 5, -9029432804990),(14, 24, -84122517511944),(13, 7, -17216050715312),(12, 8, -21235922442304),(11, 3, -7968907732284),(10, 9, -45722737791960),(9, 4, -15618407588400),(8, 1, -3906051714812),(7, 5, -30120640652820),(6, 2, -12051155896552),(5, 3, -18076733844828),(4, 1, -6026665311560),(3, 2, -12053330623120),(2, 1, -6027390220416),(1, 1, -6027390220416),(0, 1, -6027752674844)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,71,[]⟩]
def batchB001 : List Choice := [⟨5,57,[]⟩,⟨7,26,[]⟩]
def batchB003 : List Choice := [⟨11,25,[]⟩,⟨15,10,[]⟩,⟨21,19,[]⟩,⟨23,10,[]⟩,⟨31,6,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R08508

namespace NOTTKernel.R08508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08508

namespace NOTTKernel.R08508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08508

namespace NOTTKernel.R08508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08508

namespace NOTTKernel.R08508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08508

namespace NOTTKernel.R08508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08508

namespace NOTTKernel.R08508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08508

namespace NOTTKernel.R08508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R08508

namespace NOTTKernel.R08508
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08508
