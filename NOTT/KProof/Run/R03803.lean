import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006718271136,[],[[311278955694200000,0,5,6],[24045168456500000,7,4,5],[224134679870400000,4,5,6],[35001288077000000000,5,3,6],[22071852945190000000,1,7],[8397838920000000,1,0],[8397838920000000,1,1],[8397838920000000,1,2],[8397838920000000,1,3],[8397838920000000,1,4],[8397838920000000,1,5],[8397838920000000,1,6]]⟩
def wire : List Int := (([8,2,-20056776376340,25,0,0,0,2213063781761,0,0,1,1,0,2247225285946,0,1,0,-34161504185,2,1,1,2973036706801,0,1,0,-759972925040,3,2,1,3007198210986,0,2,2,-68323008370,1,-1519945850080,5,2,1,2246385502054,0,1,1,1679567784,7,3,1,3006358427094] ++ ([0,2,5,-2279918775120,3,2519351676,9,2,1,2176382925900,0,1,1,141684720092,11,3,1,2936355850940,0,2,9,-2279918775120,3,212527080138,13,3,1,2175543142008,0,2,9,2519351676,5,212527080138,15,4,1,3098686113994,0,3,13,-3692571887944,11,-649321052216,7,-369310747600,23,4] ++ [1,3359135566,0,1,7,12011997166112,31,5,1,95686822466,0,2,23,-461638434500,15,15014996457640,34,2,1,2972196922910,0,1,2,1679567782,35,3,1,3006358427095,0,2,34,-102484512555,3,2519351673,39,4,1,3005518643203,0,2,35,3359135568,7,3359135564,43,4,1,2935516067049])) ++ ([0,2,35,283369440184,11,3359135564,47,5,1,3097846330103,0,3,43,-811651315270,39,-461638434500,15,4198919455,55,5,1,2519351675,0,2,39,15014996457640,23,4198919455,63,6,1,94847038575,0,3,55,-553966121400,47,18017995749168,31,5038703346,79,5,1,5211024369938,0,1,15,-7448901722778] ++ ([95,6,1,2208025078410,0,2,79,18017995749168,31,-9561239978722,111,6,1,5210184586047,0,2,79,5038703346,47,-12674029535664,127,7,1,2207185294519,0,3,111,21020995040696,95,5878487237,63,-14786367791608,223,7,1,839783891,0,1,95,15450297061633,255,8,1,0,0,2,223,6718271128] ++ [127,17657482356152])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,223,255],25,255,-20056776376340,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2213063781761,0,12020943817190,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,223,255]⟩] [⟨1,2247225285946,0,12055105321375,[(0, -34161504185)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2973036706801,0,14267540872017,[(0, -759972925040)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,3007198210986,0,14335863880387,[(2, -68323008370),(1, -1519945850080)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2246385502054,0,12053425753591,[(1, 1679567784)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3006358427094,0,14333344528711,[(5, -2279918775120),(3, 2519351676)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2176382925900,0,14201097189262,[(1, 141684720092)],[9,11,13,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2936355850940,0,17241828673314,[(9, -2279918775120),(3, 212527080138)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2175543142008,0,14198577837586,[(9, 2519351676),(5, 212527080138)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3098686113994,0,17891149725530,[(13, -3692571887944),(11, -649321052216),(7, -369310747600)],[15,31,47,63,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3359135566,0,2321347362599,[(7, 12011997166112)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,95686822466,0,2876153267890,[(23, -461638434500),(15, 15014996457640)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,2972196922910,0,17233019523797,[(2, 1679567782)],[34,35,39,43,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3006358427095,0,17335504036352,[(34, -102484512555),(3, 2519351673)],[35,39,43,47,55,63,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,3005518643203,0,17332144900784,[(35, 3359135568),(7, 3359135564)],[39,47,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2935516067049,0,20077458998442,[(35, 283369440184),(11, 3359135564)],[43,47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,3097846330103,0,20889110313712,[(43, -811651315270),(39, -461638434500),(15, 4198919455)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,2519351675,0,2317148443144,[(39, 15014996457640),(23, 4198919455)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,94847038575,0,2871114564544,[(55, -553966121400),(47, 18017995749168),(31, 5038703346)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,5211024369938,0,33475011081929,[(15, -7448901722778)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,2208025078410,0,15457015332761,[(79, 18017995749168),(31, -9561239978722)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5210184586047,0,38678477396848,[(79, 5038703346),(47, -12674029535664)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2207185294519,0,17657482356152,[(111, 21020995040696),(95, 5878487237),(63, -14786367791608)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,839783891,0,6718271128,[(95, 15450297061633)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 6718271128),(127, 17657482356152)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(24, 106, 70245178690007),(23, 19, 3996365132913),(22, 87, -1470079798579562),(21, 28, -934583757792280),(20, 19, -289559279038114),(19, 8, -239015886239416),(18, 40, -243181602481839),(17, 9, -66969938616953),(16, 20, -442127590466352),(15, 6, -126848359671550),(14, 6, -128248411194630),(13, 3, -63408471583162),(12, 1, -20815069733598),(11, 11, -89513719026100),(10, 3, -28824102926528),(9, 8, -179424672457192),(8, 2, -39823465041360),(7, 3, -64300073815632),(6, 1, -19949253160433),(5, 3, -64860094424864),(4, 1, -20089258312741),(3, 2, -42495956040355),(2, 1, -20816749301380),(1, 1, -20090937880525),(0, 1, -20056776376340)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,48,[]⟩,⟨3,41,[]⟩]
def batchB002 : List Choice := [⟨5,66,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨34,9,[]⟩,⟨35,8,[]⟩,⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R03803

namespace NOTTKernel.R03803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03803

namespace NOTTKernel.R03803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03803

namespace NOTTKernel.R03803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03803

namespace NOTTKernel.R03803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03803

namespace NOTTKernel.R03803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03803

namespace NOTTKernel.R03803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03803

namespace NOTTKernel.R03803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03803

namespace NOTTKernel.R03803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB009))
end NOTTKernel.R03803

namespace NOTTKernel.R03803
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03803
