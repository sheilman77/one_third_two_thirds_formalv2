import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,23,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002873024904,[],[[173709561333200000,0,1,2],[388734545418800000,0,2,3],[404033567759100000,0,3,4],[67437322390000000,1,5],[2000731104990000000,1,7],[1291246683770000,7,6,7],[3591281130000000,1,0],[3591281130000000,1,1],[3591281130000000,1,2],[3591281130000000,1,3],[3591281130000000,1,4],[3591281130000000,1,6]]⟩
def wire : List Int := ((([8,2,-5115267614015,34,0,0,0,208971611415,0,0,1,1,0,208612483302,0,1,0,359128113,2,1,1,208612483302,0,1,0,359128113,3,2,1,208253355189,0,2,2,718256226,1,718256226,5,2,1,208253355189,0,1,1,1737813869558,7,3,1,207894227076] ++ [0,2,5,1077384339,3,1077384339,9,2,1,208253355189,0,1,1,3888063710414,11,3,1,207894227076,0,2,9,1077384339,3,3888422838527,13,3,1,207894227076,0,2,9,1738172997671,5,1077384339,15,4,1,207535098963,0,3,13,1436512452,11,1436512452,7,1436512452,19,3]) ++ ([1,239988163402,0,1,3,3945131252952,23,4,1,239629035289,0,2,19,1436512452,7,3913396444739,27,4,1,239629035289,0,2,19,3888781966640,11,-126939232852,31,5,1,239269907176,0,3,27,1795640565,23,1795640565,15,-158674041065,37,3,1,201509622950,0,1,5,20231196717,39,4] ++ [1,201150494837,0,2,37,1436512452,7,26974928956,45,4,1,201150494837,0,2,37,1436512452,13,26974928956,47,5,1,200791366724,0,3,45,1795640565,39,1795640565,15,33718661195,55,5,1,232885303050,0,2,39,3881661636526,23,33718661195,63,6,1,232526174937,0,3,55,2154768678])) ++ (([47,-190408849278,31,40462393434,87,5,1,78051302474,0,1,23,807888664075,95,6,1,77692174361,0,2,87,2154768678,31,969466396890,119,6,1,71307570235,0,2,87,40462393434,55,969466396890,127,7,1,70948442122,0,3,119,2513896791,95,47206125673,63,1131044129705,147,4,1,169039721280] ++ [0,1,19,283793768488,151,5,1,168680593167,0,2,147,1795640565,23,354742210610,155,5,1,168680593167,0,2,147,3889141094753,27,354742210610,159,6,1,168321465054,0,3,155,2154768678,151,2154768678,31,425690652732,183,6,1,161936860928,0,2,151,40462393434,55,425690652732,191,7]) ++ ([1,161577732815,0,3,183,2513896791,159,47206125673,63,496639094854,215,6,1,7102860352,0,2,151,969466396890,87,425690652732,223,7,1,6743732239,0,3,215,2513896791,159,1131044129705,95,496639094854,247,7,1,359128113,0,3,215,47206125673,183,1131044129705,119,496639094854,255,8,1,0] ++ [0,4,247,2873024904,223,53949857912,191,1292621862520,127,567587536976])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,147,151,155,159,183,191,215,223,247,255],34,255,-5115267614015,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,208971611415,0,1364972589721,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,147,151,155,159,183,191,215,223,247,255]⟩] [⟨1,208612483302,0,1364613461608,[(0, 359128113)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,147,151,155,159,183,191,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,208612483302,0,1364613461608,[(0, 359128113)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,147,151,155,159,183,191,215,223,247,255]⟩] [⟨3,208253355189,0,1363895205382,[(2, 718256226),(1, 718256226)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,147,151,155,159,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,208253355189,0,1363895205382,[(1, 1737813869558)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,207894227076,0,1362817821043,[(5, 1077384339),(3, 1077384339)],[7,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,208253355189,0,1363895205382,[(1, 3888063710414)],[9,11,13,15,27,31,45,47,63,95,127,155,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,207894227076,0,1362817821043,[(9, 1077384339),(3, 3888422838527)],[11,15,27,31,47,63,95,127,155,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,207894227076,0,1362817821043,[(9, 1738172997671),(5, 1077384339)],[13,15,31,45,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,207535098963,0,1361381308591,[(13, 1436512452),(11, 1436512452),(7, 1436512452)],[15,31,47,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,239988163402,0,1285094979836,[(3, 3945131252952)],[19,23,27,31,55,63,87,95,119,127,147,151,155,159,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,239629035289,0,1283658467384,[(19, 1436512452),(7, 3913396444739)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,239629035289,0,1521850990221,[(19, 3888781966640),(11, -126939232852)],[27,31,63,95,127,155,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,239269907176,0,1520055349656,[(27, 1795640565),(23, 1795640565),(15, -158674041065)],[31,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,201509622950,0,1511454970420,[(5, 20231196717)],[37,39,45,47,55,63,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,201150494837,0,1510018457968,[(37, 1436512452),(7, 26974928956)],[39,47,55,63,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,201150494837,0,1510018457968,[(37, 1436512452),(13, 26974928956)],[45,47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,200791366724,0,1508222817403,[(45, 1795640565),(39, 1795640565),(15, 33718661195)],[47,63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,232885303050,0,1468978516648,[(39, 3881661636526),(23, 33718661195)],[55,63,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,232526174937,0,1698631666681,[(55, 2154768678),(47, -190408849278),(31, 40462393434)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,78051302474,0,475769803309,[(23, 807888664075)],[87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,77692174361,0,550588952766,[(87, 2154768678),(31, 969466396890)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,71307570235,0,499512119758,[(87, 40462393434),(55, 969466396890)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,70948442122,0,567587536976,[(119, 2513896791),(95, 47206125673),(63, 1131044129705)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨24,169039721280,0,1021341188032,[(19, 283793768488)],[147,151,155,159,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,168680593167,0,1019545547467,[(147, 1795640565),(23, 354742210610)],[151,159,183,191,215,223,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,168680593167,0,1187148756295,[(147, 3889141094753),(27, 354742210610)],[155,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,168321465054,0,1184993987617,[(155, 2154768678),(151, 2154768678),(31, 425690652732)],[159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨28,161936860928,0,1133917154609,[(151, 40462393434),(55, 425690652732)],[183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,161577732815,0,1292621862520,[(183, 2513896791),(159, 47206125673),(63, 496639094854)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨30,7102860352,0,50079150577,[(151, 969466396890),(87, 425690652732)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,6743732239,0,53949857912,[(215, 2513896791),(159, 1131044129705),(95, 496639094854)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨32,359128113,0,2873024904,[(215, 47206125673),(183, 1131044129705),(119, 496639094854)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨33,0,0,0,[(247, 2873024904),(223, 53949857912),(191, 1292621862520),(127, 567587536976)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,147,151,155,159,183,191,215,223,247]⟩
def initial : Sparse.Cells := [(33, 278, 128186500907965),(32, 42, 28118436113324),(31, 67, 33780488298959),(30, 12, 4566336245961),(29, 90, -69161211938057),(28, 16, -5454877678585),(27, 32, -11535289493096),(26, 7, 9162788933913),(25, 7, -4190526599298),(24, 2, -1770530416472),(23, 79, -29461902140237),(22, 14, 3390850634636),(21, 23, -6896836547600),(20, 5, -157855196631),(19, 42, -74580705120436),(18, 9, -5378803707913),(17, 15, -42893334334888),(16, 3, -6166166059085),(15, 4, -16876745042986),(14, 1, -3356863419627),(13, 18, -24200150338379),(12, 5, 1381326107829),(11, 5, -4197298517006),(10, 2, -2338117953448),(9, 8, -20132742006332),(8, 2, -2864689009822),(7, 3, -3677302173447),(6, 1, -1226844775488),(5, 3, -13602242922679),(4, 1, -3377094616344),(3, 2, -10228380459352),(2, 1, -5114908485902),(1, 1, -5114908485902),(0, 1, -5115267614015)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,106,[]⟩]
def batchB001 : List Choice := [⟨3,47,[]⟩]
def batchB002 : List Choice := [⟨5,73,[]⟩]
def batchB003 : List Choice := [⟨7,29,[]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,18,[]⟩,⟨39,8,[]⟩,⟨45,10,[]⟩]
def batchB015 : List Choice := [⟨47,5,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨147,0,[]⟩,⟨151,0,[]⟩,⟨155,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB015)))⟩
end NOTTKernel.R02444

namespace NOTTKernel.R02444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02444

namespace NOTTKernel.R02444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02444

namespace NOTTKernel.R02444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02444

namespace NOTTKernel.R02444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 27, 108732783019110544391401412303298951938955359508938331667037791380404913404276376351598277153139215043335061652667357717005682479758333097763948101197016402480202753321947747143693919588980064481637880996439207507899350144324339487280768068976002707749833785978837851875746807642805715178577696503440592651095788894695548570670403575308545918408849587750937624917628003509108859674036327793058746410146365042304818745613171213162889555497223687732067635427664311720113656465194166939808855434820953571903741410386291694655398980917498215911663043107092500137748435623404985191611566886198247176626488664261132233155844996527772654829526195922646499254458271662982554627216068180585641960439813242274811761476344137285842633083018024697553726134168066785111052483797077821989393268995751516796268949825835239688492653515915889508649141204010323953129749104300946627362271654532256557571368909870208178506896057970098532783138371272737)] 7 3469393272918444611586)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 27, 108732783019110544391401412303298951938955359508938331667037791380404913404276376351598277153139215043335061652667357717005682479758333097763948101197016402480202753321947747143693919588980064481637880996439207507899350144324339487280768068976002707749833785978837851875746807642805715178577696503440592651095788894695548570670403575308545918408849587750937624917628003509108859674036327793058746410146365042304818745613171213162889555497223687732067635427664311720113656465194166939808855434820953571903741410386291694655398980917498215911663043107092500137748435623404985191611566886198247176626488664261132233155844996527772654829526195922646499254458271662982554627216068180585641960439813242274811761476344137285842633083018024697553726134168066785111052483797077821989393268995751516796268949825835239688492653515915889508649141204010323953129749104300946627362271654532256557571368909870208178506896057970098532783138371272737)] 3 197212175)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 106 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 10 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02444

namespace NOTTKernel.R02444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02444

namespace NOTTKernel.R02444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02444

namespace NOTTKernel.R02444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02444

namespace NOTTKernel.R02444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02444

namespace NOTTKernel.R02444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02444

namespace NOTTKernel.R02444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB015)))
end NOTTKernel.R02444

namespace NOTTKernel.R02444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,23,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02444
