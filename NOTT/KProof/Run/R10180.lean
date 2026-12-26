import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006305699959,[],[[48647994450170000,7,3,4],[2567600277491000000000,5,4,6],[22979873800210000000,1,7],[270401109965000000000,5,6,7],[7882124950000000,1,0],[7882124950000000,1,1],[7882124950000000,1,2],[7882124950000000,1,3],[7882124950000000,1,4],[7882124950000000,1,5],[7882124950000000,1,6]]⟩
def wire : List Int := (([8,7,-19918027684708,16,0,0,0,2303504867485,0,0,1,1,0,2302716654990,0,1,0,788212495,2,1,0,2302716654990,0,1,0,788212495,3,2,1,2301928442495,0,2,2,1576424990,1,1576424990,5,2,1,2301928442495,0,1,1,1576424990,7,3,1,6077886409550] ++ [0,2,5,-11327873901165,3,-11327873901165,15,4,1,3152849980,0,1,7,24298934238280,23,4,1,5806697087090,0,1,7,1084757289840,31,5,1,2364637485,0,2,23,29021662248025,15,3941062475,39,4,1,6077098197055,0,1,7,3152849980,47,5,1,2364637485,0,2,39,30373667797850]) ++ ([15,3941062475,55,5,1,5805908874595,0,2,39,1355946612300,23,3941062475,63,6,1,1576424990,0,3,55,34825994697630,47,4729274970,31,4729274970,95,6,1,2028374482551,0,1,31,-12156059070396,127,7,1,2027586270056,0,2,95,5517487465,63,-14182068915462,255,8,1,0,0,1] ++ [127,16220690160448]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,255],16,255,-19918027684708,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2303504867485,0,15020716557031,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,95,127,255]⟩] (HAppend.hAppend [⟨1,2302716654990,0,15019928344536,[(0, 788212495)],[1,3,5,7,15,23,31,39,47,55,63,95,127,255]⟩] [⟨2,2302716654990,0,15019928344536,[(0, 788212495)],[2,3,7,15,23,31,39,47,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2301928442495,0,15018351919546,[(2, 1576424990),(1, 1576424990)],[3,7,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2301928442495,0,15018351919546,[(1, 1576424990)],[5,7,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6077886409550,0,26346225820711,[(5, -11327873901165),(3, -11327873901165)],[7,15,23,31,39,47,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3152849980,0,2047291582431,[(7, 24298934238280)],[15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5806697087090,0,31065012767981,[(7, 1084757289840)],[23,31,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2364637485,0,2043350519956,[(23, 29021662248025),(15, 3941062475)],[31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,6077098197055,0,32417018317806,[(7, 3152849980)],[39,47,55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2364637485,0,2043350519956,[(39, 30373667797850),(15, 3941062475)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5805908874595,0,36864615942616,[(39, 1355946612300),(23, 3941062475)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1576424990,0,2038621244986,[(55, 34825994697630),(47, 4729274970),(31, 4729274970)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2028374482551,0,16226207647913,[(31, -12156059070396)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,2027586270056,0,16220690160448,[(95, 5517487465),(63, -14182068915462)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(127, 16220690160448)],[255]⟩])))))).toArray,[3,5,7,15,23,31,39,47,55,63,95,127]⟩
def initial : Sparse.Cells := [(15, 24, 18122156920218),(14, 24, -371174406930534),(13, 6, -97169691596844),(12, 18, -18760579780164),(11, 6, -180117828246543),(10, 6, -23422133844573),(9, 3, -93721152295224),(8, 6, -24233337174468),(7, 3, -90476338975644),(6, 3, -20833808130324),(5, 3, -93730610845164),(4, 1, -19915663047223),(3, 2, -39831326094446),(2, 1, -19917239472213),(1, 1, -19917239472213),(0, 1, -19918027684708)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,14,[]⟩,⟨7,13,[]⟩,⟨15,20,[]⟩,⟨23,0,[]⟩,⟨31,3,[]⟩,⟨39,0,[]⟩,⟨47,3,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10180

namespace NOTTKernel.R10180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10180

namespace NOTTKernel.R10180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10180

namespace NOTTKernel.R10180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10180

namespace NOTTKernel.R10180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10180

namespace NOTTKernel.R10180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10180

namespace NOTTKernel.R10180
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10180
