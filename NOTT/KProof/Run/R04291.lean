import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,11,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026102604184,[],[[137037940273300000,3,3,4,3],[43148102986340000,7,4,5],[26938071401520000000,1,7],[1624265984004000000000,5,5,7],[32628255230000000,1,0],[32628255230000000,1,1],[32628255230000000,1,2],[32628255230000000,1,3],[32628255230000000,1,4],[32628255230000000,1,5],[32628255230000000,1,6]]⟩
def wire : List Int := (([8,2,-23293817460235,33,0,0,0,2716646918811,0,0,1,1,0,2840829377743,0,1,0,-124182458932,2,1,1,2713384093288,0,1,0,3262825523,3,2,1,5534278635950,0,2,2,-5641789085324,1,-5386898516414,5,2,1,2837566552220,0,1,1,6525651046,7,3,1,5531015810427] ++ ([0,2,5,-8080347774621,3,9788476569,9,2,1,1339741865033,0,1,1,3002175025420,11,3,1,4033191123240,0,2,9,-8080347774621,3,4503262538130,13,3,1,1336479039510,0,2,9,9788476569,5,4503262538130,15,4,1,4029928297717,0,3,13,-10773797032828,11,13051302092,7,6004350050840,23,4] ++ [1,1510875989278,0,1,7,16080559284596,31,5,1,9788476568,0,2,23,7505437563550,15,20100699105745,35,3,1,6597294141053,0,1,3,-3189046515309,39,4,1,6594031315530,0,2,35,13051302092,7,-4252062020412,43,4,1,5096206628343,0,2,35,6004350050840,11,-4252062020412,47,5,1,5092943802820])) ++ (([0,3,43,16314127615,39,7505437563550,15,-5315077525515,55,5,1,2573891494381,0,2,39,20100699105745,23,-5315077525515,63,6,1,1072803981671,0,3,55,9006525076260,47,24120838926894,31,-6378093030618,75,4,1,4029928297717,0,1,11,13051302092,79,5,1,4026665472194,0,2,75,16314127615,15,16314127615] ++ [95,6,1,6525651045,0,2,79,24120838926894,31,19576953138,107,5,1,5092943802820,0,2,75,-5315077525515,43,16314127615,111,6,1,5089680977297,0,3,107,19576953138,79,-6378093030618,47,19576953138,127,7,1,1069541156148,0,3,111,28140978748043,95,-7441108535721,63,22839778661,163,4,1,5527752984905]) ++ ([0,1,35,4278164624592,167,5,1,5524490159382,0,2,163,16314127615,39,5347705780740,171,5,1,4026665472195,0,2,163,7505437563550,43,5347705780740,175,6,1,4023402646672,0,3,171,19576953138,167,9006525076260,47,6417246936888,183,6,1,1504350338233,0,2,167,24120838926894,55,6417246936888,191,7] ++ [1,3262825523,0,3,183,10507612588970,175,28140978748043,63,7486788093036,235,6,1,4023402646672,0,2,171,19576953138,107,6417246936888,239,7,1,4020139821149,0,3,235,22839778661,175,22839778661,111,7486788093036,255,8,1,0,0,3,239,32161118569192,191,26102604184,127,8556329249184])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255],33,255,-23293817460235,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2716646918811,0,13349480782575,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩] (HAppend.hAppend [⟨1,2840829377743,0,13473663241507,[(0, -124182458932)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩] [⟨2,2713384093288,0,19088793905992,[(0, 3262825523)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5534278635950,0,24730582991316,[(2, -5641789085324),(1, -5386898516414)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2837566552220,0,14964962277648,[(1, 6525651046)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5531015810427,0,24720794514747,[(5, -8080347774621),(3, 9788476569)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1339741865033,0,10471488216087,[(1, 3002175025420)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4033191123240,0,21248548074438,[(9, -8080347774621),(3, 4503262538130)],[11,15,31,43,47,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1336479039510,0,10461699739518,[(9, 9788476569),(5, 4503262538130)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4029928297717,0,21235496772346,[(13, -10773797032828),(11, 13051302092),(7, 6004350050840)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1510875989278,0,8640235230151,[(7, 16080559284596)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,9788476568,0,1134797666601,[(23, 7505437563550),(15, 20100699105745)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,6597294141053,0,36633166181317,[(3, -3189046515309)],[35,39,43,47,55,63,107,111,127,163,167,171,175,183,191,235,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6594031315530,0,36620114879225,[(35, 13051302092),(7, -4252062020412)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,5096206628343,0,31650043751729,[(35, 6004350050840),(11, -4252062020412)],[43,47,63,107,111,127,171,175,191,235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,5092943802820,0,31633729624114,[(43, 16314127615),(39, 7505437563550),(15, -5315077525515)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2573891494381,0,16519415773480,[(39, 20100699105745),(23, -5315077525515)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1072803981671,0,7512890697220,[(55, 9006525076260),(47, 24120838926894),(31, -6378093030618)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨18,4029928297717,0,25252373767972,[(11, 13051302092)],[75,79,95,107,111,127,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,4026665472194,0,25236059640357,[(75, 16314127615),(15, 16314127615)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,6525651045,0,1115220713463,[(79, 24120838926894),(31, 19576953138)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,5092943802820,0,36716884950365,[(75, -5315077525515),(43, 16314127615)],[107,111,127,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,5089680977297,0,36697307997227,[(107, 19576953138),(79, -6378093030618),(47, 19576953138)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,1069541156148,0,8556329249184,[(111, 28140978748043),(95, -7441108535721),(63, 22839778661)],[127,255]⟩]) (HAppend.hAppend (List.replicate 35 (default : Site)) [⟨24,5527752984905,0,34670868247663,[(35, 4278164624592)],[163,167,171,175,183,191,235,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,5524490159382,0,34654554120048,[(163, 16314127615),(39, 5347705780740)],[167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,4026665472195,0,28186658305365,[(163, 7505437563550),(43, 5347705780740)],[171,175,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,4023402646672,0,28167081352227,[(171, 19576953138),(167, 9006525076260),(47, 6417246936888)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1504350338233,0,10533715193154,[(167, 24120838926894),(55, 6417246936888)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,3262825523,0,26102604184,[(183, 10507612588970),(175, 28140978748043),(63, 7486788093036)],[191,255]⟩]) (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨30,4023402646672,0,32183958347853,[(171, 19576953138),(107, 6417246936888)],[235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨31,4020139821149,0,32161118569192,[(235, 22839778661),(175, 22839778661),(111, 7486788093036)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,0,0,0,[(239, 32161118569192),(191, 26102604184),(127, 8556329249184)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239]⟩
def initial : Sparse.Cells := [(32, 264, 1325842155989832),(31, 84, -1869180100831251),(30, 15, -339565407306132),(29, 84, 268071320079831),(28, 15, -97123359011028),(27, 32, -694351402073920),(26, 7, -155899312799767),(25, 7, -194842754666629),(24, 2, -55559005937051),(23, 96, -598183249743996),(22, 37, -1113347920490598),(21, 8, -235141108673435),(20, 22, -87601639906105),(19, 11, -286254295584659),(18, 3, -77187735841449),(17, 37, -275590587049479),(16, 8, -122464452327761),(15, 18, -522302493677294),(14, 5, -142089710893516),(13, 5, -166054905888508),(12, 2, -64115335186235),(11, 11, -66891919001798),(10, 3, -40967809391433),(9, 8, -209246015146975),(8, 2, -39314248147169),(7, 3, -77226889747725),(6, 1, -20415824893747),(5, 3, -89209487245221),(4, 1, -23411474268121),(3, 2, -57737242155617),(2, 1, -23290554634712),(1, 1, -23417999919167),(0, 1, -23293817460235)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,15,[]⟩,⟨7,11,[]⟩,⟨9,17,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,13,[]⟩,⟨31,11,[1,2]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04291

namespace NOTTKernel.R04291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04291

namespace NOTTKernel.R04291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04291

namespace NOTTKernel.R04291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04291

namespace NOTTKernel.R04291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04291

namespace NOTTKernel.R04291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04291

namespace NOTTKernel.R04291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04291

namespace NOTTKernel.R04291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,11,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04291
