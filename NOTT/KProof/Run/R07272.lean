import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011801931579,[],[[68661502537450000,2,6,7],[42039512398060000,7,7,8],[221140935472250000000,26,8,20,177],[13113257310000000,1,0],[13113257310000000,1,1],[13113257310000000,1,2],[13113257310000000,1,3],[13113257310000000,1,4],[13113257310000000,1,5],[13113257310000000,1,6],[13113257310000000,1,7],[13113257310000000,1,8]]⟩
def wire : List Int := (([9,1,-36903742164671,24,0,0,0,4434620641023,0,0,1,1,1,4433309315292,0,1,0,1311325731,2,1,1,4433309315292,0,1,0,1311325731,3,2,1,4431997989561,0,2,2,2622651462,1,2622651462,5,2,1,4431997989561,0,1,1,2622651462,7,3,1,4430686663830] ++ [0,2,5,3933977193,3,3933977193,11,3,1,4430686663830,0,1,3,3933977193,15,4,1,4429375338099,0,2,11,5245302924,7,5245302924,21,3,1,4430686663830,0,1,5,3933977193,23,4,1,5474267418753,0,2,21,-4174323019692,7,-4174323019692,31,5,1,5472956093022,0,2]) ++ ([23,6556628655,15,-5217903774615,47,5,1,4428064012368,0,1,15,6556628655,63,6,1,5471644767291,0,2,47,-6261484529538,31,7867954386,95,6,1,4098414716542,0,1,31,8247248258880,127,7,1,4097103390811,0,2,95,9179280117,63,9621789635360,191,7,1,1594720171850,0,1,63,27138472168087] ++ ([255,8,1,220178795370,0,2,191,10996331011840,127,31015396763528,279,5,1,5254088623383,0,1,23,1100893976850,287,6,1,5252777297652,0,2,279,7867954386,31,1321072772220,319,7,1,5251465971921,0,2,287,9179280117,63,1541251567590,351,7,1,3878235921172,0,2,287,9621789635360,95,1541251567590] ++ [383,8,1,3876924595441,0,3,351,10490605848,319,10996331011840,127,1761430362960,447,8,1,1374541376480,0,2,319,31015396763528,191,1761430362960,511,9,1,0,0,3,447,12370872388320,383,34892321358969,255,1981609158330])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511],24,511,-36903742164671,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4434620641023,0,33874597694684,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] [⟨1,4433309315292,0,33873286368953,[(0, 1311325731)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4433309315292,0,33873286368953,[(0, 1311325731)],[2,3,7,11,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,4431997989561,0,33870663717491,[(2, 2622651462),(1, 2622651462)],[3,7,11,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4431997989561,0,33870663717491,[(1, 2622651462)],[5,7,15,21,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4430686663830,0,33866729740298,[(5, 3933977193),(3, 3933977193)],[7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4430686663830,0,33866729740298,[(3, 3933977193)],[11,15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4429375338099,0,33861484437374,[(11, 5245302924),(7, 5245302924)],[15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,4430686663830,0,35956513901606,[(5, 3933977193)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5474267418753,0,40130836921298,[(21, -4174323019692),(7, -4174323019692)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5472956093022,0,40124280292643,[(23, 6556628655),(15, -5217903774615)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,4428064012368,0,33854927808719,[(15, 6556628655)],[47,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5471644767291,0,40116412338257,[(47, -6261484529538),(31, 7867954386)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,4098414716542,0,33006185201975,[(31, 8247248258880)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,4097103390811,0,32997005921858,[(95, 9179280117),(63, 9621789635360)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,1594720171850,0,12977940170170,[(63, 27138472168087)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,220178795370,0,1981609158330,[(191, 10996331011840),(127, 31015396763528)],[255,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,5254088623383,0,43403316386351,[(23, 1100893976850)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5252777297652,0,43395448431965,[(279, 7867954386),(31, 1321072772220)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,5251465971921,0,43386269151848,[(287, 9179280117),(63, 1541251567590)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,3878235921172,0,34902811964817,[(287, 9621789635360),(95, 1541251567590)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,3876924595441,0,34892321358969,[(351, 10490605848),(319, 10996331011840),(127, 1761430362960)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,1374541376480,0,12370872388320,[(319, 31015396763528),(191, 1761430362960)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 12370872388320),(383, 34892321358969),(255, 1981609158330)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(23, 150, 358895262889604),(22, 41, -439950507956285),(21, 72, -2194475324256348),(20, 22, -684370774177410),(19, 27, -1091510657739285),(18, 13, -522753312060152),(17, 4, -159877213012508),(16, 37, -99451349522861),(15, 14, -210515587913696),(14, 23, -756238521336069),(13, 9, -300571991485248),(12, 14, -590454198266914),(11, 5, -184420361393530),(10, 9, -374797225815168),(9, 4, -164280788919908),(8, 1, -36895874210285),(7, 5, -184453144536805),(6, 2, -73791748420570),(5, 3, -110687622630855),(4, 1, -36899808187478),(3, 2, -73799616374956),(2, 1, -36902430838940),(1, 1, -36902430838940),(0, 1, -36903742164671)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,4,[2,3]⟩,⟨255,3,[1,2]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07272

namespace NOTTKernel.R07272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07272

namespace NOTTKernel.R07272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07272

namespace NOTTKernel.R07272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07272

namespace NOTTKernel.R07272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07272

namespace NOTTKernel.R07272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07272

namespace NOTTKernel.R07272
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07272
