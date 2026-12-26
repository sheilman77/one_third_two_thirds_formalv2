import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,11,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025945275488,[],[[124695632398200000,0,5,6],[193910055380500000,4,1,2],[68046956388400000,4,5,6],[746439131887000000000,5,3,6],[1442863750829000000000,5,6,7],[2005070121808000,12,4,6],[1939100553805000000,27,8688],[32431594360000000,1,0],[32431594360000000,1,1],[32431594360000000,1,2],[32431594360000000,1,3],[32431594360000000,1,4],[32431594360000000,1,5],[32431594360000000,1,6],[32431594360000000,1,7]]⟩
def wire : List Int := (([8,6,-13660184754168,27,0,0,0,2106212349607,-11634603322830,0,1,1,0,2990574842376,-11634603322830,1,0,-884362492769,2,1,1,22702116049,0,1,0,2083510233558,3,2,1,907064608818,0,2,2,-1768724985538,1,4167020467116,5,2,1,4785265716428,-11634603322830,1,1,-3589381748104,7,3,1,2751293667121] ++ ([0,2,5,6101916147921,3,-5532687174909,9,2,1,1494453419166,-11634603322830,1,1,2992242846420,11,3,1,903345120688,0,2,9,1773324895434,3,11158464390,13,3,1,3289144293218,-11634603322830,2,9,-5384072622156,5,4488364269630,15,4,1,2747574178991,0,3,13,2166280456908,11,-7376916233212,7,14877952520,21,3] ++ [1,2776952435184,-11634603322830,1,5,6024939843732,23,4,1,742980385877,0,2,21,8135888197228,7,8033253124976,29,4,1,1280831011974,-11634603322830,2,21,5984485692840,13,8033253124976,31,5,1,739260897747,0,3,29,2707850571135,23,18597440650,15,10041566406220,39,4,1,2018042759551,0,1,7,2933003630280,47,5])) ++ ([1,2014323271421,0,2,39,18597440650,15,3666254537850,55,5,1,9729478307,0,2,39,10041566406220,23,3666254537850,63,6,1,6009990177,0,3,55,22316928780,47,12049879687464,31,4399505445420,75,4,1,1396815092923,0,1,11,-726923564958,79,5,1,3241044151226,0,2,75,-9221145291515,15,-1220393537193] ++ ([95,6,1,1232730869982,0,2,79,12049879687464,31,-1713863509428,111,6,1,2507793243656,0,2,79,4399505445420,47,-2960819833410,127,7,1,499479962412,0,3,111,14058192968708,95,5132756352990,63,-3454289805645,207,6,1,2741564188814,0,1,79,2996879774472,223,7,1,733250907570,0,2,207,14058192968708] ++ [95,3496359736884,239,7,1,2008313281244,0,2,207,5132756352990,111,3496359736884,255,8,1,0,0,3,239,16066506249952,223,5866007260560,127,3995839699296])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,75,79,95,111,127,207,223,239,255],27,255,-13660184754168,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2106212349607,-11634603322830,7045472558368,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2990574842376,-11634603322830,10897707777464,[(0, -884362492769)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] [⟨2,22702116049,0,4961962324810,[(0, 2083510233558)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,907064608818,0,6730687310348,[(2, -1768724985538),(1, 4167020467116)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4785265716428,-11634603322830,18365290633178,[(1, -3589381748104)],[5,7,13,15,21,23,29,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2751293667121,0,12263374485257,[(5, 6101916147921),(3, -5532687174909)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1494453419166,-11634603322830,9379030407513,[(1, 2992242846420)],[9,11,13,15,29,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,903345120688,0,7605705512079,[(9, 1773324895434),(3, 11158464390)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3289144293218,-11634603322830,15682159035182,[(9, -5384072622156),(5, 4488364269630)],[13,15,29,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2747574178991,0,14982621745291,[(13, 2166280456908),(11, -7376916233212),(7, 14877952520)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,2776952435184,-11634603322830,12366009557509,[(5, 6024939843732)],[21,23,29,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,742980385877,0,4230121360281,[(21, 8135888197228),(7, 8033253124976)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1280831011974,-11634603322830,7648905910206,[(21, 5984485692840),(13, 8033253124976)],[29,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,739260897747,0,4941055339071,[(29, 2707850571135),(23, 18597440650),(15, 10041566406220)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2018042759551,0,10605433228651,[(7, 2933003630280)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2014323271421,0,12591429581115,[(39, 18597440650),(15, 3666254537850)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,9729478307,0,563866822431,[(39, 10041566406220),(23, 3666254537850)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6009990177,0,541549893651,[(55, 22316928780),(47, 12049879687464),(31, 4399505445420)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨18,1396815092923,0,11957330448235,[(11, -726923564958)],[75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,3241044151226,0,21178475739750,[(75, -9221145291515),(15, -1220393537193)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1232730869982,0,9128596052286,[(79, 12049879687464),(31, -1713863509428)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,2507793243656,0,18054032668004,[(79, 4399505445420),(47, -2960819833410)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,499479962412,0,3995839699296,[(111, 14058192968708),(95, 5132756352990),(63, -3454289805645)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2741564188814,0,19924200229268,[(79, 2996879774472)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,733250907570,0,5866007260560,[(207, 14058192968708),(95, 3496359736884)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2008313281244,0,16066506249952,[(207, 5132756352990),(111, 3496359736884)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 16066506249952),(223, 5866007260560),(127, 3995839699296)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,75,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(26, 151, 384139945734697),(25, 33, -358544102144716),(24, 37, -105531325561287),(23, 11, -168756664231566),(22, 81, -222684617091412),(21, 22, -323167672007488),(20, 26, -182320137144493),(19, 11, -201722341750758),(18, 3, -35660359557146),(17, 33, -45937154842462),(16, 7, -19925240284067),(15, 11, -137270871988840),(14, 3, -38021302592067),(13, 15, -87438519314419),(12, 3, -55543748925091),(11, 4, -26693655062060),(10, 1, -23743592474139),(9, 8, -128635398021523),(8, 2, -53851148393744),(7, 3, -33479588862272),(6, 1, -23186907723347),(5, 3, -46820313482907),(4, 1, -29768532317871),(3, 2, -23722926285969),(2, 1, -11576674520610),(1, 1, -26179150569767),(0, 1, -25294788076998)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,44,[]⟩,⟨3,20,[]⟩]
def batchB002 : List Choice := [⟨5,79,[25]⟩,⟨7,10,[]⟩]
def batchB004 : List Choice := [⟨9,43,[]⟩,⟨11,1,[]⟩,⟨13,20,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨21,88,[1,41,42,43,44,78,79]⟩]
def batchB009 : List Choice := [⟨23,12,[]⟩,⟨29,13,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 (HAppend.hAppend batchB008 batchB009)))⟩
end NOTTKernel.R03447

namespace NOTTKernel.R03447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03447

namespace NOTTKernel.R03447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03447

namespace NOTTKernel.R03447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03447

namespace NOTTKernel.R03447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03447

namespace NOTTKernel.R03447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03447

namespace NOTTKernel.R03447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03447

namespace NOTTKernel.R03447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03447

namespace NOTTKernel.R03447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03447

namespace NOTTKernel.R03447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 (Sparse.both passB008 passB009)))
end NOTTKernel.R03447

namespace NOTTKernel.R03447
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,11,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03447
