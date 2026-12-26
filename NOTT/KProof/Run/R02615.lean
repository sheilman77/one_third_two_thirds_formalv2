import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,7,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013585720424,[],[[136121661614600000,4,3,4],[185950670763800000,4,4,5],[33896383381080000,7,5,6],[18612049226910000000,1,7],[1530131630470000000000,5,6,7],[16982150530000000,1,0],[16982150530000000,1,1],[16982150530000000,1,2],[16982150530000000,1,3],[16982150530000000,1,4],[16982150530000000,1,5],[16982150530000000,1,6]]⟩
def wire : List Int := (([8,2,-15102797802230,27,0,0,0,1873092428058,0,0,1,1,0,1970490782661,0,1,0,-97398354603,2,1,1,1871394213005,0,1,0,1698215053,3,2,1,2203261225580,0,2,2,-663734025150,1,-465540885838,5,2,1,1968792567608,0,1,1,3396430106,7,3,1,4709561338251] ++ ([0,2,5,-8222306311929,3,-7518900338013,9,2,1,508479381807,0,1,1,2924022801708,11,3,1,741249824726,0,2,9,-698311328757,3,4386034202562,13,3,1,506781166754,0,2,9,5094645159,5,4386034202562,15,4,1,3247549937397,0,3,13,-10963075082572,11,-10025200450684,7,5848045603416,19,3] ++ [1,1468804261064,0,1,3,2203370893548,23,4,1,3975104373735,0,2,19,-10025200450684,7,2937827858064,27,4,1,6792860210,0,2,19,5848045603416,11,2937827858064,31,5,1,2513092972881,0,3,27,-12531500563355,23,7310057004270,15,3672284822580,39,4,1,2199864795476,0,1,7,10038786171100,47,5])) ++ ([1,737853394622,0,2,39,7310057004270,15,12548482713875,55,5,1,1465407830960,0,2,39,3672284822580,23,12548482713875,63,6,1,3396430106,0,3,55,8772068405124,47,4406741787096,31,15058179256650,71,4,1,5037238200366,0,1,7,-1310707448460,79,5,1,3575226799512,0,2,71,7310057004270,15,-1638384310575] ++ ([87,5,1,4302781235850,0,2,71,3672284822580,23,-1638384310575,95,6,1,2840769834996,0,3,87,8772068405124,79,4406741787096,31,-1966061172690,103,5,1,2527541657591,0,2,71,12548482713875,39,-1638384310575,111,6,1,1065530256737,0,3,103,8772068405124,79,15058179256650,47,-1966061172690,119,6,1,1793084693075] ++ [0,3,103,4406741787096,87,15058179256650,55,-1966061172690,127,7,1,331073292221,0,4,119,10234079805978,111,5141198751612,95,17567875799425,63,-2293738034805,255,8,1,0,0,1,127,2648586337768])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255],27,255,-15102797802230,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1873092428058,0,7947667972670,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,1970490782661,0,8045066327273,[(0, -97398354603)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] [⟨2,1871394213005,0,9541655031734,[(0, 1698215053)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,2203261225580,0,10205389056884,[(2, -663734025150),(1, -465540885838)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1968792567608,0,10733031923924,[(1, 3396430106)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4709561338251,0,22110433265429,[(5, -8222306311929),(3, -7518900338013)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,508479381807,0,5121043525565,[(1, 2924022801708)],[9,11,13,15,27,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,741249824726,0,5819354854322,[(9, -698311328757),(3, 4386034202562)],[11,15,27,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,506781166754,0,6346997721362,[(9, 5094645159),(5, 4386034202562)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3247549937397,0,17310072803934,[(13, -10963075082572),(11, -10025200450684),(7, 5848045603416)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1468804261064,0,8729572599674,[(3, 2203370893548)],[19,23,27,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,3975104373735,0,21675399421962,[(19, -10025200450684),(7, 2937827858064)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6792860210,0,2881526996258,[(19, 5848045603416),(11, 2937827858064)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,2513092972881,0,15413027559613,[(27, -12531500563355),(23, 7310057004270),(15, 3672284822580)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2199864795476,0,12071647094329,[(7, 10038786171100)],[39,47,55,63,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,737853394622,0,4761590090059,[(39, 7310057004270),(15, 12548482713875)],[47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1465407830960,0,9126916708087,[(39, 3672284822580),(23, 12548482713875)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3396430106,0,354848302963,[(55, 8772068405124),(47, 4406741787096),(31, 15058179256650)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,5037238200366,0,29110336208379,[(7, -1310707448460)],[71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,3575226799512,0,22847964346030,[(71, 7310057004270),(15, -1638384310575)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4302781235850,0,27940845400396,[(71, 3672284822580),(23, -1638384310575)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2840769834996,0,20216462137193,[(87, 8772068405124),(79, 4406741787096),(31, -1966061172690)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,2527541657591,0,16561853494504,[(71, 12548482713875),(39, -1638384310575)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1065530256737,0,7789785089380,[(103, 8772068405124),(79, 15058179256650),(47, -1966061172690)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1793084693075,0,12882666143746,[(103, 4406741787096),(87, 15058179256650),(55, -1966061172690)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,331073292221,0,2648586337768,[(119, 10234079805978),(111, 5141198751612),(95, 17567875799425),(63, -2293738034805)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(127, 2648586337768)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(26, 124, 157819466081444),(25, 124, -170605239801788),(24, 22, -202985992716260),(23, 28, -192784149815686),(22, 6, -80860423361540),(21, 37, -634022038050382),(20, 8, -179142890364953),(19, 11, -228056426431365),(18, 3, -73819599715060),(17, 37, -75059477287052),(16, 8, -74160074384023),(15, 11, -80513009377085),(14, 3, -39771118856380),(13, 18, -310084327044692),(12, 5, -42147241020634),(11, 5, -108148223564758),(10, 2, -27023828867902),(9, 8, -163059923244515),(8, 2, -23081844234131),(7, 3, -35632986933756),(6, 1, -12276173355125),(5, 3, -69887477369680),(4, 1, -15196799726727),(3, 2, -31430570654998),(2, 1, -15101099587177),(1, 1, -15200196156833),(0, 1, -15102797802230)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,18,[]⟩,⟨3,16,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨9,27,[]⟩,⟨11,10,[]⟩,⟨13,7,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨19,8,[]⟩,⟨23,0,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,6,[]⟩,⟨55,2,[]⟩,⟨63,3,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R02615

namespace NOTTKernel.R02615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02615

namespace NOTTKernel.R02615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02615

namespace NOTTKernel.R02615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02615

namespace NOTTKernel.R02615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02615

namespace NOTTKernel.R02615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02615

namespace NOTTKernel.R02615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R02615

namespace NOTTKernel.R02615
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,7,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02615
