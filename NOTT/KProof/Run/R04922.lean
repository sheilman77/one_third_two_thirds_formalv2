import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025362531936,[],[[151781921864600000,3,3,4,3],[42410903906770000,7,4,5],[26113508567150000000,1,7],[1632909850454000000000,5,5,7],[31703164920000000,1,0],[31703164920000000,1,1],[31703164920000000,1,2],[31703164920000000,1,3],[31703164920000000,1,4],[31703164920000000,1,5],[31703164920000000,1,6]]⟩
def wire : List Int := (([8,2,-22478006073050,30,0,0,0,2633543072157,0,0,1,1,0,2771529943000,0,1,0,-137986870843,2,1,1,2630372755665,0,1,0,3170316492,3,2,1,5455392493565,0,2,2,-5650039475800,1,-5367725101130,5,2,1,2768359626508,0,1,1,6340632984,7,3,1,5452222177073] ++ ([0,2,5,-8051587651695,3,9510949476,9,2,1,1109383220528,0,1,1,3324293444944,11,3,1,3793245771093,0,2,9,-8051587651695,3,4986440167416,13,3,1,1106212904036,0,2,9,9510949476,5,4986440167416,15,4,1,3790075454601,0,3,13,-10735450202260,11,12681265968,7,6648586889888,23,4] ++ [1,1671657671948,0,1,7,15122258020500,31,5,1,9510949476,0,2,23,8310733612360,15,18902822525625,35,3,1,6427492866842,0,1,3,-2916301119831,39,4,1,6424322550350,0,2,35,12681265968,7,-3888401493108,43,4,1,4765346144370,0,2,35,6648586889888,11,-3888401493108,47,5,1,4762175827878])) ++ (([0,3,43,15851582460,39,8310733612360,15,-4860501866385,55,5,1,2643758045225,0,2,39,18902822525625,23,-4860501866385,63,6,1,981611322753,0,3,55,9972880334832,47,22683387030750,31,-5832602239662,87,5,1,1668487355456,0,1,23,15851582460,95,6,1,6340632984,0,2,87,9972880334832,31,19021898952] ++ [119,6,1,2640587728733,0,2,87,-5832602239662,55,19021898952,127,7,1,978441006261,0,3,119,11635027057304,95,-6804702612939,63,22192215444,163,4,1,5449051860581,0,1,35,3913764025044,167,5,1,5445881544089,0,2,163,15851582460,39,4892205031305,171,5,1,3786905138109,0,2,163,8310733612360]) ++ ([43,4892205031305,175,6,1,3783734821617,0,3,171,19021898952,167,9972880334832,47,5870646037566,183,6,1,1665317038964,0,2,167,22683387030750,55,5870646037566,191,7,1,3170316492,0,3,183,11635027057304,175,26463951535875,63,6849087043827,247,7,1,1662146722472,0,2,183,22192215444,119,6849087043827,255,8] ++ [1,0,0,3,247,13297173779776,191,25362531936,127,7827528050088])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255],30,255,-22478006073050,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2633543072157,0,12405037183043,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩] (HAppend.hAppend [⟨1,2771529943000,0,12543024053886,[(0, -137986870843)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩] [⟨2,2630372755665,0,18834310442637,[(0, 3170316492)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5455392493565,0,24484349918437,[(2, -5650039475800),(1, -5367725101130)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2768359626508,0,14195659826882,[(1, 6340632984)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5452222177073,0,24474838968961,[(5, -8051587651695),(3, 9510949476)],[7,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1109383220528,0,9218730608942,[(1, 3324293444944)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3793245771093,0,19957351127694,[(9, -8051587651695),(3, 4986440167416)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1106212904036,0,9209219659466,[(9, 9510949476),(5, 4986440167416)],[13,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3790075454601,0,19944669861726,[(13, -10735450202260),(11, 12681265968),(7, 6648586889888)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1671657671948,0,9352580948461,[(7, 15122258020500)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,9510949476,0,1041847336101,[(23, 8310733612360),(15, 18902822525625)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6427492866842,0,35762833702188,[(3, -2916301119831)],[35,39,43,47,55,63,119,127,163,167,171,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6424322550350,0,35750152436220,[(35, 12681265968),(7, -3888401493108)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4765346144370,0,29573688188973,[(35, 6648586889888),(11, -3888401493108)],[43,47,63,127,171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4762175827878,0,29557836606513,[(43, 15851582460),(39, 8310733612360),(15, -4860501866385)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2643758045225,0,16847329910595,[(39, 18902822525625),(23, -4860501866385)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,981611322753,0,6874449575763,[(55, 9972880334832),(47, 22683387030750),(31, -5832602239662)],[63,127,191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,1668487355456,0,10995705771981,[(23, 15851582460)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6340632984,0,1022825437149,[(87, 9972880334832),(31, 19021898952)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,2640587728733,0,19462555107392,[(87, -5832602239662),(55, 19021898952)],[119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,978441006261,0,7827528050088,[(119, 11635027057304),(95, -6804702612939),(63, 22192215444)],[127,255]⟩]) (HAppend.hAppend (List.replicate 35 (default : Site)) [⟨22,5449051860581,0,34359628202450,[(35, 3913764025044)],[163,167,171,175,183,191,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,5445881544089,0,34343776619990,[(163, 15851582460),(39, 4892205031305)],[167,175,183,191,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3786905138109,0,26508335966763,[(163, 8310733612360),(43, 4892205031305)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,3783734821617,0,26489314067811,[(171, 19021898952),(167, 9972880334832),(47, 5870646037566)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1665317038964,0,11660389589240,[(167, 22683387030750),(55, 5870646037566)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3170316492,0,25362531936,[(183, 11635027057304),(175, 26463951535875),(63, 6849087043827)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨28,1662146722472,0,13297173779776,[(183, 22192215444),(119, 6849087043827)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 13297173779776),(191, 25362531936),(127, 7827528050088)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247]⟩
def initial : Sparse.Cells := [(29, 172, 414643290305062),(28, 26, -210779741893016),(27, 84, 265947238069650),(26, 15, -105987189491223),(25, 32, -651150717170164),(24, 7, -146819401395494),(23, 7, -189952787950974),(22, 2, -54113667466955),(21, 62, -473687915933828),(20, 11, -180465393115550),(19, 14, -75060164940782),(18, 3, -41336482532153),(17, 37, -251702930898122),(16, 8, -121783279056027),(15, 18, -489993472136372),(14, 5, -133788226309784),(13, 5, -160331848805464),(12, 2, -61941195517043),(11, 11, -63851564301597),(10, 3, -41384037279533),(9, 8, -198622308064144),(8, 2, -36905400692966),(7, 3, -73479000093193),(6, 1, -19291699498949),(5, 3, -86750811341033),(4, 1, -22609652310909),(3, 2, -56108593277381),(2, 1, -22474835756558),(1, 1, -22615992943893),(0, 1, -22478006073050)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,21,[]⟩,⟨7,15,[]⟩,⟨9,29,[]⟩]
def batchB005 : List Choice := [⟨11,13,[]⟩,⟨13,15,[]⟩,⟨15,8,[]⟩,⟨23,12,[]⟩,⟨31,13,[1,2]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R04922

namespace NOTTKernel.R04922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04922

namespace NOTTKernel.R04922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04922

namespace NOTTKernel.R04922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04922

namespace NOTTKernel.R04922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04922

namespace NOTTKernel.R04922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04922

namespace NOTTKernel.R04922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R04922

namespace NOTTKernel.R04922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04922
