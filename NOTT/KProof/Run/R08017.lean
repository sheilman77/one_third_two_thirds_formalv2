import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,63,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060032205152,[],[[22781561676050000,7,7,8],[1088737532957800000,26,6,5000,37427],[113907808380250000000,26,8,20,177],[66702450170000000,1,0],[66702450170000000,1,1],[66702450170000000,1,2],[66702450170000000,1,3],[66702450170000000,1,4],[66702450170000000,1,5],[66702450170000000,1,6],[66702450170000000,1,7],[66702450170000000,1,8]]⟩
def wire : List Int := (([9,1,-59583618977488,18,0,0,0,7781876037546,0,0,1,1,1,7775205792529,0,1,0,6670245017,2,1,1,7775205792529,0,1,0,6670245017,3,2,1,7768535547512,0,2,2,13340490034,1,13340490034,5,2,1,7768535547512,0,1,1,13340490034,7,3,1,7761865302495] ++ [0,2,5,20010735051,3,20010735051,15,4,1,8321430772937,0,1,7,-2238261881768,31,5,1,8314760527920,0,1,15,33351225085,63,6,1,8308090282903,0,1,31,40021470102,127,7,1,2857732373097,0,1,63,38152505368642,191,7,1,5457028154823,0,1,63,19957434896560,255,8]) ++ ([1,6670245017,0,2,191,43602863278448,127,22808497024640,271,5,1,8314760527920,0,1,15,33351225085,287,6,1,8308090282903,0,2,271,40021470102,31,40021470102,319,7,1,8301420037886,0,2,287,46691715119,63,46691715119,383,8,1,2851062128080,0,2,319,43602863278448,127,53361960136,447,8] ++ [1,5450357909806,0,2,319,22808497024640,191,53361960136,511,9,1,0,0,3,447,49053221188254,383,25659559152720,255,60032205153]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,191,255,271,287,319,383,447,511],18,511,-59583618977488,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,7781876037546,0,58896166881956,[],[0,1,2,3,5,7,15,31,63,127,191,255,271,287,319,383,447,511]⟩] [⟨1,7775205792529,0,58889496636939,[(0, 6670245017)],[1,3,5,7,15,31,63,127,191,255,271,287,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,7775205792529,0,58889496636939,[(0, 6670245017)],[2,3,7,15,31,63,127,191,255,271,287,319,383,447,511]⟩] [⟨3,7768535547512,0,58876156146905,[(2, 13340490034),(1, 13340490034)],[3,7,15,31,63,127,191,255,271,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7768535547512,0,58876156146905,[(1, 13340490034)],[5,7,15,31,63,127,191,255,271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,7761865302495,0,58856145411854,[(5, 20010735051),(3, 20010735051)],[7,15,31,63,127,191,255,271,287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,8321430772937,0,61094407293622,[(7, -2238261881768)],[15,31,63,127,191,255,271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,8314760527920,0,61061056068537,[(15, 33351225085)],[31,63,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,8308090282903,0,61021034598435,[(31, 40021470102)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨9,2857732373097,0,22868529229793,[(63, 38152505368642)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨10,5457028154823,0,43662895483601,[(63, 19957434896560)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,6670245017,0,60032205153,[(191, 43602863278448),(127, 22808497024640)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,8314760527920,0,69349135616389,[(15, 33351225085)],[271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,8308090282903,0,69309114146287,[(271, 40021470102),(31, 40021470102)],[287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,8301420037886,0,69262422431168,[(287, 46691715119),(63, 46691715119)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,2851062128080,0,25659559152720,[(319, 43602863278448),(127, 53361960136)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,5450357909806,0,49053221188254,[(319, 22808497024640),(191, 53361960136)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 49053221188254),(383, 25659559152720),(255, 60032205153)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,191,255,271,287,319,383,447]⟩
def initial : Sparse.Cells := [(17, 30, 192415544364822),(16, 12, -474772751099685),(15, 12, -233038243399167),(14, 9, -554956154809632),(13, 6, -370250920163802),(12, 3, -185245524492207),(11, 6, 3312981541068),(10, 3, -125253155392221),(9, 3, -70667943975975),(8, 3, -185125460081901),(7, 3, -185245524492207),(6, 3, -185345578167462),(5, 3, -178630792522158),(4, 1, -59563608242437),(3, 2, -119127216484874),(2, 1, -59576948732471),(1, 1, -59576948732471),(0, 1, -59583618977488)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08017

namespace NOTTKernel.R08017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08017

namespace NOTTKernel.R08017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08017

namespace NOTTKernel.R08017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08017

namespace NOTTKernel.R08017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08017

namespace NOTTKernel.R08017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08017

namespace NOTTKernel.R08017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,63,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08017
