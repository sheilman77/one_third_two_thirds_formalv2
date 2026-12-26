import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,13,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003177947281,[],[[687453568397200000,0,2,3],[141460541542700000,0,4,5],[123067173056200000,0,5,6],[1419968315800000,4,5,6],[4663847302920000000,1,7],[3972434100000000,1,0],[3972434100000000,1,1],[3972434100000000,1,2],[3972434100000000,1,3],[3972434100000000,1,4],[3972434100000000,1,5],[3972434100000000,1,6]]⟩
def wire : List Int := (([8,2,-7551504942858,27,0,0,0,469165434160,0,0,1,1,0,468768190750,0,1,0,397243410,2,1,1,468768190750,0,1,0,397243410,3,2,1,468370947340,0,2,2,794486820,1,794486820,5,2,1,468370947340,0,1,1,794486820,7,3,1,469007440864] ++ ([0,2,5,-1909480572,3,-1909480572,9,2,1,468370947340,0,1,1,6875330170792,11,3,1,467973703930,0,2,9,1191730230,3,6875727414202,13,3,1,469007440864,0,2,9,-1909480572,5,-1909480572,15,4,1,469643934388,0,3,13,-2545974096,11,-6680921832,7,-2545974096,19,3] ++ [1,467973703930,0,1,3,1191730230,23,4,1,468610197454,0,2,19,-2545974096,7,1588973640,27,4,1,467576460520,0,2,19,6876124657612,11,1588973640,31,5,1,469246690978,0,3,27,-8351152290,23,-3182467620,15,1986217050,39,4,1,453376777363,0,1,7,1477128069431,47,5])) ++ ([1,454013270887,0,2,39,-3182467620,15,1492758732932,55,5,1,452979533953,0,2,39,1986217050,23,78153317505,63,6,1,453616027477,0,3,55,-3818961144,47,2383460460,31,93783981006,77,4,1,481776143679,0,1,13,1179596919302,79,5,1,482412637203,0,2,77,-3182467620,15,1166828216487] ++ ([95,6,1,482015393793,0,2,79,2383460460,31,1154059513672,111,6,1,466781973702,0,2,79,1508389396433,47,-76612216890,127,7,1,466384730292,0,3,111,2780703870,95,109414644507,63,-89380919705,207,6,1,16027906911,0,1,79,2798308381752,223,7,1,15630663501,0,2,207,2780703870] ++ [95,3264693112044,239,7,1,397243410,0,2,207,1524020059934,111,3264693112044,255,8,1,0,0,3,239,3177947280,223,125045308008,127,3731077842336])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,207,223,239,255],27,255,-7551504942858,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,469165434160,0,3715868765356,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,468768190750,0,3715471521946,[(0, 397243410)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩] [⟨2,468768190750,0,3715471521946,[(0, 397243410)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,468370947340,0,3714677035126,[(2, 794486820),(1, 794486820)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,468370947340,0,3715710772060,[(1, 794486820)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,469007440864,0,3717620252632,[(5, -1909480572),(3, -1909480572)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,468370947340,0,3729910455217,[(1, 6875330170792)],[9,11,13,15,27,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,467973703930,0,3728718724987,[(9, 1191730230),(3, 6875727414202)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,469007440864,0,3734921146591,[(9, -1909480572),(5, -1909480572)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,469643934388,0,3737467120687,[(13, -2545974096),(11, -6680921832),(7, -2545974096)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,467973703930,0,3713485304896,[(3, 1191730230)],[19,23,27,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,468610197454,0,3716031278992,[(19, -2545974096),(7, 1588973640)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,467576460520,0,3727129751347,[(19, 6876124657612),(11, 1588973640)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,469246690978,0,3735480903637,[(27, -8351152290),(23, -3182467620),(15, 1986217050)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,453376777363,0,3188076374814,[(7, 1477128069431)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,454013270887,0,3191258842434,[(39, -3182467620),(15, 1492758732932)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,452979533953,0,3637877961487,[(39, 1986217050),(23, 78153317505)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,453616027477,0,3641696922631,[(55, -3818961144),(47, 2383460460),(31, 93783981006)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,481776143679,0,2922951926010,[(13, 1179596919302)],[77,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,482412637203,0,2926134393630,[(77, -3182467620),(15, 1166828216487)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,482015393793,0,3389738420052,[(79, 2383460460),(31, 1154059513672)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,466781973702,0,3267871059324,[(79, 1508389396433),(47, -76612216890)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,466384730292,0,3731077842336,[(111, 2780703870),(95, 109414644507),(63, -89380919705)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,16027906911,0,127826011878,[(79, 2798308381752)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,15630663501,0,125045308008,[(207, 2780703870),(95, 3264693112044)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,397243410,0,3177947280,[(207, 1524020059934),(111, 3264693112044)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 3177947280),(223, 125045308008),(127, 3731077842336)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,77,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(26, 155, 55981791189916),(25, 31, 27816004363431),(24, 38, 7142971711218),(23, 10, -1502479062930),(22, 86, -304700117395613),(21, 21, -54480272525903),(20, 28, -82793763401784),(19, 10, -29485562880450),(18, 2, -5870715863824),(17, 37, -167240992266307),(16, 8, -55583794704300),(15, 11, -39235869223993),(14, 3, -18225283871307),(13, 18, -74105106372030),(12, 5, -3364984123930),(11, 5, -37755236071668),(10, 2, -15098242964796),(9, 8, -32943107813282),(8, 2, -8229909702428),(7, 3, -2023757395278),(6, 1, -675777528656),(5, 3, -22656668079600),(4, 1, -7550313212628),(3, 2, -15100626425256),(2, 1, -7551107699448),(1, 1, -7551107699448),(0, 1, -7551504942858)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,78,[]⟩]
def batchB001 : List Choice := [⟨3,48,[]⟩]
def batchB002 : List Choice := [⟨5,79,[1,41,42,43,76,77,78]⟩]
def batchB003 : List Choice := [⟨7,26,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,15,[]⟩,⟨23,10,[]⟩,⟨27,0,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,1,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R02754

namespace NOTTKernel.R02754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02754

namespace NOTTKernel.R02754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02754

namespace NOTTKernel.R02754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02754

namespace NOTTKernel.R02754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02754

namespace NOTTKernel.R02754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02754

namespace NOTTKernel.R02754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02754

namespace NOTTKernel.R02754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02754

namespace NOTTKernel.R02754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R02754

namespace NOTTKernel.R02754
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,13,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02754
