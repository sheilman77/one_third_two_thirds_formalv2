import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,15,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064853768394,[],[[37741443172720000,7,6,7],[2365170423062000000000,5,7,8],[1225855682728000,28,4,7,3],[13174147884690000000,32,8,200,1849,9245,3],[72059742660000000,1,0],[72059742660000000,1,1],[72059742660000000,1,2],[72059742660000000,1,3],[72059742660000000,1,4],[72059742660000000,1,5],[72059742660000000,1,6],[72059742660000000,1,7],[72059742660000000,1,8]]⟩
def wire : List Int := (([9,7,-20749440915287,25,0,0,0,2699683345331,0,0,1,1,0,2692477371065,0,1,0,7205974266,2,1,0,2692477371065,0,1,0,7205974266,3,2,1,2685271396799,0,2,2,14411948532,1,14411948532,5,2,1,2685271396799,0,1,1,14411948532,7,3,1,2678065422533] ++ ([0,2,5,21617922798,3,21617922798,15,4,1,5974093441387,0,1,7,-13184112075416,23,4,1,1445003765539,0,1,7,4932246627976,31,5,1,4741031784393,0,2,23,-16480140094270,15,6165308284970,47,5,1,5966887467121,0,1,15,36029871330,63,6,1,4733825810127,0,2,47,7398369941964] ++ [31,43235845596,79,5,1,1254679579792,0,1,15,23597069307975,95,6,1,21617922798,0,2,79,7398369941964,31,28316483169570,111,6,1,1247473605526,0,2,79,43235845596,47,28316483169570,127,7,1,14411948532,0,3,111,8631431598958,95,50441819862,63,33035897031165,143,5,1,6236546620997,0,1])) ++ ([15,-1312265898050,159,6,1,5003484964003,0,2,143,7398369941964,31,-1574719077660,175,6,1,6229340646731,0,2,143,43235845596,47,-1574719077660,191,7,1,4996278989737,0,3,175,8631431598958,159,50441819862,63,-1837172257270,207,6,1,1517132759402,0,2,143,28316483169570,79,-1574719077660,223,7,1,284071102408] ++ ([0,3,207,8631431598958,159,33035897031165,95,-1837172257270,239,7,1,1509926785136,0,3,207,50441819862,175,33035897031165,111,-1837172257270,255,8,1,276865128142,0,4,239,9864493255952,223,57647794128,191,37755310892760,127,-2099625436880,447,8,1,4719413861595,0,1,191,2214921025136,511,9,1,0,0,2] ++ [447,42474724754355,255,2491786153278])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,447,511],25,511,-20749440915287,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2699683345331,0,17254428085132,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,447,511]⟩] [⟨1,2692477371065,0,17247222110866,[(0, 7205974266)],[1,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,447,511]⟩]) (HAppend.hAppend [⟨2,2692477371065,0,17247222110866,[(0, 7205974266)],[2,3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,447,511]⟩] (HAppend.hAppend [⟨3,2685271396799,0,17232810162334,[(2, 14411948532),(1, 14411948532)],[3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2685271396799,0,17232810162334,[(1, 14411948532)],[5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2678065422533,0,17211192239536,[(5, 21617922798),(3, 21617922798)],[7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5974093441387,0,31438041786199,[(7, -13184112075416)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1445003765539,0,12278945611560,[(7, 4932246627976)],[23,31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4741031784393,0,28759085705830,[(23, -16480140094270),(15, 6165308284970)],[31,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5966887467121,0,37340075484926,[(15, 36029871330)],[47,63,111,127,175,191,239,255,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,4733825810127,0,33428057747563,[(47, 7398369941964),(31, 43235845596)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1254679579792,0,7840972478224,[(15, 23597069307975)],[79,95,111,127,207,223,239,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,21617922798,0,442602536260,[(79, 7398369941964),(31, 28316483169570)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1247473605526,0,9023592315356,[(79, 43235845596),(47, 28316483169570)],[111,127,239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,14411948532,0,392160716398,[(111, 8631431598958),(95, 50441819862),(63, 33035897031165)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6236546620997,0,39497348715934,[(15, -1312265898050)],[143,159,175,191,207,223,239,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5003484964003,0,35585330978571,[(143, 7398369941964),(31, -1574719077660)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,6229340646731,0,45392176440395,[(143, 43235845596),(47, -1574719077660)],[175,191,239,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,4996278989737,0,40247097046038,[(175, 8631431598958),(159, 50441819862),(63, -1837172257270)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,1517132759402,0,11180865546364,[(143, 28316483169570),(79, -1574719077660)],[207,223,239,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,284071102408,0,2549433947406,[(207, 8631431598958),(159, 33035897031165),(95, -1837172257270)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1509926785136,0,12356279409230,[(207, 50441819862),(175, 33035897031165),(111, -1837172257270)],[239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,276865128142,0,2491786153278,[(239, 9864493255952),(223, 57647794128),(191, 37755310892760),(127, -2099625436880)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨23,4719413861595,0,42474724754355,[(191, 2214921025136)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 42474724754355),(255, 2491786153278)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,447]⟩
def initial : Sparse.Cells := [(24, 114, 797022513635604),(23, 24, -654742875454788),(22, 90, 208111241190852),(21, 18, -127895709736818),(20, 24, -15206420620689),(19, 6, -56262200365137),(18, 24, -707900980058052),(17, 6, -211765060646994),(16, 9, -272798275957905),(15, 3, -105607749129471),(14, 24, 24433474999083),(13, 6, -47363448287229),(12, 9, -18723056856450),(11, 3, -30879743511396),(10, 9, -259045659110229),(9, 3, -101562861821331),(8, 6, -179937322188366),(7, 3, -47321875325145),(6, 3, -101670951435321),(5, 3, -62118615209073),(4, 1, -20727822992489),(3, 2, -41455645984978),(2, 1, -20742234941021),(1, 1, -20742234941021),(0, 1, -20749440915287)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,5,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10262

namespace NOTTKernel.R10262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10262

namespace NOTTKernel.R10262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10262

namespace NOTTKernel.R10262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10262

namespace NOTTKernel.R10262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10262

namespace NOTTKernel.R10262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10262

namespace NOTTKernel.R10262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,15,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10262
