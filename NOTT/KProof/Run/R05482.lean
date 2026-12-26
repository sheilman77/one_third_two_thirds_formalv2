import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,9,109],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040526509288,[],[[280030584301500000,4,1,2],[31908340275570000,7,4,5],[6994671961800000,4,5,6],[39439792234710000000,1,7],[50658136610000000,1,0],[50658136610000000,1,1],[50658136610000000,1,2],[50658136610000000,1,3],[50658136610000000,1,4],[50658136610000000,1,5],[50658136610000000,1,6]]⟩
def wire : List Int := (([8,6,-34926447292402,29,0,0,0,4183302184466,0,0,1,1,0,4382098636177,0,1,0,-198796451711,2,1,1,1174068262419,0,1,0,3009233922047,3,2,1,1372864714130,0,2,2,-397592903422,1,6018467844094,5,2,1,7771650318898,0,1,1,-6779103365442,7,3,1,4762416396851] ++ ([0,2,5,9027701766141,3,-10168655048163,9,2,1,4382124943705,0,1,1,-52615056,11,3,1,1372891021658,0,2,9,9027701766141,3,-78922584,13,3,1,7771676626426,0,2,9,-10168655048163,5,-78922584,15,4,1,4762442704379,0,3,13,12036935688188,11,-13558206730884,7,-105230112,23,4] ++ [1,773434758084,0,1,7,15955926555068,31,5,1,773461065612,0,2,23,-131537640,15,19944908193835,37,3,1,10882379691988,0,1,5,-9332188119270,39,4,1,7873145769941,0,2,37,12036935688188,7,-12442917492360,45,4,1,10882405999516,0,2,37,-105230112,13,-12442917492360,47,5,1,7873172077469])) ++ ([0,3,45,15046169610235,39,-131537640,15,-15553646865450,55,5,1,3884164131174,0,2,39,19944908193835,23,-15553646865450,63,6,1,3884190438702,0,3,55,-157845168,47,23933889832602,31,-18664376238540,73,3,1,4441913728474,0,1,9,-179366354307,75,4,1,1432679806427,0,2,73,12036935688188,11,-239155139076] ++ ([77,4,1,7831465411195,0,2,73,-13558206730884,13,-239155139076,79,5,1,4822231489148,0,3,77,15046169610235,75,-16947758413605,15,-298943923845,95,6,1,833249850381,0,2,79,23933889832602,31,-358732708614,109,5,1,10942194784285,0,2,77,-15553646865450,45,-298943923845,111,6,1,7932960862238,0,3] ++ [109,18055403532282,79,-18664376238540,47,-358732708614,127,7,1,3943979223471,0,3,111,27922871471369,95,-21775105611630,63,-418521493383,237,6,1,6998215560814,0,1,109,23663875340826,239,7,1,3988981638767,0,2,237,21064637454329,111,27607854564297,255,8,1,0,0,2,239,31911853110136,127,31551833787768])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,237,239,255],29,255,-34926447292402,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4183302184466,0,17816776455414,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,237,239,255]⟩] (HAppend.hAppend [⟨1,4382098636177,0,21223603280883,[(0, -198796451711)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,237,239,255]⟩] [⟨2,1174068262419,0,14807542533367,[(0, 3009233922047)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩])) (HAppend.hAppend [⟨3,1372864714130,0,15205135436789,[(2, -397592903422),(1, 6018467844094)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7771650318898,0,34401492251093,[(1, -6779103365442)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,237,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4762416396851,0,25373790484952,[(5, 9027701766141),(3, -10168655048163)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4382124943705,0,24832398696616,[(1, -52615056)],[9,11,13,15,31,45,47,63,73,75,77,79,95,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1372891021658,0,15804696930475,[(9, 9027701766141),(3, -78922584)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,7771676626426,0,41399839349547,[(9, -10168655048163),(5, -78922584)],[13,15,31,45,47,63,77,79,95,109,111,127,237,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4762442704379,0,29362903661359,[(13, 12036935688188),(11, -13558206730884),(7, -105230112)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,773434758084,0,9417863929884,[(7, 15955926555068)],[23,31,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,773461065612,0,9417995467524,[(23, -131537640),(15, 19944908193835)],[31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,10882379691988,0,63114998331240,[(5, -9332188119270)],[37,39,45,47,55,63,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,7873145769941,0,51078062643052,[(37, 12036935688188),(7, -12442917492360)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,10882405999516,0,70113371737222,[(37, -105230112),(13, -12442917492360)],[45,47,63,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7873172077469,0,55067202126987,[(45, 15046169610235),(39, -131537640),(15, -15553646865450)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3884164131174,0,31133154449217,[(39, 19944908193835),(23, -15553646865450)],[55,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3884190438702,0,31133312294385,[(55, -157845168),(47, 23933889832602),(31, -18664376238540)],[63,127,255]⟩] (List.replicate 9 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4441913728474,0,28799795283323,[(9, -179366354307)],[73,75,77,79,95,109,111,127,237,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,1432679806427,0,16762859595135,[(73, 12036935688188),(11, -239155139076)],[75,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,7831465411195,0,48756787618975,[(73, -13558206730884),(13, -239155139076)],[77,79,95,109,111,127,237,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4822231489148,0,33710618008740,[(77, 15046169610235),(75, -16947758413605),(15, -298943923845)],[79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,833249850381,0,9776728176138,[(79, 23933889832602),(31, -358732708614)],[95,127,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,10942194784285,0,76640365905291,[(77, -15553646865450),(45, -298943923845)],[109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨24,7932960862238,0,59474705259137,[(109, 18055403532282),(79, -18664376238540),(47, -358732708614)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3943979223471,0,31551833787768,[(111, 27922871471369),(95, -21775105611630),(63, -418521493383)],[127,255]⟩] (HAppend.hAppend (List.replicate 109 (default : Site)) [⟨26,6998215560814,0,52976490564465,[(109, 23663875340826)],[237,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,3988981638767,0,31911853110136,[(237, 21064637454329),(111, 27607854564297)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 31911853110136),(127, 31551833787768)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,237,239]⟩
def initial : Sparse.Cells := [(28, 137, 530256189350492),(27, 42, -928369460286012),(26, 6, -205434930368040),(25, 95, -2879096390827168),(24, 36, -1843205118958638),(23, 6, -347418182412996),(22, 26, -437143388090484),(21, 15, -579042474602577),(20, 3, -136539557161983),(19, 4, -111504527054508),(18, 1, -35304662713476),(17, 33, -1024007301563311),(16, 7, -224812955400595),(15, 15, -739730248929447),(14, 3, -163320852883128),(13, 4, -191163889631253),(12, 1, -51236535228825),(11, 11, -213163201182183),(10, 3, -66767757948332),(9, 8, -305954314171611),(8, 2, -87198377439471),(7, 3, -87519334611992),(6, 1, -35125296359169),(5, 3, -114635537613536),(4, 1, -41904347109555),(3, 2, -61421582173796),(2, 1, -31917213370355),(1, 1, -35125243744113),(0, 1, -34926447292402)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,104,[]⟩]
def batchB001 : List Choice := [⟨3,57,[]⟩,⟨5,14,[]⟩,⟨7,17,[]⟩]
def batchB004 : List Choice := [⟨9,20,[]⟩,⟨11,18,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨73,5,[]⟩,⟨75,3,[]⟩,⟨77,3,[]⟩]
def batchB019 : List Choice := [⟨79,2,[]⟩,⟨95,1,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨237,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB019))⟩
end NOTTKernel.R05482

namespace NOTTKernel.R05482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05482

namespace NOTTKernel.R05482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05482

namespace NOTTKernel.R05482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05482

namespace NOTTKernel.R05482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 18, 75068732876087515333337836056076179520272179695586040717387848900543879160619666985489413006378940299500577832747038166238986743861431121319809856887142980952940797174964343808791889968326274110935220303239803684866475735891237420075751479169533821644478630944472065452992175186201746165826158682917848551650810517439366972101448888053908992336224496772301684693006835820177285478133096095987497766971111878089697880943876265077393590612302863515514427222161116887797034326511814498551326811673660444466278339369779622416094884091284955421241566692459957558326695831440730148466660759621532068037709826525242725525308985850539722976740819499965064728604)] 10 60237864162584566910119902713858)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 5, 195735074491344774656993793393291123604245854141125448625736598086844688879727123600877470221324088128101317884955065281926770920812364571050256259447838476936531908977864732)] 1 95),(Sparse.frame 126 [(36028797018963968, 7, 362620837251214491509305565727313157844444989915181644374842032539854336447036332185933839914216211081285023171401534631635356297085185675142782038856268413885963450299857286331246755678957132322152888116532151571397080339428645339674391265396982677532)] 1 95),(Sparse.frame 127 [(36028797018963968, 18, 75068732876087515333337836056076179520272179695586040717387848900543879160619666985489413006378940299500577832747038166238986743861431121319809856887142980952940797174964343808791889968326274110935220303239803684866475735891237420075751479169533821644478630944472065452992175186201746165826158682917848551650810517439366972101448888053908992336224496772301684693006835820177285478133096095987497766971111878089697880943876265077393590612302863515514427222161116887797034326511814498551326811673660444466278339369779622416094884091284955421241566692459957558326695831440730148466660759621532068037709826525242725525308985850539722976740819499965064728604)] 4 816375289887)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 104 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05482

namespace NOTTKernel.R05482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05482

namespace NOTTKernel.R05482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05482

namespace NOTTKernel.R05482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05482

namespace NOTTKernel.R05482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05482

namespace NOTTKernel.R05482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB019))
end NOTTKernel.R05482

namespace NOTTKernel.R05482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,9,109],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05482
