import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,13,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028791984384,[],[[189408314104600000,4,3,4],[39374563845080000,7,4,5],[2346030879860000000,1,6],[24176912939190000000,1,7],[1523364088637000000000,5,5,7],[35989980480000000,1,0],[35989980480000000,1,1],[35989980480000000,1,2],[35989980480000000,1,3],[35989980480000000,1,4],[35989980480000000,1,5]]⟩
def wire : List Int := (([8,2,-22647446591702,31,0,0,0,2673888370190,0,0,1,1,0,2808178624811,0,1,0,-134290254621,2,1,1,2670289372142,0,1,0,3598998048,3,2,1,5306598499770,0,2,2,-5272618255256,1,-4996839749918,5,2,1,2804579626763,0,1,1,7197996096,7,3,1,5440888754391] ++ ([0,2,5,-7908927382884,3,-402870763863,9,2,1,772607233049,0,1,1,4071142783524,11,3,1,3271027108008,0,2,9,-7495259624877,3,6106714175286,13,3,1,769008235001,0,2,9,10796994144,5,6106714175286,15,4,1,3405317362629,0,3,13,-10545236510512,11,-537161018484,7,8142285567048,23,4] ++ [1,2277372475844,0,1,7,12654065114188,31,5,1,241801084082,0,2,23,10177856958810,15,15817581392735,35,3,1,6193727708956,0,1,3,-2661387627558,39,4,1,6328017963577,0,2,35,-537161018484,7,-3548516836744,43,4,1,4158156317194,0,2,35,8142285567048,11,-3548516836744,47,5,1,4292446571815])) ++ (([0,3,43,-671451273105,39,10177856958810,15,-4435646045930,55,5,1,3164501685030,0,2,39,15817581392735,23,-4435646045930,63,6,1,1128930293268,0,3,55,12213428350572,47,18981097671282,31,-5322775255116,77,4,1,534405147015,0,1,13,938412351944,79,5,1,3170714274643,0,2,77,-13181545638140,15,1173015439930] ++ [95,6,1,7197996096,0,2,79,18981097671282,31,1407618527916,111,6,1,4057843483829,0,2,79,-5322775255116,47,1407618527916,127,7,1,894327205282,0,3,111,22144613949829,95,-6209904464302,63,1642221615902,163,4,1,5299400503674,0,1,35,3577308821128,167,5,1,5433690758295,0,2,163,-671451273105]) ++ ([39,4471636026410,171,5,1,3263829111912,0,2,163,10177856958810,43,4471636026410,175,6,1,3398119366533,0,3,171,-805741527726,167,12213428350572,47,5365963231692,183,6,1,2270174479748,0,2,167,18981097671282,55,5365963231692,191,7,1,234603087986,0,3,183,14248999742334,175,22144613949829,63,6260290436974,239,7] ++ [1,3163516278547,0,2,175,1642221615902,111,6260290436974,255,8,1,0,0,3,239,25308130228376,191,1876824703888,127,7154617642256])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,163,167,171,175,183,191,239,255],31,255,-22647446591702,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2673888370190,0,11572326111140,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,163,167,171,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,2808178624811,0,11706616365761,[(0, -134290254621)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,163,167,171,175,183,191,239,255]⟩] [⟨2,2670289372142,0,18466848000151,[(0, 3598998048)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5306598499770,0,23739466255407,[(2, -5272618255256),(1, -4996839749918)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2804579626763,0,13731390763379,[(1, 7197996096)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5440888754391,0,25184253778868,[(5, -7908927382884),(3, -402870763863)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,772607233049,0,7635473582237,[(1, 4071142783524)],[9,11,13,15,31,43,47,63,77,79,95,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3271027108008,0,17632752080121,[(9, -7495259624877),(3, 6106714175286)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,769008235001,0,7624676588093,[(9, 10796994144),(5, 6106714175286)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3405317362629,0,18169913098605,[(13, -10545236510512),(11, -537161018484),(7, 8142285567048)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2277372475844,0,12530188664680,[(7, 12654065114188)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,241801084082,0,2352331705870,[(23, 10177856958810),(15, 15817581392735)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6193727708956,0,34589047106087,[(3, -2661387627558)],[35,39,43,47,55,63,111,127,163,167,171,175,183,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,6328017963577,0,36168124884169,[(35, -537161018484),(7, -3548516836744)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,4158156317194,0,26446761539039,[(35, 8142285567048),(11, -3548516836744)],[43,47,63,111,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,4292446571815,0,27118212812144,[(43, -671451273105),(39, 10177856958810),(15, -4435646045930)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,3164501685030,0,20350543491434,[(39, 15817581392735),(23, -4435646045930)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1128930293268,0,8137115140862,[(55, 12213428350572),(47, 18981097671282),(31, -5322775255116)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,534405147015,0,6744265211096,[(13, 938412351944)],[77,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,3170714274643,0,19925810849236,[(77, -13181545638140),(15, 1173015439930)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,7197996096,0,944713177954,[(79, 18981097671282),(31, 1407618527916)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4057843483829,0,29299231592085,[(79, -5322775255116),(47, 1407618527916)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,894327205282,0,7154617642256,[(111, 22144613949829),(95, -6209904464302),(63, 1642221615902)],[127,255]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5299400503674,0,33393554084801,[(35, 3577308821128)],[163,167,171,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,5433690758295,0,35106922117504,[(163, -671451273105),(39, 4471636026410)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,3263829111912,0,23215697125991,[(163, 10177856958810),(43, 4471636026410)],[171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,3398119366533,0,24021438653717,[(171, -805741527726),(167, 12213428350572),(47, 5365963231692)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2270174479748,0,16125824446222,[(167, 18981097671282),(55, 5365963231692)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,234603087986,0,1876824703888,[(183, 14248999742334),(175, 22144613949829),(63, 6260290436974)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨29,3163516278547,0,25308130228376,[(175, 1642221615902),(111, 6260290436974)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 25308130228376),(191, 1876824703888),(127, 7154617642256)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,163,167,171,175,183,191,239]⟩
def initial : Sparse.Cells := [(30, 230, 630994809635630),(29, 60, -1120491455586900),(28, 84, 68991390892918),(27, 15, -160337499864110),(26, 32, -616000072220446),(25, 7, -136215570866999),(24, 7, -192769862925626),(23, 2, -53863200058011),(22, 86, -608943331733556),(21, 28, -732330607310590),(20, 21, -118351695336108),(19, 10, -240984203903719),(18, 2, -33490797039708),(17, 37, -308664425720102),(16, 8, -143363026490994),(15, 18, -463455784358199),(14, 5, -125066264858658),(13, 5, -159921940453455),(12, 2, -61017817700267),(11, 11, -82662271952285),(10, 3, -49222054863424),(9, 8, -190514439107171),(8, 2, -35367621743596),(7, 3, -69687467782255),(6, 1, -18710594062799),(5, 3, -87184250205988),(4, 1, -22774538850227),(3, 2, -55695042445151),(2, 1, -22643847593654),(1, 1, -22781736846323),(0, 1, -22647446591702)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,14,[]⟩,⟨3,13,[]⟩,⟨5,23,[]⟩,⟨7,11,[]⟩]
def batchB004 : List Choice := [⟨9,47,[]⟩,⟨11,7,[]⟩,⟨13,23,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,11,[]⟩,⟨31,12,[7,8]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,6,[]⟩,⟨79,2,[]⟩,⟨95,6,[1,2]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB008))⟩
end NOTTKernel.R04363

namespace NOTTKernel.R04363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04363

namespace NOTTKernel.R04363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04363

namespace NOTTKernel.R04363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04363

namespace NOTTKernel.R04363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04363

namespace NOTTKernel.R04363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04363

namespace NOTTKernel.R04363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04363

namespace NOTTKernel.R04363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB008))
end NOTTKernel.R04363

namespace NOTTKernel.R04363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,13,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04363
