import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,5,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026668015745,[],[[68468659232100000,4,4,5],[39162729532240000,7,5,6],[21707875955200000000,1,7],[1748818859673000000000,5,6,7],[1482767501231000,13,3,5,6],[33335019680000000,1,0],[33335019680000000,1,1],[33335019680000000,1,2],[33335019680000000,1,3],[33335019680000000,1,4],[33335019680000000,1,5],[33335019680000000,1,6]]⟩
def wire : List Int := ((([8,2,-16849279415634,34,0,0,0,2194122109294,0,0,1,1,0,2190788607326,0,1,0,3333501968,2,1,1,2190788607326,0,1,0,3333501968,3,2,1,2237300289279,0,2,2,-93023363906,1,-93023363906,5,2,1,4959508791476,0,1,1,-5537440368300,7,3,1,5006020473429] ++ [0,2,5,-139535045859,3,-8306160552450,9,2,1,704687604127,0,1,1,2972202006398,11,3,1,751199286080,0,2,9,-139535045859,3,4458303009597,13,3,1,3473407788277,0,2,9,-8306160552450,5,4458303009597,15,4,1,3519919470230,0,3,13,-186046727812,11,-11074880736600,7,5944404012796,19,3]) ++ ([1,1499435011070,0,1,3,2213595834627,23,4,1,4268155195220,0,2,19,-11074880736600,7,2951461112836,27,4,1,13334007871,0,2,19,5944404012796,11,2951461112836,31,5,1,2782054192021,0,3,27,-13843600920750,23,7430505015995,15,3689326391045,37,3,1,2184121603392,0,1,5,8326161564252,39,4] ++ [1,2230633285345,0,2,37,-186046727812,7,11101548752336,45,4,1,698020600193,0,2,37,5944404012796,13,11101548752336,47,5,1,744532282146,0,3,45,-232558409765,39,7430505015995,15,13876935940420,55,5,1,1492768007136,0,2,39,3689326391045,23,13876935940420,63,6,1,6667003937,0,3,55,8916606019194])) ++ (([47,4427191669254,31,16652323128504,69,3,1,5374810523386,0,1,5,-1245905195730,71,4,1,5421322205339,0,2,69,-186046727812,7,-1661206927640,77,4,1,3888709520187,0,2,69,5944404012796,13,-1661206927640,79,5,1,3935221202140,0,3,77,-232558409765,71,7430505015995,15,-2076508659550,87,5,1,4683456927130] ++ [0,2,71,3689326391045,23,-2076508659550,95,6,1,3197355923931,0,3,87,8916606019194,79,4427191669254,31,-2491810391460,101,4,1,2599423335302,0,2,69,11101548752336,37,-1661206927640,103,5,1,2645935017255,0,3,101,-232558409765,71,13876935940420,39,-2076508659550,109,5,1,1113322332103,0,3,101,7430505015995]) ++ ([77,13876935940420,45,-2076508659550,111,6,1,1159834014056,0,4,109,-279070091718,103,8916606019194,79,16652323128504,47,-2491810391460,119,6,1,1908069739046,0,3,103,4427191669254,87,16652323128504,55,-2491810391460,127,7,1,421968735847,0,4,119,10402707022393,111,5165056947463,95,19427710316588,63,-2907112123370,247,7,1,1486101003199] ++ [0,1,119,2953781150929,255,8,1,0,0,2,247,11888808025592,127,3375749886776])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,247,255],34,255,-16849279415634,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2194122109294,0,9064821546503,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,247,255]⟩] [⟨1,2190788607326,0,9061488044535,[(0, 3333501968)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,247,255]⟩]) (HAppend.hAppend [⟨2,2190788607326,0,10594100729687,[(0, 3333501968)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] [⟨3,2237300289279,0,10687124093593,[(2, -93023363906),(1, -93023363906)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4959508791476,0,18933836599943,[(1, -5537440368300)],[5,7,13,15,23,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5006020473429,0,23427883200991,[(5, -139535045859),(3, -8306160552450)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,704687604127,0,6089286038137,[(1, 2972202006398)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,751199286080,0,6228821083996,[(9, -139535045859),(3, 4458303009597)],[11,15,27,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3473407788277,0,15764819775231,[(9, -8306160552450),(5, 4458303009597)],[13,15,31,45,47,63,77,79,95,109,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3519919470230,0,18772765373080,[(13, -186046727812),(11, -11074880736600),(7, 5944404012796)],[15,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1499435011070,0,9221763983956,[(3, 2213595834627)],[19,23,27,31,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,4268155195220,0,23262179723020,[(19, -11074880736600),(7, 2951461112836)],[23,31,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,13334007871,0,3277359971160,[(19, 5944404012796),(11, 2951461112836)],[27,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2782054192021,0,17120960891910,[(27, -13843600920750),(23, 7430505015995),(15, 3689326391045)],[31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,2184121603392,0,10607675035691,[(5, 8326161564252)],[37,39,45,47,55,63,101,103,109,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,2230633285345,0,12326334448655,[(37, -186046727812),(7, 11101548752336)],[39,47,55,63,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,698020600193,0,4663271022895,[(37, 5944404012796),(13, 11101548752336)],[45,47,63,109,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,744532282146,0,4895829432660,[(45, -232558409765),(39, 7430505015995),(15, 13876935940420)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1492768007136,0,9385243782600,[(39, 3689326391045),(23, 13876935940420)],[55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6667003937,0,468637763406,[(55, 8916606019194),(47, 4427191669254),(31, 16652323128504)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,5374810523386,0,26793790510852,[(5, -1245905195730)],[69,71,77,79,87,95,101,103,109,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5421322205339,0,31334348793853,[(69, -186046727812),(7, -1661206927640)],[71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,3888709520187,0,22138672682941,[(69, 5944404012796),(13, -1661206927640)],[77,79,95,109,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,3935221202140,0,25193129962743,[(77, -232558409765),(71, 7430505015995),(15, -2076508659550)],[79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4683456927130,0,30430780037673,[(71, 3689326391045),(23, -2076508659550)],[87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3197355923931,0,22803460203364,[(87, 8916606019194),(79, 4427191669254),(31, -2491810391460)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨26,2599423335302,0,15692241758516,[(69, 11101548752336),(37, -1661206927640)],[101,103,109,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,2645935017255,0,17457412853433,[(101, -232558409765),(71, 13876935940420),(39, -2076508659550)],[103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨28,1113322332103,0,8261736742521,[(101, 7430505015995),(77, 13876935940420),(45, -2076508659550)],[109,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,1159834014056,0,8540806834239,[(109, -279070091718),(103, 8916606019194),(79, 16652323128504),(47, -2491810391460)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,1908069739046,0,13778456909169,[(103, 4427191669254),(87, 16652323128504),(55, -2491810391460)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,421968735847,0,3375749886776,[(119, 10402707022393),(111, 5165056947463),(95, 19427710316588),(63, -2907112123370)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨32,1486101003199,0,11888808025592,[(119, 2953781150929)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨33,0,0,0,[(247, 11888808025592),(127, 3375749886776)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,247]⟩
def initial : Sparse.Cells := [(33, 188, 486525192565290),(32, 28, -181616935304376),(31, 160, -204864478731070),(30, 28, -264322807530388),(29, 48, -329194666079398),(28, 8, -65110882480714),(27, 10, -137273528219448),(26, 2, -28246174370714),(25, 42, -763609044110192),(24, 9, -213196683718318),(23, 15, -318368457306348),(22, 3, -61112289052267),(21, 4, -101812139976297),(20, 1, -23629291477696),(19, 42, -80801615231476),(18, 9, -85569126918558),(17, 15, -107782988586744),(16, 3, -26014710932333),(15, 4, -53951806176387),(14, 1, -14057224717714),(13, 18, -333848645250802),(12, 5, -47682167010867),(11, 5, -115759306008451),(10, 2, -29450746885890),(9, 8, -167856303836069),(8, 2, -40104987732087),(7, 3, -38974611489077),(6, 1, -13873743907268),(5, 3, -73013180987869),(4, 1, -22383386281966),(3, 2, -33877938555144),(2, 1, -16845945913666),(1, 1, -16845945913666),(0, 1, -16849279415634)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,18,[]⟩,⟨3,12,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,24,[]⟩,⟨11,10,[]⟩,⟨13,9,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨19,8,[]⟩,⟨23,0,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨37,11,[]⟩,⟨39,6,[]⟩,⟨45,8,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R02258

namespace NOTTKernel.R02258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02258

namespace NOTTKernel.R02258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02258

namespace NOTTKernel.R02258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02258

namespace NOTTKernel.R02258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02258

namespace NOTTKernel.R02258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02258

namespace NOTTKernel.R02258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R02258

namespace NOTTKernel.R02258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,5,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02258
