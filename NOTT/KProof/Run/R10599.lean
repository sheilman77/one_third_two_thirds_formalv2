import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036385552712,[],[[30611045348790000,7,4,5],[34694477325610000,7,5,6],[17392720603690000000,1,7],[1734723866280000000000,5,6,7],[45481940890000000,1,0],[45481940890000000,1,1],[45481940890000000,1,2],[45481940890000000,1,3],[45481940890000000,1,4],[45481940890000000,1,5],[45481940890000000,1,6]]⟩
def wire : List Int := (([8,7,-14274581249412,18,0,0,0,1771109418990,0,0,1,1,0,1766561224901,0,1,0,4548194089,2,1,0,1766561224901,0,1,0,4548194089,3,2,1,1762013030812,0,2,2,9096388178,1,9096388178,5,2,1,1762013030812,0,1,1,9096388178,7,3,1,1757464836723] ++ [0,2,5,13644582267,3,13644582267,15,4,1,5110809274988,0,1,7,-13413377753060,31,5,1,1284319013876,0,1,15,19132451305560,47,5,1,3835586649289,0,1,15,6376113128495,63,6,1,9096388177,0,2,47,22958941566672,31,7651335754194,79,5,1,5106261080900,0,1,15,22740970440]) ++ ([95,6,1,1279770819788,0,2,79,22958941566672,31,27289164528,111,6,1,3831038455201,0,2,79,7651335754194,47,27289164528,127,7,1,4548194089,0,3,111,26785431827784,95,8926558379893,63,31837358616,207,6,1,5101712886811,0,1,79,27289164534,223,7,1,1275222625699,0,2,207,26785431827784] ++ [95,31837358623,239,7,1,3826490261112,0,2,207,8926558379893,111,31837358623,255,8,1,0,0,3,239,30611922088896,223,10201781005592,127,36385552712]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,207,223,239,255],18,255,-14274581249412,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1771109418990,0,13465921382556,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨1,1766561224901,0,13461373188467,[(0, 4548194089)],[1,3,5,7,15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1766561224901,0,13461373188467,[(0, 4548194089)],[2,3,7,15,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨3,1762013030812,0,13452276800289,[(2, 9096388178),(1, 9096388178)],[3,7,15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1762013030812,0,13452276800289,[(1, 9096388178)],[5,7,15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1757464836723,0,13438632218022,[(5, 13644582267),(3, 13644582267)],[7,15,31,47,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5110809274988,0,26852009971082,[(7, -13413377753060)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1284319013876,0,7719558665522,[(15, 19132451305560)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,3835586649289,0,23027164478000,[(15, 6376113128495)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,9096388177,0,68222911328,[(47, 22958941566672),(31, 7651335754194)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5106261080900,0,31921885499277,[(15, 22740970440)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1279770819788,0,8962943932605,[(79, 22958941566672),(31, 27289164528)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3831038455201,0,26821817380496,[(79, 7651335754194),(47, 27289164528)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4548194089,0,36385552712,[(111, 26785431827784),(95, 8926558379893),(63, 31837358616)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨14,5101712886811,0,36987212833376,[(79, 27289164534)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1275222625699,0,10201781005592,[(207, 26785431827784),(95, 31837358623)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3826490261112,0,30611922088896,[(207, 8926558379893),(111, 31837358623)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(239, 30611922088896),(223, 10201781005592),(127, 36385552712)],[255]⟩])))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(17, 36, 200145256181454),(16, 9, -179592801792132),(15, 9, -41824349479830),(14, 3, -82831919108892),(13, 18, 53584139654208),(12, 6, -123731581974657),(11, 6, -39539750006028),(10, 3, -82913786602494),(9, 6, 2392506237135),(8, 3, -63853670128329),(7, 3, -25584655597134),(6, 3, -82982009513814),(5, 3, -42741876254634),(4, 1, -14260936667145),(3, 2, -28521873334290),(2, 1, -14270033055323),(1, 1, -14270033055323),(0, 1, -14274581249412)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10599

namespace NOTTKernel.R10599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10599

namespace NOTTKernel.R10599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10599

namespace NOTTKernel.R10599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10599

namespace NOTTKernel.R10599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10599

namespace NOTTKernel.R10599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10599

namespace NOTTKernel.R10599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10599
