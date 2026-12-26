import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,31,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004500970064,[],[[328498886522900000,0,2,3],[500426128671100000,0,3,4],[17482676297600000,0,5,6],[101127280696900000,0,6,7],[1013695310990000,7,2,3],[538198542700000000,1,5],[2894840222140000000,1,7],[811021130480000,7,6,7],[5626212580000000,1,0],[5626212580000000,1,1],[5626212580000000,1,2],[5626212580000000,1,3],[5626212580000000,1,4],[5626212580000000,1,6]]⟩
def wire : List Int := (([8,2,-6223787016442,28,0,0,0,346679604030,0,0,1,1,0,371312379727,0,1,0,-24632775697,2,1,1,346116982772,0,1,0,562621258,3,2,1,370749758469,0,2,2,-49265551394,1,1125242516,5,2,1,244184830416,0,1,1,254255098622,7,3,1,243622209158] ++ ([0,2,5,1687863774,3,381382647933,9,2,1,472119289568,0,1,1,3083375045547,11,3,1,471556668310,0,2,9,1687863774,3,2982568135706,13,3,1,344991740257,0,2,9,381382647933,5,-302420729523,15,4,1,344429118999,0,3,13,2250485032,11,508510197244,7,-403227639364,19,3] ++ [1,390345067410,0,1,3,4945475359888,23,4,1,263217518099,0,2,19,508510197244,7,4925880050947,27,4,1,491151977251,0,2,19,2881761225865,11,-78381235764,31,5,1,364024427940,0,3,27,635637746555,23,-504034549205,15,-97976544705,39,4,1,189802354888,0,1,7,215279417080,47,5])) ++ ([1,290609264729,0,2,39,-504034549205,15,269099271350,55,5,1,209397663829,0,2,39,4906284742006,23,269099271350,63,6,1,310204573670,0,3,55,-604841459046,47,-117571853646,31,322919125620,95,6,1,262201763436,0,1,31,785762750000,127,7,1,208381909166,0,2,95,376738979890,63,712758651528] ++ ([147,4,1,181963158244,0,1,19,1844800443633,151,5,1,54835608933,0,2,147,635637746555,23,2053182352799,155,5,1,282770068085,0,2,147,2780954316024,27,2053182352799,159,6,1,155642518774,0,3,155,762765295866,151,-604841459046,31,2261564261965,183,6,1,1015754663,0,2,151,322919125620] ++ [55,2261564261965,191,7,1,101822664504,0,3,183,-705648368887,159,376738979890,63,2469946171131,223,7,1,53819854270,0,2,159,887585414504,95,1458673364162,255,8,1,0,0,3,223,430558834160,191,814581316032,127,1667055273328])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,147,151,155,159,183,191,223,255],28,255,-6223787016442,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,346679604030,0,2204797125784,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,147,151,155,159,183,191,223,255]⟩] (HAppend.hAppend [⟨1,371312379727,0,2229429901481,[(0, -24632775697)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,147,151,155,159,183,191,223,255]⟩] [⟨2,346116982772,0,2305604035624,[(0, 562621258)],[2,3,7,11,15,19,23,27,31,39,47,55,63,95,127,147,151,155,159,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,370749758469,0,2354869587018,[(2, -49265551394),(1, 1125242516)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127,147,151,155,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,244184830416,0,1975174802859,[(1, 254255098622)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,243622209158,0,1973486939085,[(5, 1687863774),(3, 381382647933)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,472119289568,0,2914974475525,[(1, 3083375045547)],[9,11,13,15,27,31,47,63,95,127,155,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,471556668310,0,3039851539804,[(9, 1687863774),(3, 2982568135706)],[11,15,27,31,47,63,95,127,155,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,344991740257,0,2533591827592,[(9, 381382647933),(5, -302420729523)],[13,15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,344429118999,0,2531341342560,[(13, 2250485032),(11, 508510197244),(7, -403227639364)],[15,31,47,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,390345067410,0,2552581934404,[(3, 4945475359888)],[19,23,27,31,55,63,95,127,147,151,155,159,183,191,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,263217518099,0,2044071737160,[(19, 508510197244),(7, 4925880050947)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,491151977251,0,3310632694877,[(19, 2881761225865),(11, -78381235764)],[27,31,63,95,127,155,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,364024427940,0,2674994948322,[(27, 635637746555),(23, -504034549205),(15, -97976544705)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,189802354888,0,1758207522005,[(7, 215279417080)],[39,47,55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,290609264729,0,2262242071210,[(39, -504034549205),(15, 269099271350)],[47,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,209397663829,0,1774972465810,[(39, 4906284742006),(23, 269099271350)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,310204573670,0,2379813924856,[(55, -604841459046),(47, -117571853646),(31, 322919125620)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,262201763436,0,1889232198322,[(31, 785762750000)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,208381909166,0,1667055273328,[(95, 376738979890),(63, 712758651528)],[127,255]⟩] (List.replicate 19 (default : Site))) (HAppend.hAppend [⟨20,181963158244,0,1067489819320,[(19, 1844800443633)],[147,151,155,159,183,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,54835608933,0,431852072765,[(147, 635637746555),(23, 2053182352799)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,282770068085,0,1954085591788,[(147, 2780954316024),(27, 2053182352799)],[155,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,155642518774,0,1191320295922,[(155, 762765295866),(151, -604841459046),(31, 2261564261965)],[159,191,223,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1015754663,0,108932947145,[(151, 322919125620),(55, 2261564261965)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,101822664504,0,814581316032,[(183, -705648368887),(159, 376738979890),(63, 2469946171131)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,53819854270,0,430558834160,[(159, 887585414504),(95, 1458673364162)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 430558834160),(191, 814581316032),(127, 1667055273328)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,147,151,155,159,183,191,223]⟩
def initial : Sparse.Cells := [(27, 189, 129342157965472),(26, 50, 33189967797540),(25, 84, 21357749734215),(24, 15, 22744256628588),(23, 32, 12142710263834),(22, 7, 10070127367290),(21, 7, 8014285108772),(20, 2, 1060767110841),(19, 55, -106846371854011),(18, 18, -33611596285338),(17, 37, -106388147313229),(16, 8, -5622976455244),(15, 11, -52690367271333),(14, 3, -17103657778838),(13, 18, -47755325785338),(12, 5, -6818460139594),(11, 5, -4583669259174),(10, 2, -2628833776425),(9, 8, -36227400015680),(8, 2, -9080247521699),(7, 3, -9718005107607),(6, 1, -3165044746592),(5, 3, -17749496030078),(4, 1, -5994164693517),(3, 2, -12519784496201),(2, 1, -6223224395184),(1, 1, -6248419792139),(0, 1, -6223787016442)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,78,[]⟩]
def batchB001 : List Choice := [⟨3,51,[]⟩]
def hB002P00000_1 : List Nat := [1,78]
def hB002P00000_2 : List Nat := [103,104,124,126,138,141,144,148,150,165,175,181,186]
def batchB002 : List Choice := [⟨5,187,(HAppend.hAppend hB002P00000_1 hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,38,[]⟩,⟨9,15,[]⟩,⟨11,12,[]⟩,⟨13,25,[17,20,24]⟩]
def batchB007 : List Choice := [⟨15,16,[15]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,18,[7,13,17]⟩,⟨47,11,[1,7,10]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨147,0,[]⟩,⟨151,0,[]⟩,⟨155,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB007)))⟩
end NOTTKernel.R02980

namespace NOTTKernel.R02980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02980

namespace NOTTKernel.R02980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02980

namespace NOTTKernel.R02980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02980

namespace NOTTKernel.R02980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02980

namespace NOTTKernel.R02980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02980

namespace NOTTKernel.R02980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 10073438076834930284958647171638903690466229536844067595270364528902504575998461428386705140834360599648688553102422711619662684929707599389012238026935215357605066661491904620036637408090232210221746153715921268032196216698037035946475249475180488528691019537519220604112670905531559407170516050429280181957832761082813782383610152782391793234921963189483596556605870263754116788852359236194925401727084058144282482649322239168144601916445908486744555025035753901578600084261861040001971161280522822853176156321811548992683737109362765912152504801457554427120685989743557056176735204702697551053191080331628571)] 12 337747267927781521921144327426902341637)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 5, 935143968995585684708134896920735191840425349384269306395849208236084097357125559854155345516103013107862084963132355488610450178268343459648605278782257843651884331035)] 2 129071),(Sparse.frame 126 [(4503599627370496, 16, 33996883829988004751786960086330311701599030767551137754669795793437345761232829319561192475215776138210038996396297814336624196791804997160856650429648553281941194463103942429265455588458975253561311855345233932145137076363342055045896168918902189867768169854013277025595348827599378484345621377644470431318576500894781230502460543727069850000285669009938026574372457584149186343632846079019614346296671617020361465593842906354312485135392327886378964401425485529581248938252915769897185537739696683673166833178930749945753962461924037188817278222363)] 4 1091320281143),(Sparse.frame 127 [(2251799813685248, 18, 10073438076834930284958647171638903690466229536844067595270364528902504575998461428386705140834360599648688553102422711619662684929707599389012238026935215357605066661491904620036637408090232210221746153715921268032196216698037035946475249475180488528691019537519220604112670905531559407170516050429280181957832761082813782383610152782391793234921963189483596556605870263754116788852359236194925401727084058144282482649322239168144601916445908486744555025035753901578600084261861040001971161280522822853176156321811548992683737109362765912152504801457554427120685989743557056176735204702697551053191080331628571)] 10 80525223714776401977811891419149)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 187 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 [] 91 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02980

namespace NOTTKernel.R02980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02980

namespace NOTTKernel.R02980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02980

namespace NOTTKernel.R02980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02980

namespace NOTTKernel.R02980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB007)))
end NOTTKernel.R02980

namespace NOTTKernel.R02980
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,31,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02980
