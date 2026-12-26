import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,23,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009691096775,[],[[322959952366900000,0,3,4],[152338520750800000,4,1,2],[11196881275200000,3,3,4,3],[25675232280350000,7,4,5],[1044138020527000000000,5,5,7],[1523385207508000000,27,8688],[12113870970000000,1,0],[12113870970000000,1,1],[12113870970000000,1,2],[12113870970000000,1,3],[12113870970000000,1,4],[12113870970000000,1,5],[12113870970000000,1,6],[12113870970000000,1,7]]⟩
def wire : List Int := (([8,6,-12872417582664,23,0,0,0,1643978747387,-9140311245048,0,1,1,0,1764082902983,-9140311245048,1,0,-120104155596,2,1,1,8479709676,0,1,0,1635499037711,3,2,1,128583865272,0,2,2,-240208311192,1,3270998075422,5,2,1,4857650199144,-9140311245048,1,1,-6187134592322,7,3,1,3222151161433] ++ [0,2,5,4906497113133,3,-9280701888483,9,2,1,1640489603549,-9140311245048,1,1,247186598868,11,3,1,4990565838,0,2,9,4906497113133,3,370779898302,13,3,1,4734056899710,-9140311245048,2,9,-9280701888483,5,370779898302,15,4,1,3098557861999,0,3,13,6541996150844,11,-12374269184644,7,494373197736,23,4]) ++ ([1,127227460725,0,1,7,15609294326501,31,5,1,3634161291,0,2,23,617966497170,15,15474618503540,37,3,1,5335685999028,-9140311245048,1,5,-1434107399652,39,4,1,3700186961317,0,2,37,6541996150844,7,-1912143199536,45,4,1,5212092699594,-9140311245048,2,37,494373197736,13,-1912143199536,47,5,1,3576593661883] ++ ([0,3,45,8177495188555,39,617966497170,15,-2390178999420,55,5,1,605263260609,0,2,39,18704218027209,23,-2390178999420,63,6,1,481669961175,0,3,55,741559796604,47,18569542204248,31,-2868214799304,87,5,1,126016073628,0,1,23,6056935485,95,6,1,2422774194,0,2,87,741559796604,31,7268322582] ++ [119,6,1,604051873512,0,2,87,-2868214799304,55,7268322582,127,7,1,480458574078,0,3,119,865153096038,95,-3346250599188,63,8479709679,255,8,1,0,0,1,127,3843668592624])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,255],23,255,-12872417582664,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1643978747387,-9140311245048,5371106259735,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,255]⟩] [⟨1,1764082902983,-9140311245048,7246813608638,[(0, -120104155596)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend [⟨2,8479709676,0,3735607222024,[(0, 1635499037711)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend [⟨3,128583865272,0,3975815533216,[(2, -240208311192),(1, 3270998075422)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4857650199144,-9140311245048,21380175130427,[(1, -6187134592322)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3222151161433,0,16473678017294,[(5, 4906497113133),(3, -9280701888483)],[7,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1640489603549,-9140311245048,8511532748047,[(1, 247186598868)],[9,11,13,15,31,45,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4990565838,0,3605035634914,[(9, 4906497113133),(3, 370779898302)],[11,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4734056899710,-9140311245048,22521300970402,[(9, -9280701888483),(5, 370779898302)],[13,15,31,45,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3098557861999,0,15979304819558,[(13, 6541996150844),(11, -12374269184644),(7, 494373197736)],[15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,127227460725,0,1122652813188,[(7, 15609294326501)],[23,31,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,3634161291,0,504686316018,[(23, 617966497170),(15, 15474618503540)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5335685999028,-9140311245048,29581653154565,[(5, -1434107399652)],[37,39,45,47,55,63,119,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,3700186961317,0,23039657003721,[(37, 6541996150844),(7, -1912143199536)],[39,47,55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,5212092699594,-9140311245048,30599185695106,[(37, 494373197736),(13, -1912143199536)],[45,47,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3576593661883,0,22421690506551,[(45, 8177495188555),(39, 617966497170),(15, -2390178999420)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,605263260609,0,4593708098907,[(39, 18704218027209),(23, -2390178999420)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,481669961175,0,3852148302303,[(55, 741559796604),(47, 18569542204248),(31, -2868214799304)],[63,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,126016073628,0,1238977790040,[(23, 6056935485)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2422774194,0,497417993436,[(87, 741559796604),(31, 7268322582)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,604051873512,0,4708821688662,[(87, -2868214799304),(55, 7268322582)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,480458574078,0,3843668592624,[(119, 865153096038),(95, -3346250599188),(63, 8479709679)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(127, 3843668592624)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127]⟩
def initial : Sparse.Cells := [(22, 57, 54927083036446),(21, 57, -164162026743122),(20, 10, -29141331981993),(19, 14, -32156763184518),(18, 3, -7187159727440),(17, 33, -64947784567766),(16, 7, -13400406114715),(15, 15, -276456832905363),(14, 3, -92199524126869),(13, 4, -73841410691396),(12, 1, -29754074975282),(11, 11, -27274234395292),(10, 3, -7205330533895),(9, 8, -145719751381227),(8, 2, -59115535950251),(7, 3, -28295928748638),(6, 1, -21885646384440),(5, 3, -54033213513398),(4, 1, -28319967575630),(3, 2, -21198650518983),(2, 1, -11236918544953),(1, 1, -22132832983308),(0, 1, -22012728827712)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,78,[]⟩]
def batchB001 : List Choice := [⟨3,33,[]⟩,⟨5,16,[]⟩,⟨7,8,[]⟩,⟨9,33,[]⟩]
def batchB005 : List Choice := [⟨11,13,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R05548

namespace NOTTKernel.R05548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05548

namespace NOTTKernel.R05548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05548

namespace NOTTKernel.R05548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05548

namespace NOTTKernel.R05548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05548

namespace NOTTKernel.R05548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05548

namespace NOTTKernel.R05548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05548

namespace NOTTKernel.R05548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R05548

namespace NOTTKernel.R05548
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,23,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05548
