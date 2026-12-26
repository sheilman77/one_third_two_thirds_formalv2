import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008984318463,[],[[729923676698500000,0,2,3],[46819672864500000,0,4,5],[33233377931200000,4,1,2],[6735060619630000,7,2,3],[5532206011330000,7,5,6],[33675303098150000000,25,6,20,157],[12834740660000000,1,0],[12834740660000000,1,1],[12834740660000000,1,2],[12834740660000000,1,3],[12834740660000000,1,4],[12834740660000000,1,5],[12834740660000000,1,6]]⟩
def wire : List Int := (([7,4,-7389242506282,23,0,0,0,706684279556,0,0,1,1,1,896994636325,0,1,0,-190310356769,2,1,1,348873127045,0,1,0,357811152511,3,2,1,539183483814,0,2,2,-380620713538,1,715622305022,5,2,1,362945048774,0,1,1,1068099175102,7,3,1,5133896263] ++ [0,2,5,1073433457533,3,1602148762653,9,2,1,1569217224222,0,1,1,5954791591191,11,3,1,1211406071711,0,2,9,1073433457533,3,5282569003294,13,3,1,1172670617083,0,2,9,1189639821417,5,-2429176704927,15,4,1,814859464572,0,3,13,1431244610044,11,1586186428556,7,-3238902273236,19,3]) ++ ([1,537900009748,0,1,3,3850422198,23,4,1,3850422197,0,2,19,2136198350204,7,5133896264,27,4,1,1210122597645,0,2,19,4610346415397,11,5133896264,31,5,1,813575990506,0,3,27,1982733035695,23,-4048627841545,15,6417370330,45,4,1,480663561473,0,1,13,3236224951085,47,5] ++ ([1,122852408962,0,2,45,1789055762555,15,3928232006695,63,6,1,121568934896,0,2,47,7700844396,31,4152042333660,77,4,1,1051101682187,0,1,13,486275739584,79,5,1,693290529676,0,2,77,1789055762555,15,607844674480,95,6,1,692007055610,0,2,79,7700844396,31,729413609376,109,5] ++ [1,359094626577,0,2,77,3928232006695,45,607844674480,111,6,1,1283474066,0,3,109,2146866915066,79,4620239062305,47,729413609376,127,7,1,0,0,3,111,8984318462,95,4844049389270,63,850982544272])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,77,79,95,109,111,127],23,127,-7389242506282,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,706684279556,0,2538870134277,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,77,79,95,109,111,127]⟩] [⟨1,896994636325,0,3101063565286,[(0, -190310356769)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,77,79,95,109,111,127]⟩]) (HAppend.hAppend [⟨2,348873127045,0,2181058981766,[(0, 357811152511)],[2,3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩] (HAppend.hAppend [⟨3,539183483814,0,2561679695304,[(2, -380620713538),(1, 715622305022)],[3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,362945048774,0,2032964390184,[(1, 1068099175102)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5133896263,0,959530932651,[(5, 1073433457533),(3, 1602148762653)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1569217224222,0,6953318462895,[(1, 5954791591191)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1211406071711,0,6252816363089,[(9, 1073433457533),(3, 5282569003294)],[11,15,27,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1172670617083,0,5763678641478,[(9, 1189639821417),(5, -2429176704927)],[13,15,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,814859464572,0,4666629934533,[(13, 1431244610044),(11, 1586186428556),(7, -3238902273236)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,537900009748,0,3090595386591,[(3, 3850422198)],[19,23,27,31,63,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,3850422197,0,954397036387,[(19, 2136198350204),(7, 5133896264)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1210122597645,0,6985757913627,[(19, 4610346415397),(11, 5133896264)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,813575990506,0,5003024877932,[(27, 1982733035695),(23, -4048627841545),(15, 6417370330)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨14,480663561473,0,2527453690393,[(13, 3236224951085)],[45,47,63,109,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,122852408962,0,738397927838,[(45, 1789055762555),(15, 3928232006695)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,121568934896,0,850982544272,[(47, 7700844396),(31, 4152042333660)],[63,127]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1051101682187,0,6084083240223,[(13, 486275739584)],[77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,693290529676,0,4629223380767,[(77, 1789055762555),(15, 607844674480)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,692007055610,0,4844049389270,[(79, 7700844396),(31, 729413609376)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨20,359094626577,0,2155851233528,[(77, 3928232006695),(45, 607844674480)],[109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,1283474066,0,8984318462,[(109, 2146866915066),(79, 4620239062305),(47, 729413609376)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 8984318462),(95, 4844049389270),(63, 850982544272)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,77,79,95,109,111]⟩
def initial : Sparse.Cells := [(22, 80, 86237960976354),(21, 24, 27501403786852),(20, 4, -2234348942950),(19, 28, -97305137355298),(18, 10, -32205619363997),(17, 2, -8403200364151),(16, 28, -3634823237464),(15, 10, -142622283275),(14, 2, -2903301941149),(13, 18, -78305971404029),(12, 5, -9294359694433),(11, 5, -26490188722190),(10, 2, -14268281780942),(9, 8, -32243287920796),(8, 2, -9375751843319),(7, 3, -4262172433077),(6, 1, -1624761271860),(5, 3, -16509705330448),(4, 1, -6511453687949),(3, 2, -14275982625338),(2, 1, -7031431353771),(1, 1, -7579552863051),(0, 1, -7389242506282)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,65,[]⟩]
def batchB001 : List Choice := [⟨2,47,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,26,[]⟩,⟨7,13,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R00701

namespace NOTTKernel.R00701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00701

namespace NOTTKernel.R00701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00701

namespace NOTTKernel.R00701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00701

namespace NOTTKernel.R00701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00701

namespace NOTTKernel.R00701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00701

namespace NOTTKernel.R00701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00701

namespace NOTTKernel.R00701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R00701

namespace NOTTKernel.R00701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00701
