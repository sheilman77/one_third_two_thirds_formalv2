import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,151],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024833276226,[],[[100122490530600000,3,5,6,5],[44993875473470000,7,6,7],[34640744836380000000,1,8],[1038072316623000000000,5,7,8],[27592529140000000,1,0],[27592529140000000,1,1],[27592529140000000,1,2],[27592529140000000,1,3],[27592529140000000,1,4],[27592529140000000,1,5],[27592529140000000,1,6],[27592529140000000,1,7]]⟩
def wire : List Int := (([9,2,-34076053557542,32,0,0,0,3486148506948,0,0,1,1,0,3483389254034,0,1,0,2759252914,2,1,1,3483389254034,0,1,0,2759252914,3,2,1,3573743917314,0,2,2,-180709326560,1,-180709326560,5,2,1,3480630001120,0,1,1,5518505828,7,3,1,3570984664400] ++ ([0,2,5,-271063989840,3,8277758742,9,2,1,3480630001120,0,1,1,5518505828,11,3,1,3570984664400,0,2,9,-271063989840,3,8277758742,13,3,1,3477870748206,0,2,9,8277758742,5,8277758742,15,4,1,3568225411486,0,3,13,-361418653120,11,11037011656,7,11037011656,23,4] ++ [1,5724620503003,0,1,7,-8614543354412,31,5,1,5721861250089,0,2,23,13796264570,15,-10768179193015,35,3,1,2476645842901,0,1,3,3291294223239,39,4,1,2473886589987,0,2,35,11037011656,7,4388392297652,43,4,1,2473886589987,0,2,35,11037011656,11,4388392297652,47,5,1,2471127337073])) ++ (([0,3,43,13796264570,39,13796264570,15,5485490372065,55,5,1,4627522428590,0,2,39,-10768179193015,23,5485490372065,63,6,1,4624763175676,0,3,55,16555517484,47,-12921815031618,31,6582588446478,95,6,1,1102616580241,0,1,31,27715468019088,127,7,1,5518505828,0,2,95,7679686520891,63,32334712688936] ++ [151,5,1,8145104164190,0,1,23,-12102418305935,159,6,1,8142344911276,0,2,151,16555517484,31,-14522901967122,183,6,1,7048006089777,0,2,151,6582588446478,55,-14522901967122,191,7,1,7045246836863,0,3,183,19314770398,159,7679686520891,63,-16943385628309,223,7,1,3523100241428,0,2,159,32334712688936]) ++ ([95,-16943385628309,255,8,1,2426002167015,0,3,223,8776784595304,191,36953957358784,127,-19363869289496,407,6,1,5719101997175,0,1,151,14556013002090,415,7,1,5716342744261,0,2,407,19314770398,159,16982015169105,439,7,1,4622003922762,0,2,407,7679686520891,183,16982015169105,447,8,1,4619244669848,0,3] ++ [439,22074023312,415,8776784595304,191,19408017336120,479,8,1,1097098074413,0,2,415,36953957358784,223,19408017336120,511,9,1,0,0,3,479,9873882669717,447,41573202028632,255,21834019503135])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511],32,511,-34076053557542,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3486148506948,0,25021225296776,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (HAppend.hAppend [⟨1,3483389254034,0,25018466043862,[(0, 2759252914)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] [⟨2,3483389254034,0,25018466043862,[(0, 2759252914)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3573743917314,0,25199175370422,[(2, -180709326560),(1, -180709326560)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3480630001120,0,26014172443339,[(1, 5518505828)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3570984664400,0,26285236433179,[(5, -271063989840),(3, 8277758742)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3480630001120,0,26014172443339,[(1, 5518505828)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3570984664400,0,26285236433179,[(9, -271063989840),(3, 8277758742)],[11,15,31,43,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3477870748206,0,26735706907483,[(9, 8277758742),(5, 8277758742)],[13,15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3568225411486,0,27097125560603,[(13, -361418653120),(11, 11037011656),(7, 11037011656)],[15,31,47,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5724620503003,0,37879101018188,[(7, -8614543354412)],[23,31,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5721861250089,0,37865304753618,[(23, 13796264570),(15, -10768179193015)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2476645842901,0,21907881147183,[(3, 3291294223239)],[35,39,43,47,55,63,127,183,191,255,439,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2473886589987,0,21896844135527,[(35, 11037011656),(7, 4388392297652)],[39,47,55,63,127,183,191,255,439,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2473886589987,0,21896844135527,[(35, 11037011656),(11, 4388392297652)],[43,47,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2471127337073,0,21883047870957,[(43, 13796264570),(39, 13796264570),(15, 5485490372065)],[47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4627522428590,0,34821418420059,[(39, -10768179193015),(23, 5485490372065)],[55,63,127,183,191,255,439,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4624763175676,0,34804862902575,[(55, 16555517484),(47, -12921815031618),(31, 6582588446478)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,1102616580241,0,10149836734530,[(31, 27715468019088)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,5518505828,0,2470150213639,[(95, 7679686520891),(63, 32334712688936)],[127,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,8145104164190,0,61403167800989,[(23, -12102418305935)],[151,159,183,191,223,255,407,415,439,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,8142344911276,0,61616612694773,[(151, 16555517484),(31, -14522901967122)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,7048006089777,0,58577291221049,[(151, 6582588446478),(55, -14522901967122)],[183,191,255,439,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,7045246836863,0,58787976861919,[(183, 19314770398),(159, 7679686520891),(63, -16943385628309)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,3523100241428,0,29281900005837,[(159, 32334712688936),(95, -16943385628309)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2426002167015,0,21834019503135,[(223, 8776784595304),(191, 36953957358784),(127, -19363869289496)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 151 (default : Site)) [⟨26,5719101997175,0,46847154798899,[(151, 14556013002090)],[407,415,439,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,5716342744261,0,46827840028501,[(407, 19314770398),(159, 16982015169105)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨28,4622003922762,0,41595276051944,[(407, 7679686520891),(183, 16982015169105)],[439,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,4619244669848,0,41573202028632,[(439, 22074023312),(415, 8776784595304),(191, 19408017336120)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,1097098074413,0,9873882669717,[(415, 36953957358784),(223, 19408017336120)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 9873882669717),(447, 41573202028632),(255, 21834019503135)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,407,415,439,447,479]⟩
def initial : Sparse.Cells := [(31, 270, 697690294528978),(30, 42, -315919733776550),(29, 93, -3247670635108873),(28, 14, -490515343876400),(27, 17, -697404573160764),(26, 3, -121313137508303),(25, 135, -2967322830299714),(24, 25, -731932869118114),(23, 62, -3412562167357685),(22, 11, -579043432790925),(21, 14, -813897592331125),(20, 3, -164981176514573),(19, 48, -403927039055315),(18, 11, -184344012520694),(17, 37, -1500443947755054),(16, 8, -317626805878810),(15, 18, -533551227627588),(14, 5, -151568459433162),(13, 5, -151568459433162),(12, 2, -61925418815898),(11, 11, -489214160730662),(10, 3, -128673921596768),(9, 8, -274436194383484),(8, 2, -68118996080116),(7, 3, -102830291533532),(6, 1, -34067775798800),(5, 3, -102830291533532),(4, 1, -34067775798800),(3, 2, -68508007262376),(2, 1, -34073294304628),(1, 1, -34073294304628),(0, 1, -34076053557542)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,14,[]⟩,⟨7,12,[]⟩,⟨9,12,[]⟩,⟨11,10,[]⟩]
def batchB006 : List Choice := [⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨35,14,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R05218

namespace NOTTKernel.R05218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05218

namespace NOTTKernel.R05218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05218

namespace NOTTKernel.R05218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05218

namespace NOTTKernel.R05218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05218

namespace NOTTKernel.R05218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05218

namespace NOTTKernel.R05218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R05218

namespace NOTTKernel.R05218
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,151],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05218
