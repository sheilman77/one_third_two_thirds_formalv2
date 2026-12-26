import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,39],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005300519721,[],[[473072450153500000,0,4,5],[342023785510600000,0,6,7],[92451882168000000,4,1,2],[924518821680000000,27,8688],[6625649650000000,1,0],[6625649650000000,1,1],[6625649650000000,1,2],[6625649650000000,1,3],[6625649650000000,1,4],[6625649650000000,1,5],[6625649650000000,1,6],[6625649650000000,1,7]]⟩
def wire : List Int := (([8,6,-10423711346981,27,0,0,0,997124311617,-5547112930080,0,1,1,0,1063766716871,-5547112930080,1,0,-66642405254,2,1,1,4637954754,0,1,0,992486356863,3,2,1,71280360008,0,2,2,-133284810508,1,1984972713726,5,2,1,1920318003368,-5547112930080,1,1,-1713102572994,7,3,1,927831646505] ++ ([0,2,5,2977459070589,3,-2569653859491,9,2,1,1063104151906,-5547112930080,1,1,1325129930,11,3,1,70617795043,0,2,9,2977459070589,3,1987694895,13,3,1,1919655438403,-5547112930080,2,9,-2569653859491,5,1987694895,15,4,1,927169081540,0,3,13,3969945427452,11,-3426205145988,7,2650259860,23,4] ++ [1,927169081540,0,1,7,2650259860,31,5,1,926506516575,0,2,23,3312824825,15,3312824825,39,4,1,927169081540,0,1,7,4733374761395,47,5,1,926506516575,0,2,39,3312824825,15,4734037326360,55,5,1,926506516575,0,2,39,3312824825,23,3312824825,63,6,1,925843951610])) ++ ([0,3,55,3975389790,47,3975389790,31,3975389790,77,4,1,1918992873438,-5547112930080,1,13,2650259860,79,5,1,926506516575,0,2,77,4962431784315,15,3312824825,95,6,1,925843951610,0,2,79,3975389790,31,3975389790,111,6,1,925843951610,0,2,79,4734699891325,47,3975389790,127,7] ++ ([1,925181386645,0,3,111,4637954755,95,4637954755,63,4637954755,167,5,1,1987694895,0,1,39,8046144788331,175,6,1,1325129930,0,2,167,3975389790,47,8971326174976,183,6,1,1325129930,0,2,167,3975389790,55,8971326174976,191,7,1,662564965,0,3,183,4637954755,175,4637954755] ++ [63,9896507561621,239,7,1,662564965,0,2,175,4637954755,111,6476269706515,255,8,1,0,0,3,239,5300519720,191,5300519720,127,7401451093160])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255],27,255,-10423711346981,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,997124311617,-5547112930080,4848361357792,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,1063766716871,-5547112930080,5974132525163,[(0, -66642405254)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,4637954754,0,3855875000929,[(0, 992486356863)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,71280360008,0,3989159811437,[(2, -133284810508),(1, 1984972713726)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1920318003368,-5547112930080,10393486592979,[(1, -1713102572994)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,927831646505,0,7416027522390,[(5, 2977459070589),(3, -2569653859491)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1063104151906,-5547112930080,6964631187131,[(1, 1325129930)],[9,11,13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,70617795043,0,3987172116542,[(9, 2977459070589),(3, 1987694895)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1919655438403,-5547112930080,11383322689982,[(9, -2569653859491),(5, 1987694895)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,927169081540,0,7413377262530,[(13, 3969945427452),(11, -3426205145988),(7, 2650259860)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,927169081540,0,7413377262530,[(7, 2650259860)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,926506516575,0,7410064437705,[(23, 3312824825),(15, 3312824825)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,927169081540,0,6488858440850,[(7, 4733374761395)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,926506516575,0,6485545616025,[(39, 3312824825),(15, 4734037326360)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,926506516575,0,7410064437705,[(39, 3312824825),(23, 3312824825)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,925843951610,0,7406089047915,[(55, 3975389790),(47, 3975389790),(31, 3975389790)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,1918992873438,-5547112930080,12372496222020,[(13, 2650259860)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,926506516575,0,7410064437705,[(77, 4962431784315),(15, 3312824825)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,925843951610,0,7406089047915,[(79, 3975389790),(31, 3975389790)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,925843951610,0,6481570226235,[(79, 4734699891325),(47, 3975389790)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,925181386645,0,7401451093160,[(111, 4637954755),(95, 4637954755),(63, 4637954755)],[127,255]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨21,1987694895,0,13913864265,[(39, 8046144788331)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1325129930,0,9938474475,[(167, 3975389790),(47, 8971326174976)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1325129930,0,9938474475,[(167, 3975389790),(55, 8971326174976)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,662564965,0,5300519720,[(183, 4637954755),(175, 4637954755),(63, 9896507561621)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,662564965,0,5300519720,[(175, 4637954755),(111, 6476269706515)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 5300519720),(191, 5300519720),(127, 7401451093160)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(26, 156, 91817659863838),(25, 35, 55237229834954),(24, 51, 90471149324629),(23, 9, 9100806442848),(22, 14, 38643436757882),(21, 3, 5903362836421),(20, 70, -572448140512865),(19, 21, -119472802126313),(18, 21, -218818016658548),(17, 10, -100907090154608),(16, 2, -36349076452570),(15, 28, -234481978560854),(14, 6, -50642439612799),(13, 11, -65956440172645),(12, 3, -18235071528572),(11, 11, -117994409689530),(10, 3, -32427245033177),(9, 8, -85603605729428),(8, 2, -36354376972290),(7, 3, -25577485001061),(6, 1, -16036141552385),(5, 3, -32435195812757),(4, 1, -17750569255309),(3, 2, -18069890839135),(2, 1, -9431224990118),(1, 1, -16037466682315),(0, 1, -15970824277061)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,107,[]⟩]
def batchB001 : List Choice := [⟨3,59,[]⟩]
def batchB002 : List Choice := [⟨5,40,[]⟩,⟨7,20,[]⟩]
def batchB004 : List Choice := [⟨9,61,[]⟩,⟨11,18,[]⟩]
def batchB006 : List Choice := [⟨13,20,[]⟩,⟨15,10,[]⟩,⟨23,8,[5]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R05742

namespace NOTTKernel.R05742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05742

namespace NOTTKernel.R05742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05742

namespace NOTTKernel.R05742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05742

namespace NOTTKernel.R05742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 21, 89432228667109947701853137417436107808829929686492427889317702737622821890310011418277658413312063273030430816325968642177550808351408282749238606286121799872406645213363442965843079268706608353774865361518375753594026362896955930962378641383543943442303082680665502502813566992601696276557302903143823653281349294537850421356196501206478320438121038611280247380534016322174072354600706588741807364491971049068631938330964802624718481583708452644399146508080637164386099124049794068856254237104584696362191457763991190520839070984381226085984230973412053009820985745288396576458520419220339374794366107698778032938340477326002475251754547825397473473332621566158527395141371483528147406608697810631915438494609493286998296750750605254682)] 15 2901405520376326484605738615608367840477843560450)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 21, 89432228667109947701853137417436107808829929686492427889317702737622821890310011418277658413312063273030430816325968642177550808351408282749238606286121799872406645213363442965843079268706608353774865361518375753594026362896955930962378641383543943442303082680665502502813566992601696276557302903143823653281349294537850421356196501206478320438121038611280247380534016322174072354600706588741807364491971049068631938330964802624718481583708452644399146508080637164386099124049794068856254237104584696362191457763991190520839070984381226085984230973412053009820985745288396576458520419220339374794366107698778032938340477326002475251754547825397473473332621566158527395141371483528147406608697810631915438494609493286998296750750605254682)] 9 39321377105668108462338422815)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 107 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 11 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05742

namespace NOTTKernel.R05742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05742

namespace NOTTKernel.R05742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05742

namespace NOTTKernel.R05742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05742

namespace NOTTKernel.R05742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05742

namespace NOTTKernel.R05742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05742

namespace NOTTKernel.R05742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB006)))
end NOTTKernel.R05742

namespace NOTTKernel.R05742
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,39],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05742
