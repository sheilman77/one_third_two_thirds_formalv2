import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,23,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002130100944,[],[[333129040861500000,0,1,2],[623440875155100000,0,2,3],[11496627065000000,0,6,7],[319334569184000000,27,8688],[2662626180000000,1,0],[2662626180000000,1,1],[2662626180000000,1,2],[2662626180000000,1,3],[2662626180000000,1,4],[2662626180000000,1,5],[2662626180000000,1,6],[2662626180000000,1,7]]⟩
def wire : List Int := (([8,6,-6017299192868,20,0,0,0,321464670128,-1916007415104,0,1,1,0,321198407510,-1916007415104,1,0,266262618,2,1,1,321198407510,0,1,0,266262618,3,2,1,320932144892,0,2,2,532525236,1,532525236,5,2,1,320932144892,-1916007415104,1,1,3331822933851,7,3,1,320665882274] ++ [0,2,5,798787854,3,798787854,9,2,1,320932144892,-1916007415104,1,1,6234941276787,11,3,1,320665882274,0,2,9,798787854,3,6235207539405,13,3,1,320665882274,-1916007415104,2,9,3332089196469,5,798787854,15,4,1,320399619656,0,3,13,1065050472,11,1065050472,7,1065050472,23,4]) ++ ([1,320399619656,0,1,7,1065050472,31,5,1,320133357038,0,2,23,1331313090,15,1331313090,45,4,1,320399619656,-1916007415104,1,13,1065050472,47,5,1,320133357038,0,2,45,1331313090,15,1331313090,63,6,1,319867094420,0,2,47,1597575708,31,1597575708,87,5,1,320133357038] ++ [0,1,23,1331313090,95,6,1,319867094420,0,2,87,1597575708,31,1597575708,127,7,1,319600831802,0,2,95,1863838326,63,1863838326,191,7,1,266262618,0,1,63,2352172093264,255,8,1,0,0,2,191,2130100944,127,2556806654416]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,191,255],20,255,-6017299192868,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,321464670128,-1916007415104,2359893709186,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,191,255]⟩] [⟨1,321198407510,-1916007415104,2359627446568,[(0, 266262618)],[1,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,321198407510,0,2359627446568,[(0, 266262618)],[2,3,7,11,15,23,31,47,63,87,95,127,191,255]⟩] [⟨3,320932144892,0,2359094921332,[(2, 532525236),(1, 532525236)],[3,7,11,15,23,31,47,63,87,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,320932144892,-1916007415104,2359094921332,[(1, 3331822933851)],[5,7,13,15,23,31,45,47,63,87,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,320665882274,0,2358296133478,[(5, 798787854),(3, 798787854)],[7,15,23,31,47,63,87,95,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,320932144892,-1916007415104,2359094921332,[(1, 6234941276787)],[9,11,13,15,31,45,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,320665882274,0,2358296133478,[(9, 798787854),(3, 6235207539405)],[11,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,320665882274,-1916007415104,2358296133478,[(9, 3332089196469),(5, 798787854)],[13,15,31,45,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,320399619656,0,2357231083006,[(13, 1065050472),(11, 1065050472),(7, 1065050472)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,320399619656,0,2357231083006,[(7, 1065050472)],[23,31,63,87,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,320133357038,0,2355899769916,[(23, 1331313090),(15, 1331313090)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨12,320399619656,-1916007415104,2357231083006,[(13, 1065050472)],[45,47,63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,320133357038,0,2355899769916,[(45, 1331313090),(15, 1331313090)],[47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,319867094420,0,2354302194208,[(47, 1597575708),(31, 1597575708)],[63,127,191,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,320133357038,0,2560268068450,[(23, 1331313090)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,319867094420,0,2558670492742,[(87, 1597575708),(31, 1597575708)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,319600831802,0,2556806654416,[(95, 1863838326),(63, 1863838326)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,266262618,0,2130100944,[(63, 2352172093264)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 2130100944),(127, 2556806654416)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,191]⟩
def initial : Sparse.Cells := [(19, 56, 16114855294765),(18, 21, 9241045164348),(17, 35, -82659154893967),(16, 14, -42569820441181),(15, 3, -14708625352179),(14, 21, -40154568794196),(13, 10, -12304556735150),(12, 2, -2964298394803),(11, 11, -27883561148914),(10, 3, -14712619291449),(9, 8, -13185586301455),(8, 2, -2966428495747),(7, 3, 656121403173),(6, 1, -1698099068567),(5, 3, -14715814442865),(4, 1, -4601217411503),(3, 2, -12033000810028),(2, 1, -6017032930250),(1, 1, -7933040345354),(0, 1, -7933306607972)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,81,[]⟩]
def batchB001 : List Choice := [⟨3,42,[]⟩,⟨5,31,[]⟩,⟨7,16,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,8,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB008))⟩
end NOTTKernel.R06319

namespace NOTTKernel.R06319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06319

namespace NOTTKernel.R06319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06319

namespace NOTTKernel.R06319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06319

namespace NOTTKernel.R06319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06319

namespace NOTTKernel.R06319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06319

namespace NOTTKernel.R06319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06319

namespace NOTTKernel.R06319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB008))
end NOTTKernel.R06319

namespace NOTTKernel.R06319
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,23,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06319
