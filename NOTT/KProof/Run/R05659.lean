import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003367363032,[],[[182317067339200000,0,3,4],[656448942054900000,0,4,5],[97682945396600000,0,6,7],[635510452093000000,27,8688],[4209203790000000,1,0],[4209203790000000,1,1],[4209203790000000,1,2],[4209203790000000,1,3],[4209203790000000,1,4],[4209203790000000,1,5],[4209203790000000,1,6],[4209203790000000,1,7]]⟩
def wire : List Int := (([8,6,-8665977727292,26,0,0,0,638877815125,-3813062712558,0,1,1,0,638456894746,-3813062712558,1,0,420920379,2,1,1,638456894746,0,1,0,420920379,3,2,1,638035974367,0,2,2,841840758,1,841840758,5,2,1,638035974367,-3813062712558,1,1,841840758,7,3,1,637615053988] ++ ([0,2,5,1262761137,3,1262761137,9,2,1,638035974367,-3813062712558,1,1,841840758,11,3,1,637615053988,0,2,9,1262761137,3,1262761137,13,3,1,637615053988,-3813062712558,2,9,1262761137,5,1262761137,15,4,1,637194133609,0,3,13,1683681516,11,1683681516,7,1683681516,23,4] ++ [1,637194133609,0,1,7,1824854354908,31,5,1,636773213230,0,2,23,2104601895,15,2104601895,39,4,1,637194133609,0,1,7,6566173102065,47,5,1,636773213230,0,2,39,2104601895,15,6566594022444,55,5,1,636773213230,0,2,39,1825275275287,23,2104601895,63,6,1,636352292851])) ++ ([0,3,55,2525522274,47,2525522274,31,2525522274,71,4,1,637194133609,0,1,7,1683681516,79,5,1,636773213230,0,2,71,2104601895,15,2104601895,87,5,1,636773213230,0,2,71,1825275275287,23,2104601895,95,6,1,636352292851,0,3,87,2525522274,79,2525522274,31,2525522274] ++ ([103,5,1,636773213230,0,2,71,6566594022444,39,2104601895,111,6,1,636352292851,0,3,103,2525522274,79,6567014942823,47,2525522274,119,6,1,636352292851,0,3,103,1825696195666,87,2525522274,55,2525522274,127,7,1,635931372472,0,4,119,2946442653,111,2946442653,95,2946442653,63,2946442653] ++ [191,7,1,420920379,0,1,63,5428349061270,255,8,1,0,0,2,191,3367363032,127,5087450979776])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255],26,255,-8665977727292,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,638877815125,-3813062712558,5099236750388,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (HAppend.hAppend [⟨1,638456894746,-3813062712558,5098815830009,[(0, 420920379)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] [⟨2,638456894746,0,5098815830009,[(0, 420920379)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩])) (HAppend.hAppend [⟨3,638035974367,0,5097973989251,[(2, 841840758),(1, 841840758)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,638035974367,-3813062712558,5097973989251,[(1, 841840758)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,637615053988,0,5096711228114,[(5, 1262761137),(3, 1262761137)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,638035974367,-3813062712558,5097973989251,[(1, 841840758)],[9,11,13,15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,637615053988,0,5096711228114,[(9, 1262761137),(3, 1262761137)],[11,15,31,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,637615053988,-3813062712558,5096711228114,[(9, 1262761137),(5, 1262761137)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,637194133609,0,5095027546598,[(13, 1683681516),(11, 1683681516),(7, 1683681516)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,637194133609,0,5095027546598,[(7, 1824854354908)],[23,31,55,63,87,95,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,636773213230,0,5092922944703,[(23, 2104601895),(15, 2104601895)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,637194133609,0,5095027546598,[(7, 6566173102065)],[39,47,55,63,103,111,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,636773213230,0,5092922944703,[(39, 2104601895),(15, 6566594022444)],[47,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,636773213230,0,5092922944703,[(39, 1825275275287),(23, 2104601895)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,636352292851,0,5090397422429,[(55, 2525522274),(47, 2525522274),(31, 2525522274)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,637194133609,0,5095027546598,[(7, 1683681516)],[71,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,636773213230,0,5092922944703,[(71, 2104601895),(15, 2104601895)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,636773213230,0,5092922944703,[(71, 1825275275287),(23, 2104601895)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,636352292851,0,5090397422429,[(87, 2525522274),(79, 2525522274),(31, 2525522274)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,636773213230,0,5092922944703,[(71, 6566594022444),(39, 2104601895)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,636352292851,0,5090397422429,[(103, 2525522274),(79, 6567014942823),(47, 2525522274)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,636352292851,0,5090397422429,[(103, 1825696195666),(87, 2525522274),(55, 2525522274)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,635931372472,0,5087450979776,[(119, 2946442653),(111, 2946442653),(95, 2946442653),(63, 2946442653)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,420920379,0,3367363032,[(63, 5428349061270)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 3367363032),(127, 5087450979776)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,191]⟩
def initial : Sparse.Cells := [(25, 130, 54615097693249),(24, 28, 17905286482450),(23, 102, -482304474891249),(22, 18, -63931014281997),(21, 28, -58594171405952),(20, 6, -12571047006348),(19, 28, -225991339120796),(18, 6, -41018959489290),(17, 11, -95256303137677),(16, 3, -25985305570506),(15, 28, -134088487233110),(14, 6, -21325491227643),(13, 11, -23046919511638),(12, 3, -6291837308859),(11, 11, -89786791117501),(10, 3, -20515793550330),(9, 8, -69294148188016),(8, 2, -24953029835152),(7, 3, -25990356615054),(6, 1, -12477777678713),(5, 3, -25990356615054),(4, 1, -12477777678713),(3, 2, -17329429932310),(2, 1, -8665556806913),(1, 1, -12478619519471),(0, 1, -12479040439850)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,65,[]⟩]
def batchB001 : List Choice := [⟨3,47,[]⟩]
def batchB002 : List Choice := [⟨5,86,[]⟩]
def batchB003 : List Choice := [⟨7,24,[]⟩]
def batchB004 : List Choice := [⟨9,73,[]⟩,⟨11,16,[]⟩]
def batchB006 : List Choice := [⟨13,28,[]⟩,⟨15,10,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,8,[]⟩,⟨79,4,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R05659

namespace NOTTKernel.R05659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05659

namespace NOTTKernel.R05659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05659

namespace NOTTKernel.R05659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05659

namespace NOTTKernel.R05659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05659

namespace NOTTKernel.R05659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05659

namespace NOTTKernel.R05659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05659

namespace NOTTKernel.R05659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05659

namespace NOTTKernel.R05659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05659

namespace NOTTKernel.R05659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05659

namespace NOTTKernel.R05659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB006)))
end NOTTKernel.R05659

namespace NOTTKernel.R05659
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05659
