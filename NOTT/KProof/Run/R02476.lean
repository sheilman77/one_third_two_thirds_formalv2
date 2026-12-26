import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,27,91],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002432326239,[],[[215674862428400000,0,1,2],[323327677011600000,0,2,3],[430666527157200000,0,3,4],[13476313173700000,0,5,6],[1688502430700000000,1,7],[3040407800000000,1,0],[3040407800000000,1,1],[3040407800000000,1,2],[3040407800000000,1,3],[3040407800000000,1,4],[3040407800000000,1,5],[3040407800000000,1,6]]⟩
def wire : List Int := (([8,2,-4872602027499,26,0,0,0,170978528530,0,0,1,1,0,170674487750,0,1,0,304040780,2,1,1,170674487750,0,1,0,304040780,3,2,1,170370446970,0,2,2,608081560,1,608081560,5,2,1,170370446970,0,1,1,2157356705844,7,3,1,170066406190] ++ ([0,2,5,912122340,3,912122340,9,2,1,170370446970,0,1,1,3233884851676,11,3,1,170066406190,0,2,9,912122340,3,3234188892456,13,3,1,170066406190,0,2,9,2157660746624,5,912122340,15,4,1,169762365410,0,3,13,1216163120,11,1216163120,7,1216163120,19,3] ++ [1,170066406190,0,1,3,4307577393912,23,4,1,169762365410,0,2,19,1216163120,7,4307881434692,27,4,1,169762365410,0,2,19,3234492933236,11,1216163120,31,5,1,169458324630,0,3,27,1520203900,23,1520203900,15,1520203900,37,3,1,170066406190,0,1,5,912122340,39,4])) ++ ([1,169762365410,0,2,37,1216163120,7,1216163120,45,4,1,169762365410,0,2,37,1216163120,13,1216163120,47,5,1,169458324630,0,3,45,1520203900,39,1520203900,15,1520203900,55,5,1,169458324630,0,2,39,4308185475472,23,1520203900,63,6,1,169154283850,0,3,55,1824244680] ++ ([47,1824244680,31,1824244680,91,5,1,169458324630,0,1,27,136283335637,95,6,1,169154283850,0,2,91,1824244680,31,136587376417,127,7,1,168850243070,0,2,95,2128285460,63,2128285460,219,6,1,608081560,0,1,91,1013101458420,223,7,1,304040780,0,2,219,2128285460] ++ [95,1181951701490,255,8,1,0,0,2,223,2432326240,127,1350801944560])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,219,223,255],26,255,-4872602027499,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,170978528530,0,1325532015847,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,219,223,255]⟩] (HAppend.hAppend [⟨1,170674487750,0,1325227975067,[(0, 304040780)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,219,223,255]⟩] [⟨2,170674487750,0,1325227975067,[(0, 304040780)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,219,223,255]⟩])) (HAppend.hAppend [⟨3,170370446970,0,1324619893507,[(2, 608081560),(1, 608081560)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,219,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,170370446970,0,1324619893507,[(1, 2157356705844)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,170066406190,0,1323707771167,[(5, 912122340),(3, 912122340)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,170370446970,0,1156073691217,[(1, 3233884851676)],[9,11,13,15,27,31,45,47,63,91,95,127,219,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,170066406190,0,1155161568877,[(9, 912122340),(3, 3234188892456)],[11,15,27,31,47,63,91,95,127,219,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,170066406190,0,1323707771167,[(9, 2157660746624),(5, 912122340)],[13,15,31,45,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,169762365410,0,1322491608047,[(13, 1216163120),(11, 1216163120),(7, 1216163120)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,170066406190,0,1323707771167,[(3, 4307577393912)],[19,23,27,31,55,63,91,95,127,219,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,169762365410,0,1322491608047,[(19, 1216163120),(7, 4307881434692)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,169762365410,0,1153945405757,[(19, 3234492933236),(11, 1216163120)],[27,31,63,91,95,127,219,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,169458324630,0,1320971404147,[(27, 1520203900),(23, 1520203900),(15, 1520203900)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,170066406190,0,1357490841720,[(5, 912122340)],[37,39,45,47,55,63,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,169762365410,0,1356274678600,[(37, 1216163120),(7, 1216163120)],[39,47,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,169762365410,0,1356274678600,[(37, 1216163120),(13, 1216163120)],[45,47,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,169458324630,0,1354754474700,[(45, 1520203900),(39, 1520203900),(15, 1520203900)],[47,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,169458324630,0,1354754474700,[(39, 4308185475472),(23, 1520203900)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,169154283850,0,1352930230020,[(55, 1824244680),(47, 1824244680),(31, 1824244680)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 27 (default : Site)) (HAppend.hAppend [⟨20,169458324630,0,1017662070120,[(27, 136283335637)],[91,95,127,219,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,169154283850,0,1184384027730,[(91, 1824244680),(31, 136587376417)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,168850243070,0,1350801944560,[(95, 2128285460),(63, 2128285460)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 91 (default : Site)) (HAppend.hAppend [⟨23,608081560,0,4560611700,[(91, 1013101458420)],[219,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨24,304040780,0,2432326240,[(219, 2128285460),(95, 1181951701490)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 2432326240),(127, 1350801944560)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,219,223]⟩
def initial : Sparse.Cells := [(25, 93, 31184385851386),(24, 28, 17203774644206),(23, 5, 6178830265514),(22, 65, -73889620323940),(21, 23, -16170586182878),(20, 5, 1113322973414),(19, 42, -57857372695962),(18, 9, 1417860574809),(17, 15, -39600248392133),(16, 3, -4905162216129),(15, 4, -15164749230228),(14, 1, -2714029158535),(13, 18, -19751603155198),(12, 5, 431906295229),(11, 5, -657733116351),(10, 2, -1128225022494),(9, 8, -19553140004276),(8, 2, -2194781546954),(7, 3, -4912503038109),(6, 1, -1638413135043),(5, 3, -12455584724173),(4, 1, -2714941280875),(3, 2, -9743379810318),(2, 1, -4872297986719),(1, 1, -4872297986719),(0, 1, -4872602027499)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,142,[]⟩]
def batchB001 : List Choice := [⟨3,63,[]⟩]
def batchB002 : List Choice := [⟨5,75,[]⟩]
def batchB003 : List Choice := [⟨7,28,[]⟩,⟨9,9,[]⟩,⟨11,13,[]⟩,⟨13,12,[]⟩,⟨15,10,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩]
def batchB012 : List Choice := [⟨37,15,[]⟩,⟨39,6,[]⟩,⟨45,8,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨219,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB012)))⟩
end NOTTKernel.R02476

namespace NOTTKernel.R02476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02476

namespace NOTTKernel.R02476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02476

namespace NOTTKernel.R02476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02476

namespace NOTTKernel.R02476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 19, 622356050580207681417852219543891528863625203683459648267044860206766520641182587772204686746967665262151466089774940599746346891898698382639835238559826212063011324682511446201479751918488280341360043532107148865005680422353658298566975829712983948985356636982925505503730485835787317819799769692544513082388136795498963257296755063821356202182075189851526539464538678695852772253611338158734734183115462176105495657400822761329529899931143570090299252605408828934677997763583456013235398423569607046683493638424592984856070721316013917857097688343285022508535476980959899100288561493505656400860161131297264541536655483830327017497)] 7 3469393272918444611586)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 12, 50152654768486514571401225845727483601298710182296567073521226777482027037357119655233292768813077118106712066998507822574375277464424227540286223389964652795734617887506862175310777208949373704454571015700199223422610917442579179728294398173886855100727714337859246918873644591062925748559700334080077650594136522525787031199771283418393641210067741146344390298703273736290343377198708063256680520407779827708308160537)] 1 47),(Sparse.frame 126 [(4503599627370496, 18, 30766405737594477875365280035765218092504085363465948080527103676454417957202828919835462678867953115266496788370756545788943413180932066072845663985215858156671103213580884457139642319186542084179776803069998264642469637932214044710071618272113804775541198282625179092844252553383517144952359846491530051864878504606273988953980297225779386680287156347322313199395559021138738527900879640311028676335925941078784018053036202579068326696620210893633611965228776613657234190492418732049141333315344916571035089014367789119906576132070428805722155355220330305202942643282415939928737564784298119635290651941259135832825881)] 3 197212175),(Sparse.frame 127 [(1125899906842624, 19, 622356050580207681417852219543891528863625203683459648267044860206766520641182587772204686746967665262151466089774940599746346891898698382639835238559826212063011324682511446201479751918488280341360043532107148865005680422353658298566975829712983948985356636982925505503730485835787317819799769692544513082388136795498963257296755063821356202182075189851526539464538678695852772253611338158734734183115462176105495657400822761329529899931143570090299252605408828934677997763583456013235398423569607046683493638424592984856070721316013917857097688343285022508535476980959899100288561493505656400860161131297264541536655483830327017497)] 5 827167814473735)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 142 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 46 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02476

namespace NOTTKernel.R02476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02476

namespace NOTTKernel.R02476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02476

namespace NOTTKernel.R02476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02476

namespace NOTTKernel.R02476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02476

namespace NOTTKernel.R02476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02476

namespace NOTTKernel.R02476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB012)))
end NOTTKernel.R02476

namespace NOTTKernel.R02476
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,27,91],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02476
