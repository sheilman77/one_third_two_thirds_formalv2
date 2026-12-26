import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005041416319,[],[[172857985629700000,3,3,4,3],[41357100718510000,7,4,5],[29347933572400000000,1,7],[1201546891651000000000,5,5,7],[6301770400000000,1,0],[6301770400000000,1,1],[6301770400000000,1,2],[6301770400000000,1,3],[6301770400000000,1,4],[6301770400000000,1,5],[6301770400000000,1,6]]⟩
def wire : List Int := (([8,2,-25352157401335,24,0,0,0,2939204596518,0,0,1,1,0,3099332346114,0,1,0,-160127749596,2,1,1,2938574419478,0,1,0,630177040,3,2,1,5328179799084,0,2,2,-4779210759212,1,-4457694905940,5,2,1,3098702169074,0,1,1,1260354080,7,3,1,5327549622044] ++ [0,2,5,-6686542358910,3,1890531120,9,2,1,1209364386142,0,1,1,3779935919944,11,3,1,3438211839112,0,2,9,-6686542358910,3,5669903879916,13,3,1,1208734209102,0,2,9,1890531120,5,5669903879916,15,4,1,3437581662072,0,3,13,-8915389811880,11,2520708160,7,7559871839888,23,4]) ++ ([1,1891858491092,0,1,7,13742764523808,31,5,1,1890531120,0,2,23,9449839799860,15,17178455654760,35,3,1,7060165910593,0,1,3,-5195958334527,39,4,1,7059535733553,0,2,35,2520708160,7,-6927944446036,43,4,1,5170197950621,0,2,35,7559871839888,11,-6927944446036,47,5,1,5169567773581] ++ ([0,3,43,3150885200,39,9449839799860,15,-8659930557545,55,5,1,3623844602601,0,2,39,17178455654760,23,-8659930557545,63,6,1,1733876642629,0,3,55,11339807759832,47,20614146785712,31,-10391916669054,87,5,1,1891228314052,0,1,23,3150885200,95,6,1,1260354080,0,2,87,11339807759832,31,3781062240] ++ [119,6,1,3623214425561,0,2,87,-10391916669054,55,3781062240,127,7,1,1733246465589,0,3,119,13229775719804,95,-12123902780563,63,4411239280,247,7,1,1889967959972,0,1,119,12132725259123,255,8,1,0,0,2,247,15119743679776,127,13865971724712])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,247,255],24,255,-25352157401335,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2939204596518,0,13630614550737,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,247,255]⟩] [⟨1,3099332346114,0,13790742300333,[(0, -160127749596)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend [⟨2,2938574419478,0,19817519490013,[(0, 630177040)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend [⟨3,5328179799084,0,24596730249225,[(2, -4779210759212),(1, -4457694905940)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3098702169074,0,15678819729185,[(1, 1260354080)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5327549622044,0,24938454330057,[(5, -6686542358910),(3, 1890531120)],[7,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1209364386142,0,10010806380389,[(1, 3779935919944)],[9,11,13,15,31,43,47,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3438211839112,0,18926826369309,[(9, -6686542358910),(3, 5669903879916)],[11,15,31,43,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1208734209102,0,10008915849269,[(9, 1890531120),(5, 5669903879916)],[13,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3437581662072,0,18924305661149,[(13, -8915389811880),(11, 2520708160),(7, 7559871839888)],[15,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1891858491092,0,11195689806249,[(7, 13742764523808)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,1890531120,0,1745850006389,[(23, 9449839799860),(15, 17178455654760)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,7060165910593,0,42047552474792,[(3, -5195958334527)],[35,39,43,47,55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,7059535733553,0,42388646378584,[(35, 2520708160),(7, -6927944446036)],[39,47,55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,5170197950621,0,34487680634904,[(35, 7559871839888),(11, -6927944446036)],[43,47,63,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,5169567773581,0,34484529749704,[(43, 3150885200),(39, 9449839799860),(15, -8659930557545)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3623844602601,0,25210190723824,[(39, 17178455654760),(23, -8659930557545)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1733876642629,0,13870382963992,[(55, 11339807759832),(47, 20614146785712),(31, -10391916669054)],[63,127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1891228314052,0,13081876703981,[(23, 3150885200)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1260354080,0,1742068944149,[(87, 11339807759832),(31, 3781062240)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,3623214425561,0,27095747444516,[(87, -10391916669054),(55, 3781062240)],[119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,1733246465589,0,13865971724712,[(119, 13229775719804),(95, -12123902780563),(63, 4411239280)],[127,255]⟩] (List.replicate 119 (default : Site)))) (HAppend.hAppend [⟨22,1889967959972,0,15119743679776,[(119, 12132725259123)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(247, 15119743679776),(127, 13865971724712)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,247]⟩
def initial : Sparse.Cells := [(23, 73, 29262807320677),(22, 11, -123461936292193),(21, 62, -873282683796810),(20, 11, -256921914142546),(19, 14, -108474276468314),(18, 3, -51056757906875),(17, 37, -483842603029272),(16, 8, -174719654726429),(15, 18, -565106435639146),(14, 5, -153336526238207),(13, 5, -183565930765119),(12, 2, -70492634709432),(11, 11, -91478533525575),(10, 3, -51066210562475),(9, 8, -206189487600760),(8, 2, -41571579616802),(7, 3, -77179801870443),(6, 1, -21732349230987),(5, 3, -92294504133899),(4, 1, -25511024796851),(3, 2, -60100718040378),(2, 1, -25351527224295),(1, 1, -25512285150931),(0, 1, -25352157401335)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,22,[]⟩,⟨3,21,[]⟩,⟨5,41,[]⟩]
def batchB003 : List Choice := [⟨7,23,[]⟩,⟨9,57,[]⟩,⟨11,13,[]⟩]
def batchB006 : List Choice := [⟨13,24,[]⟩,⟨15,8,[]⟩,⟨23,14,[]⟩,⟨31,6,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R04930

namespace NOTTKernel.R04930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04930

namespace NOTTKernel.R04930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04930

namespace NOTTKernel.R04930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04930

namespace NOTTKernel.R04930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04930

namespace NOTTKernel.R04930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04930

namespace NOTTKernel.R04930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04930

namespace NOTTKernel.R04930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB006))
end NOTTKernel.R04930

namespace NOTTKernel.R04930
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04930
