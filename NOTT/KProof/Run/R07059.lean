import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052132572234,[],[[20326726430500000,4,6,7],[47790468368150000,7,7,8],[50176858988800000000,25,8,100,943],[57925080260000000,1,0],[57925080260000000,1,1],[57925080260000000,1,2],[57925080260000000,1,3],[57925080260000000,1,4],[57925080260000000,1,5],[57925080260000000,1,6],[57925080260000000,1,7],[57925080260000000,1,8]]⟩
def wire : List Int := (([9,1,-43986200190909,32,0,0,0,5069818471111,0,0,1,1,1,5064025963085,0,1,0,5792508026,2,1,1,6251858054376,0,1,0,-1182039583265,3,2,1,6246065546350,0,2,2,11585016052,1,-2364079166530,5,2,1,5058233455059,0,1,1,11585016052,7,3,1,6240273038324] ++ ([0,2,5,-3546118749795,3,17377524078,11,3,1,6240273038324,0,1,3,17377524078,15,4,1,6234480530298,0,2,11,23170032104,7,23170032104,21,3,1,5052440947033,0,1,5,17377524078,23,4,1,6234480530298,0,2,21,-4728158333060,7,23170032104,31,5,1,6243485879114,0,2] ++ [23,-45026744080,15,-45026744080,43,4,1,6234480530298,0,1,11,23170032104,47,5,1,6228688022272,0,2,43,28962540130,15,28962540130,63,6,1,6252491227930,0,2,47,-142819233948,31,-54032092896,95,6,1,6019628249942,0,1,31,1343145775032,127,7,1,6028633598758,0,2,95,-63037441712])) ++ (([63,1567003404204,191,7,1,468289199263,0,1,63,40489414200669,255,8,1,244431570091,0,2,191,1790861033376,127,46273616229336,258,2,1,6007426484285,0,1,2,488863140182,259,3,1,6001633976259,0,2,258,17377524078,3,733294710273,263,4,1,5995841468233,0,2,259,23170032104,7,977726280364] ++ [267,4,1,5995841468233,0,2,259,23170032104,11,977726280364,271,5,1,5990048960207,0,3,267,28962540130,263,28962540130,15,1222157850455,279,5,1,5990048960207,0,2,263,28962540130,23,1222157850455,287,6,1,5999054309023,0,3,279,-54032092896,271,-54032092896,31,1466589420546,299,5,1,5990048960207]) ++ ([0,2,267,28962540130,43,1222157850455,303,6,1,5984256452181,0,3,299,34755048156,271,34755048156,47,1466589420546,319,7,1,6008059657839,0,3,303,-166622439606,287,-63037441712,63,1711020990637,351,7,1,5775196679851,0,2,287,1567003404204,95,1711020990637,383,8,1,5784202028667,0,3,351,-72042790528] ++ [319,1790861033376,127,1955452560728,447,8,1,223857629172,0,2,319,46273616229336,191,1955452560728,511,9,1,0,0,3,447,2014718662548,383,52057818258003,255,2199884130819])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,258,259,263,267,271,279,287,299,303,319,351,383,447,511],32,511,-43986200190909,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5069818471111,0,39667123302065,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,258,259,263,267,271,279,287,299,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5064025963085,0,39661330794039,[(0, 5792508026)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,259,263,267,271,279,287,299,303,319,351,383,447,511]⟩] [⟨2,6251858054376,0,44397861302361,[(0, -1182039583265)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,258,259,263,267,271,279,287,299,303,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6246065546350,0,44386276286309,[(2, 11585016052),(1, -2364079166530)],[3,7,11,15,23,31,43,47,63,95,127,191,255,259,263,267,271,279,287,299,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5058233455059,0,39649745777987,[(1, 11585016052)],[5,7,15,21,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6240273038324,0,44368898762231,[(5, -3546118749795),(3, 17377524078)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6240273038324,0,44368898762231,[(3, 17377524078)],[11,15,31,43,47,63,95,127,191,255,267,271,287,299,303,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6234480530298,0,44345728730127,[(11, 23170032104),(7, 23170032104)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5052440947033,0,39632368253909,[(5, 17377524078)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6234480530298,0,44360526586969,[(21, -4728158333060),(7, 23170032104)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6243485879114,0,44405553331049,[(23, -45026744080),(15, -45026744080)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,6234480530298,0,44345728730127,[(11, 23170032104)],[43,47,63,127,191,255,299,303,319,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6228688022272,0,44316766189997,[(43, 28962540130),(15, 28962540130)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,6252491227930,0,44459585423945,[(47, -142819233948),(31, -54032092896)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,6019628249942,0,48410462918443,[(31, 1343145775032)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,6028633598758,0,48473500360155,[(95, -63037441712),(63, 1567003404204)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,468289199263,0,3970171223276,[(63, 40489414200669)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,244431570091,0,2199884130819,[(191, 1790861033376),(127, 46273616229336)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨18,6007426484285,0,48225977596746,[(2, 488863140182)],[258,259,263,267,271,279,287,299,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨19,6001633976259,0,48208600072668,[(258, 17377524078),(3, 733294710273)],[259,263,267,271,279,287,299,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5995841468233,0,48185430040564,[(259, 23170032104),(7, 977726280364)],[263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,5995841468233,0,48185430040564,[(259, 23170032104),(11, 977726280364)],[267,271,287,299,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,5990048960207,0,48156467500434,[(267, 28962540130),(263, 28962540130),(15, 1222157850455)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,5990048960207,0,48171265357276,[(263, 28962540130),(23, 1222157850455)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,5999054309023,0,48225297450172,[(279, -54032092896),(271, -54032092896),(31, 1466589420546)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨25,5990048960207,0,48156467500434,[(267, 28962540130),(43, 1222157850455)],[299,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,5984256452181,0,48121712452278,[(299, 34755048156),(271, 34755048156),(47, 1466589420546)],[303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,6008059657839,0,48288334891884,[(303, -166622439606),(287, -63037441712),(63, 1711020990637)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,5775196679851,0,51985775467475,[(287, 1567003404204),(95, 1711020990637)],[351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,5784202028667,0,52057818258003,[(351, -72042790528),(319, 1790861033376),(127, 1955452560728)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,223857629172,0,2014718662548,[(319, 46273616229336),(191, 1955452560728)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 2014718662548),(383, 52057818258003),(255, 2199884130819)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,258,259,263,267,271,279,287,299,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(31, 288, 1618672736103863),(30, 97, 44102548112570),(29, 150, -6488587376878236),(28, 44, -1914449820210716),(27, 81, -3641814511656083),(26, 30, -1342168227046473),(25, 7, -312968893292853),(24, 35, -1578453913821787),(23, 10, -453204205048410),(22, 16, -718715652715905),(21, 5, -224137975199242),(20, 6, -270675190335504),(19, 3, -134696551296903),(18, 1, -44679376633992),(17, 41, -31138133461656),(16, 16, -93533095779211),(15, 25, -1123099219949861),(14, 9, -406240214451802),(13, 16, -741363722989915),(12, 7, -321549173089125),(11, 2, -91420046495171),(10, 9, -418328526427090),(9, 4, -187591421355506),(8, 1, -43951445142753),(7, 5, -230331864374864),(6, 2, -91466386559379),(5, 3, -138981327976005),(4, 1, -43968822666831),(3, 2, -91501141607535),(2, 1, -45168239774174),(1, 1, -43980407682883),(0, 1, -43986200190909)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,3,[]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07059

namespace NOTTKernel.R07059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07059

namespace NOTTKernel.R07059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07059

namespace NOTTKernel.R07059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07059

namespace NOTTKernel.R07059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07059

namespace NOTTKernel.R07059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07059

namespace NOTTKernel.R07059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07059
