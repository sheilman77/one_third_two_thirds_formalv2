import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10092626801063,[],[[48867589470050000,7,4,5],[2380604561220000000,1,6],[28468531058500000000,1,7],[2051484191288000000000,5,5,7],[115783501330000000,1,0],[115783501330000000,1,1],[115783501330000000,1,2],[115783501330000000,1,3],[115783501330000000,1,4],[115783501330000000,1,5]]⟩
def wire : List Int := (([8,2,-27346331440713,29,0,0,0,3154383662769,0,0,1,1,0,3142805312636,0,1,0,11578350133,2,1,1,6408893440203,0,1,0,-3254509777434,3,2,1,6397315090070,0,2,2,23156700266,1,-6509019554868,5,2,1,3131226962503,0,1,1,23156700266,7,3,1,6385736739937] ++ ([0,2,5,-9763529332302,3,34735050399,9,2,1,3131226962503,0,1,1,23156700266,11,3,1,6385736739937,0,2,9,-9763529332302,3,34735050399,13,3,1,3119648612370,0,2,9,34735050399,5,34735050399,15,4,1,6374158389804,0,3,13,-13018039109736,11,46313400532,7,46313400532,23,4] ++ [1,272795506521,0,1,7,24451764933664,31,5,1,261217156388,0,2,23,57891750665,15,30564706167080,34,2,1,7181105654499,0,1,2,-1544424428592,35,3,1,7169527304366,0,2,34,34735050399,3,-2316636642888,39,4,1,7157948954233,0,2,35,46313400532,7,-3088848857184,43,4,1,7157948954233])) ++ ([0,2,35,46313400532,11,-3088848857184,47,5,1,7146370604100,0,3,43,57891750665,39,57891750665,15,-3861061071480,55,5,1,1045007720817,0,2,39,30564706167080,23,-3861061071480,63,6,1,1033429370684,0,3,55,69470100798,47,36677647400496,31,-4633273285776,77,4,1,2881588156248,0,1,13,952241824488] ++ ([79,5,1,6136097933682,0,2,77,-16272548887170,15,1190302280610,95,6,1,23156700266,0,2,79,36677647400496,31,1428362736732,111,6,1,6908310147978,0,2,79,-4633273285776,47,1428362736732,127,7,1,795368914562,0,3,111,42790588633912,95,-5405485500072,63,1666423192854,171,5,1,6362580039671,0,1] ++ [43,3976844572810,175,6,1,6351001689538,0,2,171,69470100798,47,4772213487372,191,7,1,238060456122,0,2,175,42790588633912,63,5567582401934,239,7,1,6112941233416,0,2,175,1666423192854,111,5567582401934,255,8,1,0,0,3,239,48903529867328,191,1904483648976,127,6362951316496])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,171,175,191,239,255],29,255,-27346331440713,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3154383662769,0,17166690955582,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,171,175,191,239,255]⟩] (HAppend.hAppend [⟨1,3142805312636,0,17155112605449,[(0, 11578350133)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,171,175,191,239,255]⟩] [⟨2,6408893440203,0,26953376988150,[(0, -3254509777434)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,6397315090070,0,26930220287884,[(2, 23156700266),(1, -6509019554868)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3131226962503,0,17131955905183,[(1, 23156700266)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6385736739937,0,26895485237485,[(5, -9763529332302),(3, 34735050399)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3131226962503,0,19967230660899,[(1, 23156700266)],[9,11,13,15,31,43,47,63,77,79,95,111,127,171,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6385736739937,0,32996848120768,[(9, -9763529332302),(3, 34735050399)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3119648612370,0,19932495610500,[(9, 34735050399),(5, 34735050399)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6374158389804,0,32950534720236,[(13, -13018039109736),(11, 46313400532),(7, 46313400532)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,272795506521,0,2443720303821,[(7, 24451764933664)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,261217156388,0,2385828553156,[(23, 57891750665),(15, 30564706167080)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,7181105654499,0,38187290769719,[(2, -1544424428592)],[34,35,39,43,47,55,63,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,7169527304366,0,38152555719320,[(34, 34735050399),(3, -2316636642888)],[35,39,43,47,55,63,111,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,7157948954233,0,38106242318788,[(35, 46313400532),(7, -3088848857184)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7157948954233,0,44207605202071,[(35, 46313400532),(11, -3088848857184)],[43,47,63,111,127,171,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,7146370604100,0,44149713451406,[(43, 57891750665),(39, 57891750665),(15, -3861061071480)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1045007720817,0,7541536151708,[(39, 30564706167080),(23, -3861061071480)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1033429370684,0,7472066050910,[(55, 69470100798),(47, 36677647400496),(31, -4633273285776)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨19,2881588156248,0,21362564329750,[(13, 952241824488)],[77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,6136097933682,0,37635113216920,[(77, -16272548887170),(15, 1190302280610)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,23156700266,0,957465816424,[(79, 36677647400496),(31, 1428362736732)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6908310147978,0,49153539950408,[(79, -4633273285776),(47, 1428362736732)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,795368914562,0,6362951316496,[(111, 42790588633912),(95, -5405485500072),(63, 1666423192854)],[127,255]⟩] (List.replicate 43 (default : Site))) (HAppend.hAppend [⟨24,6362580039671,0,44764542383686,[(43, 3976844572810)],[171,175,191,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6351001689538,0,44695072282888,[(171, 69470100798),(47, 4772213487372)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,238060456122,0,1904483648976,[(175, 42790588633912),(63, 5567582401934)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,6112941233416,0,48903529867328,[(175, 1666423192854),(111, 5567582401934)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 48903529867328),(191, 1904483648976),(127, 6362951316496)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,171,175,191,239]⟩
def initial : Sparse.Cells := [(28, 213, 1922253873404796),(27, 56, -1731846678151794),(26, 66, 318339778999871),(25, 26, -828797716442820),(24, 6, -187858912763688),(23, 91, -107561390647201),(22, 30, -1113403436781198),(21, 21, -42896239979630),(20, 10, -358838064626718),(19, 2, -52649239030854),(18, 40, -188121105116381),(17, 9, -67986744396663),(16, 20, -736799894031360),(15, 6, -211719980200548),(14, 6, -211719980200548),(13, 3, -101165261045445),(12, 1, -32145265646739),(11, 11, -66546639461924),(10, 3, -28071817984155),(9, 8, -283166146066404),(8, 2, -54553722679830),(7, 3, -101427112785147),(6, 1, -27311596390314),(5, 3, -101427112785147),(4, 1, -27311596390314),(3, 2, -64421457163329),(2, 1, -30600841218147),(1, 1, -27334753090580),(0, 1, -27346331440713)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,10,[]⟩,⟨5,17,[]⟩,⟨7,14,[]⟩,⟨9,6,[]⟩,⟨11,0,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨23,16,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩]
def batchB013 : List Choice := [⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R03726

namespace NOTTKernel.R03726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03726

namespace NOTTKernel.R03726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03726

namespace NOTTKernel.R03726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03726

namespace NOTTKernel.R03726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03726

namespace NOTTKernel.R03726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03726

namespace NOTTKernel.R03726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R03726

namespace NOTTKernel.R03726
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03726
