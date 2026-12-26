import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,87],5)
def packet : Insertion.Rows.Replay.Packet := ⟨942480000000000,9425631096883275120,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,3,14,9,51,3,17,12,80],[[64083832991595648000000,0,3,4],[184071385272835368000000,0,4,5],[304559384998436568000000,0,5,6],[1660073388712200000000,4,3,4],[2756544550473621600000000,1,7],[360550266554642472000000,23],[1038871105272000000000,1,0],[1038871105272000000000,1,1],[1038871105272000000000,1,2],[1038871105272000000000,1,3],[1038871105272000000000,1,4],[1038871105272000000000,1,5],[1038871105272000000000,1,6],[1,33,11,0,10816507996639274160000000000],[1,34,11,1,3605502665546424720000000000],[1,33,13,1,14422010662185698880000000000],[1,34,13,0,7211005331092849440000000000],[1,33,15,1,3605502665546424720000000000],[1,34,15,0,450687833193303090000000000],[1,33,31,1,3605502665546424720000000000],[1,34,31,0,327772969595129520000000000],[1,33,47,1,3605502665546424720000000000],[1,34,47,0,327772969595129520000000000],[1,33,63,1,7211005331092849440000000000],[1,34,63,0,257535904681887480000000000],[1,33,95,1,3605502665546424720000000000],[1,34,95,0,257535904681887480000000000],[1,33,127,1,10816507996639274160000000000],[1,34,127,0,212088392090966160000000000],[1,33,223,1,3605502665546424720000000000],[1,34,223,0,212088392090966160000000000],[1,33,255,1,14422010662185698880000000000],[1,34,255,0,180275133277321236000000000]]⟩
def wire : List Int := (([8,5,-4696059557410,24,0,0,0,293249368495,0,0,1,1,0,294421431899,0,1,0,-1172063404,2,1,0,293139141105,0,1,0,110227390,3,2,0,294311204509,0,2,2,-2344126808,1,220454780,5,2,1,294311204509,0,1,1,220454780,7,3,1,295483267913] ++ [0,2,5,-3516190212,3,-3516190212,9,2,1,275415029191,0,1,1,38012805416,11,3,1,275304801801,-3825548197889,2,9,330682170,3,57019208124,13,3,1,275304801801,7651096395778,2,9,330682170,5,57019208124,15,4,1,276476865205,478193524736,3,13,-4688253616,11,-4688253616,7,76025610832,23,4]) ++ ([1,311704634255,0,1,7,615063530808,31,5,1,292698231547,347777108899,2,23,95032013540,15,-81106831710,39,4,1,295373040523,0,1,7,1953494399001,47,5,1,276366637815,347777108899,2,39,95032013540,15,1953604626391,55,5,1,311594406865,0,2,39,598842164466,23,551136950,63,6,1,292588004157] ++ ([273253442706,3,55,114038416248,47,-97328198052,31,661364340,87,5,1,311594406865,0,1,23,3232019019541,95,6,1,292588004157,273253442706,2,87,114038416248,31,3232129246931,119,6,1,311484179475,0,2,87,661364340,55,661364340,127,7,1,292477776767,225032246934,3,119,133044818956,95,771591730,63,771591730] ++ [215,6,1,19116630098,0,1,87,1754866660602,223,7,1,110227390,225032246934,2,215,133044818956,95,2047344437369,247,7,1,19006402708,0,2,215,771591730,119,2047344437369,255,8,1,0,191277409894,3,247,152051221664,223,881819120,127,2339822214136])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255],24,255,-4696059557410,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,293249368495,0,2292631509062,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] [⟨1,294421431899,0,2293803572466,[(0, -1172063404)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,293139141105,0,2310135166196,[(0, 110227390)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨3,294311204509,0,2312479293004,[(2, -2344126808),(1, 220454780)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,294311204509,0,2312479293004,[(1, 220454780)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,295483267913,0,2336173949328,[(5, -3516190212),(3, -3516190212)],[7,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,275415029191,0,2255790767050,[(1, 38012805416)],[9,11,13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,275304801801,-3825548197889,2255460084880,[(9, 330682170),(3, 57019208124)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,275304801801,7651096395778,2255460084880,[(9, 330682170),(5, 57019208124)],[13,15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,276476865205,478193524736,2260148338496,[(13, -4688253616),(11, -4688253616),(7, 76025610832)],[15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,311704634255,0,2200608160323,[(7, 615063530808)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,292698231547,347777108899,2341255170206,[(23, 95032013540),(15, -81106831710)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,295373040523,0,2338297621354,[(7, 1953494399001)],[39,47,55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,276366637815,347777108899,2243265607814,[(39, 95032013540),(15, 1953604626391)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,311594406865,0,2200057023373,[(39, 598842164466),(23, 551136950)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,292588004157,273253442706,2340593805866,[(55, 114038416248),(47, -97328198052),(31, 661364340)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,311594406865,0,1888793298678,[(23, 3232019019541)],[87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,292588004157,273253442706,2048226256489,[(87, 114038416248),(31, 3232129246931)],[95,127,223,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,311484179475,0,2199395659033,[(87, 661364340),(55, 661364340)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,292477776767,225032246934,2339822214136,[(119, 133044818956),(95, 771591730),(63, 771591730)],[127,255]⟩] (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨20,19116630098,0,133926638076,[(87, 1754866660602)],[215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,110227390,225032246934,881819120,[(215, 133044818956),(95, 2047344437369)],[223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨22,19006402708,0,152051221664,[(215, 771591730),(119, 2047344437369)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,191277409894,0,[(247, 152051221664),(223, 881819120),(127, 2339822214136)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(23, 80, 16928863107885),(22, 12, -126141469982),(21, 17, 19165712701469),(20, 3, 2702983273321),(19, 51, -123281246629554),(18, 9, -21257539454814),(17, 14, -12599227151880),(16, 3, -2561616708485),(15, 28, -90654290246106),(14, 6, -18701875025389),(13, 11, -25640163138988),(12, 3, -8242381162529),(11, 11, -45933147408375),(10, 3, -12257673767108),(9, 8, -33311715028208),(8, 2, 6003312700418),(7, 3, -25416798933509),(6, 1, -4659218815398),(5, 3, -14102864359532),(4, 1, -4697011166034),(3, 2, -9395304622862),(2, 1, -4695949330020),(1, 1, -4697231620814),(0, 1, -4696059557410)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,28,[]⟩,⟨7,26,[]⟩,⟨9,37,[]⟩]
def batchB003 : List Choice := [⟨11,70,[1,2,28,32,45,49,62,66]⟩,⟨13,5,[]⟩,⟨15,10,[]⟩]
def batchB006 : List Choice := [⟨23,10,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,3,[]⟩,⟨55,5,[]⟩,⟨63,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R01765

namespace NOTTKernel.R01765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01765

namespace NOTTKernel.R01765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01765

namespace NOTTKernel.R01765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01765

namespace NOTTKernel.R01765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01765

namespace NOTTKernel.R01765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01765

namespace NOTTKernel.R01765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01765

namespace NOTTKernel.R01765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB006))
end NOTTKernel.R01765

namespace NOTTKernel.R01765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,87],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01765
