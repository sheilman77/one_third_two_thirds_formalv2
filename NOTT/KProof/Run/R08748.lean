import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,47,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010896392204,[],[[33655006848700000,0,4,5],[483172496575600000,4,4,5],[48317249657560000000,32,8,100,997,9970,5],[12107102450000000,1,0],[12107102450000000,1,1],[12107102450000000,1,2],[12107102450000000,1,3],[12107102450000000,1,4],[12107102450000000,1,5],[12107102450000000,1,6],[12107102450000000,1,7],[12107102450000000,1,8]]⟩
def wire : List Int := (([9,7,-46474847891694,23,0,0,0,4842621357959,0,0,1,1,0,4841410647714,0,1,0,1210710245,2,1,0,4841410647714,0,1,0,1210710245,3,2,1,4840199937469,0,2,2,2421420490,1,2421420490,5,2,1,5191949514977,0,1,1,-701077734526,7,3,1,5190738804732] ++ [0,2,5,3632130735,3,-1051616601789,11,3,1,5190738804732,0,1,3,-1051616601789,15,4,1,5541277671995,0,2,11,-1402155469052,7,-1402155469052,21,3,1,7264261469,0,1,5,15554055760524,23,4,1,6053551224,0,2,21,4842840980,7,20738741014032,31,5,1,356592418487,0,2]) ++ ([23,-1752694336315,15,25923426267540,43,4,1,9669503482736,0,1,11,-17578508643529,47,5,1,10020042349999,0,2,43,-1752694336315,15,-22057273321533,63,6,1,4835357096491,0,2,47,31108111521048,31,-26872588068024,79,5,1,5540066961750,0,1,15,6053551225,95,6,1,355381708242,0,2,79,31108111521048] ++ ([31,7264261470,111,6,1,10018831639754,0,2,79,-26536037999537,47,7264261470,127,7,1,4834146386246,0,3,111,36292796774556,95,-31351352746028,63,8474971715,175,6,1,10018831639754,0,1,47,7264261470,191,7,1,4834146386246,0,2,175,36292796774556,63,8474971715,239,7,1,10017620929509,0,2] ++ [175,8474971715,111,8474971715,255,8,1,4832935676001,0,3,239,41477482028064,191,9685681960,127,9685681960,511,9,1,0,0,1,255,43496421084009])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,511],23,511,-46474847891694,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4842621357959,0,25268355522319,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,511]⟩] [⟨1,4841410647714,0,25267144812074,[(0, 1210710245)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend [⟨2,4841410647714,0,30098869777829,[(0, 1210710245)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255,511]⟩] (HAppend.hAppend [⟨3,4840199937469,0,30096448357339,[(2, 2421420490),(1, 2421420490)],[3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5191949514977,0,25968222546600,[(1, -701077734526)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5190738804732,0,31148064959128,[(5, 3632130735),(3, -1051616601789)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5190738804732,0,36683289079899,[(3, -1051616601789)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5541277671995,0,38085444548951,[(11, -1402155469052),(7, -1402155469052)],[15,31,47,63,79,95,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,7264261469,0,10414166786076,[(5, 15554055760524)],[21,23,31,63,95,127,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6053551224,0,10409323945096,[(21, 4842840980),(7, 20738741014032)],[23,31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,356592418487,0,12162018281411,[(23, -1752694336315),(15, 25923426267540)],[31,63,95,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,9669503482736,0,72869998922417,[(11, -17578508643529)],[43,47,63,111,127,175,191,239,255,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,10020042349999,0,74622693258732,[(43, -1752694336315),(15, -22057273321533)],[47,63,111,127,175,191,239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4835357096491,0,43514581737684,[(47, 31108111521048),(31, -26872588068024)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5540066961750,0,43262865540989,[(15, 6053551225)],[79,95,111,127,239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,355381708242,0,12154754019941,[(79, 31108111521048),(31, 7264261470)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,10018831639754,0,79798903540525,[(79, -26536037999537),(47, 7264261470)],[111,127,239,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4834146386246,0,43506106765969,[(111, 36292796774556),(95, -31351352746028),(63, 8474971715)],[127,255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨18,10018831639754,0,79798903540525,[(47, 7264261470)],[175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4834146386246,0,43506106765969,[(175, 36292796774556),(63, 8474971715)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,10017620929509,0,84973903112073,[(175, 8474971715),(111, 8474971715)],[239,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,4832935676001,0,43496421084009,[(239, 41477482028064),(191, 9685681960),(127, 9685681960)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨22,0,0,0,[(255, 43496421084009)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255]⟩
def initial : Sparse.Cells := [(22, 84, 173549398262873),(21, 84, -3480149972793883),(20, 19, -1353195641448569),(19, 23, -979678915286103),(18, 7, -488216777044051),(17, 42, -1935977143919827),(16, 12, -865139888867103),(15, 14, -321920162239060),(14, 5, -244242921825367),(13, 16, -745647315211384),(12, 7, -488267626874341),(11, 2, -130202682012554),(10, 9, -233283176372163),(9, 4, -111616340783111),(8, 1, -31620659155451),(7, 5, -244273189581492),(6, 2, -95045664725496),(5, 3, -142216747510736),(4, 1, -47174714915975),(3, 2, -92942431521918),(2, 1, -46473637181449),(1, 1, -46473637181449),(0, 1, -46474847891694)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,61,[]⟩]
def batchB001 : List Choice := [⟨5,112,[]⟩]
def batchB002 : List Choice := [⟨7,36,[]⟩,⟨11,16,[]⟩,⟨15,10,[]⟩]
def batchB005 : List Choice := [⟨21,53,[]⟩,⟨23,19,[]⟩,⟨31,6,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R08748

namespace NOTTKernel.R08748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08748

namespace NOTTKernel.R08748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08748

namespace NOTTKernel.R08748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08748

namespace NOTTKernel.R08748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08748

namespace NOTTKernel.R08748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 17, 38561361303506541375433376120262220632391513970704544125379888956561528625643821687172090093474554574285475131427104306730052293252836430911857522829279691304674844534479455250632338501222225864596041950239998957760932400891423003827504259201532829295776499393193449783335828142550130585689727518528219439888198963396305444180545339235055840720810711452387892358775743549363655070119063020524156082775318614589772235553273331141083513623067071911929173407623638099417568357627403832537421444867383691730950406336359873975176921193622502440520913819465877778782065130060838790144250660100262616978758223443955701440534)] 8 14361824396348521986406405)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(72057594037927936, 9, 701095051736390276390359977328667726805953705949534025225854624040035265686852107020852353925165435063105057372616991758671824122538836403123706202784882948403129571352583083253773303163872442502055740619579886788196307374359562660957476624812537020956921602673320531897663976767963710520966706380936156759211788157545531785238)] 1 95),(Sparse.frame 127 [(36028797018963968, 17, 38561361303506541375433376120262220632391513970704544125379888956561528625643821687172090093474554574285475131427104306730052293252836430911857522829279691304674844534479455250632338501222225864596041950239998957760932400891423003827504259201532829295776499393193449783335828142550130585689727518528219439888198963396305444180545339235055840720810711452387892358775743549363655070119063020524156082775318614589772235553273331141083513623067071911929173407623638099417568357627403832537421444867383691730950406336359873975176921193622502440520913819465877778782065130060838790144250660100262616978758223443955701440534)] 4 816375199767)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 112 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 16 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08748

namespace NOTTKernel.R08748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R08748

namespace NOTTKernel.R08748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08748

namespace NOTTKernel.R08748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08748

namespace NOTTKernel.R08748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R08748

namespace NOTTKernel.R08748
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,47,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08748
