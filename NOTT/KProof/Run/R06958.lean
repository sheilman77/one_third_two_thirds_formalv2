import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,31,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005338594328,[],[[637778608738800000,0,3,4],[238634413146400000,0,5,6],[5549686056230000,7,6,7],[34045058776250000000,25,7,20,173],[6673242910000000,1,0],[6673242910000000,1,1],[6673242910000000,1,2],[6673242910000000,1,3],[6673242910000000,1,4],[6673242910000000,1,5],[6673242910000000,1,6],[6673242910000000,1,7]]⟩
def wire : List Int := (([8,1,-8660781804127,23,0,0,0,686239769852,0,0,1,1,1,685572445561,0,1,0,667324291,2,1,1,685572445561,0,1,0,667324291,3,2,1,684905121270,0,2,2,1334648582,1,1334648582,5,2,1,684905121270,0,1,1,1334648582,7,3,1,684237796979] ++ [0,2,5,2001972873,3,2001972873,11,3,1,684237796979,0,1,3,2001972873,15,4,1,683570472688,0,2,11,2669297164,7,2669297164,21,3,1,684237796979,0,1,5,6379788060261,23,4,1,821507919616,0,2,21,-549080490548,7,5828705596840,31,5,1,820840595325,0,2]) ++ ([23,3336621455,15,-686350613185,39,4,1,683570472688,0,1,7,2669297164,47,5,1,682903148397,0,2,39,3336621455,15,3336621455,55,5,1,820840595325,0,2,39,5691435474203,23,3336621455,63,6,1,820173271034,0,3,55,4003945746,47,-823620735822,31,4003945746,95,6,1,127267218484] ++ ([0,1,31,6547784392510,127,7,1,126599894193,0,2,95,4671270037,63,4855013637887,151,5,1,694908025423,0,1,23,632999470965,159,6,1,694240701132,0,2,151,4003945746,31,759599365158,183,6,1,694240701132,0,2,151,4003945746,55,759599365158,191,7,1,693573376841,0,3] ++ [183,4671270037,159,4671270037,63,886199259351,223,7,1,667324291,0,2,159,7241357769351,95,886199259351,255,8,1,0,0,3,223,5338594328,191,5548587014728,127,1012799153544])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,151,159,183,191,223,255],23,255,-8660781804127,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,686239769852,0,5054201919974,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] [⟨1,685572445561,0,5053534595683,[(0, 667324291)],[1,3,5,7,11,15,21,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩]) (HAppend.hAppend [⟨2,685572445561,0,5053534595683,[(0, 667324291)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend [⟨3,684905121270,0,5052199947101,[(2, 1334648582),(1, 1334648582)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,684905121270,0,5052199947101,[(1, 1334648582)],[5,7,15,21,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,684237796979,0,5050197974228,[(5, 2001972873),(3, 2001972873)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,684237796979,0,5050197974228,[(3, 2001972873)],[11,15,31,47,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,683570472688,0,5047528677064,[(11, 2669297164),(7, 2669297164)],[15,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,684237796979,0,5326072868084,[(5, 6379788060261)],[21,23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,821507919616,0,5875153358632,[(21, -549080490548),(7, 5828705596840)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,820840595325,0,5871816737177,[(23, 3336621455),(15, -686350613185)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,683570472688,0,5047528677064,[(7, 2669297164)],[39,47,55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,682903148397,0,5044192055609,[(39, 3336621455),(15, 3336621455)],[47,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,820840595325,0,5871816737177,[(39, 5691435474203),(23, 3336621455)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,820173271034,0,5867812791431,[(55, 4003945746),(47, -823620735822),(31, 4003945746)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,127267218484,0,891537853679,[(31, 6547784392510)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,126599894193,0,1012799153544,[(95, 4671270037),(63, 4855013637887)],[127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,694908025423,0,5557262230511,[(23, 632999470965)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,694240701132,0,5553258284765,[(151, 4003945746),(31, 759599365158)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,694240701132,0,5553258284765,[(151, 4003945746),(55, 759599365158)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,693573376841,0,5548587014728,[(183, 4671270037),(159, 4671270037),(63, 886199259351)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,667324291,0,5338594328,[(159, 7241357769351),(95, 886199259351)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 5338594328),(191, 5548587014728),(127, 1012799153544)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(22, 103, 90455508082183),(21, 22, 43113145910706),(20, 48, -216101546991016),(19, 11, -23634041644600),(18, 13, -59929119525252),(17, 4, -8780291162304),(16, 33, -36428088686619),(15, 9, 928821100236),(14, 24, -153919278526476),(13, 7, -20186961821386),(12, 8, -69206175518096),(11, 3, -25962325683651),(10, 9, -58001238432354),(9, 4, -11312289046164),(8, 1, -2278991770993),(7, 5, -43270542806085),(6, 2, -17313555716762),(5, 3, -25970333575143),(4, 1, -8658779831254),(3, 2, -17317559662508),(2, 1, -8660114479836),(1, 1, -8660114479836),(0, 1, -8660781804127)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,63,[]⟩]
def batchB001 : List Choice := [⟨2,35,[]⟩,⟨3,27,[]⟩,⟨5,16,[]⟩,⟨7,10,[]⟩]
def batchB005 : List Choice := [⟨11,35,[1,14,16,22,25,28,29,33,34]⟩,⟨15,15,[7,10,14]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,7,[6]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R06958

namespace NOTTKernel.R06958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06958

namespace NOTTKernel.R06958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06958

namespace NOTTKernel.R06958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06958

namespace NOTTKernel.R06958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06958

namespace NOTTKernel.R06958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06958

namespace NOTTKernel.R06958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06958

namespace NOTTKernel.R06958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R06958

namespace NOTTKernel.R06958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,31,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06958
