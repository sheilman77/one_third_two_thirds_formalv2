import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002352788032,[],[[580473246642500000,0,4,5],[396503943722000000,0,5,6],[2305221948590000000,1,7],[2940985040000000,1,0],[2940985040000000,1,1],[2940985040000000,1,2],[2940985040000000,1,3],[2940985040000000,1,4],[2940985040000000,1,5],[2940985040000000,1,6]]⟩
def wire : List Int := ([8,7,-5428895214000,15,0,0,0,232580884387,0,0,1,1,0,232286785883,0,1,0,294098504,2,1,0,232286785883,0,1,0,294098504,3,2,1,231992687379,0,2,2,588197008,1,588197008,5,2,1,231992687379,0,1,1,588197008,7,3,1,231698588875] ++ ([0,2,5,882295512,3,882295512,15,4,1,231404490371,0,1,7,1176394016,31,5,1,231110391867,0,1,15,1470492520,39,4,1,231404490371,0,1,7,5805908860441,47,5,1,231110391867,0,2,39,1470492520,15,5806202958945,63,6,1,230816293363,0,2,47,1764591024] ++ [31,1764591024,95,6,1,230816293363,0,1,31,3966804028244,127,7,1,230522194859,0,2,95,2058689528,63,2058689528,223,7,1,294098504,0,1,95,1613655364013,255,8,1,0,0,2,223,2352788032,127,1844177558872]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,223,255],15,255,-5428895214000,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,232580884387,0,1852412316984,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,223,255]⟩] (HAppend.hAppend [⟨1,232286785883,0,1852118218480,[(0, 294098504)],[1,3,5,7,15,31,39,47,63,95,127,223,255]⟩] [⟨2,232286785883,0,1852118218480,[(0, 294098504)],[2,3,7,15,31,39,47,63,95,127,223,255]⟩])) (HAppend.hAppend [⟨3,231992687379,0,1851530021472,[(2, 588197008),(1, 588197008)],[3,7,15,31,39,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,231992687379,0,1851530021472,[(1, 588197008)],[5,7,15,31,39,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,231698588875,0,1850647725960,[(5, 882295512),(3, 882295512)],[7,15,31,39,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,231404490371,0,1849471331944,[(7, 1176394016)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,231110391867,0,1848000839424,[(15, 1470492520)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,231404490371,0,1849471331944,[(7, 5805908860441)],[39,47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,231110391867,0,1848000839424,[(39, 1470492520),(15, 5806202958945)],[47,63,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,230816293363,0,1846236248400,[(47, 1764591024),(31, 1764591024)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,230816293363,0,1616008152045,[(31, 3966804028244)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,230522194859,0,1844177558872,[(95, 2058689528),(63, 2058689528)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨13,294098504,0,2352788032,[(95, 1613655364013)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,0,0,0,[(223, 2352788032),(127, 1844177558872)],[255]⟩])))))).toArray,[3,5,7,15,31,39,47,63,95,127,223]⟩
def initial : Sparse.Cells := [(14, 15, 4280703677565),(13, 3, 467926967451),(12, 12, -18324412360446),(11, 3, -4373039124588),(10, 9, -13976077510194),(9, 6, 2281492379910),(8, 3, 1136334712395),(7, 3, -16273451209320),(6, 3, -16277862686880),(5, 3, -16281391868928),(4, 1, -5428012918488),(3, 2, -10856025836976),(2, 1, -5428601115496),(1, 1, -5428601115496),(0, 1, -5428895214000)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,43,[39]⟩,⟨5,37,[33]⟩]
def batchB002 : List Choice := [⟨7,21,[17]⟩,⟨15,10,[6]⟩,⟨31,6,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R10547

namespace NOTTKernel.R10547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10547

namespace NOTTKernel.R10547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10547

namespace NOTTKernel.R10547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10547

namespace NOTTKernel.R10547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10547

namespace NOTTKernel.R10547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10547

namespace NOTTKernel.R10547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R10547

namespace NOTTKernel.R10547
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10547
