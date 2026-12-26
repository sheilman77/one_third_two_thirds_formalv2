import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,75],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013517873761,[],[[9498091586550000,7,4,5],[116913418956000000,4,5,6],[2063134840935000000000,5,6,7],[3398926912579000,12,3,6],[120949744913600000000,25,7,20,173],[16897342200000000,1,0],[16897342200000000,1,1],[16897342200000000,1,2],[16897342200000000,1,3],[16897342200000000,1,4],[16897342200000000,1,5],[16897342200000000,1,6],[16897342200000000,1,7]]⟩
def wire : List Int := (([8,1,-12566815546835,27,0,0,0,2432512772029,0,0,1,1,1,2430823037809,0,1,0,1689734220,2,1,1,2430823037809,0,1,0,1689734220,3,2,1,2429133303589,0,2,2,3379468440,1,3379468440,5,2,1,2750321338973,0,1,1,-638996602328,7,3,1,2748631604753] ++ ([0,2,5,5069202660,3,-958494903492,11,3,1,1176764466725,0,1,3,3757106510592,15,4,1,1496262767889,0,2,11,-1277993204656,7,5009475347456,21,3,1,1562747379715,0,1,5,3562721877774,23,4,1,1561057645495,0,2,21,6758936880,7,4750295837032,31,5,1,308688808631,0,2] ++ [23,6261844184320,15,5937869796290,37,3,1,2444193604849,0,1,5,918383202372,39,4,1,2442503870629,0,2,37,6758936880,7,1224510936496,47,5,1,1190135033765,0,2,39,6261844184320,15,1530638670620,53,4,1,1256619645591,0,2,37,4750295837032,21,1224510936496,55,5,1,1254929911371,0,3])) ++ ([53,8448671100,39,5937869796290,23,1530638670620,63,6,1,2561074507,0,3,55,7514213021184,47,7125443755548,31,1836766404744,75,4,1,1531753183775,0,1,11,-1419954868200,79,5,1,1851251484939,0,2,75,-1597491505820,15,-1774943585250,95,6,1,663677525681,0,2,79,7125443755548,31,-2129932302300,111,6] ++ ([1,1545123750815,0,2,79,1836766404744,47,-2129932302300,127,7,1,357549791557,0,3,111,8313017714806,95,2142894138868,63,-2484921019350,203,5,1,1174203392218,0,1,75,1787748957785,207,6,1,1493701693382,0,2,203,-1916989806984,79,2145298749342,223,7,1,306127734124,0,2,207,8313017714806,95,2502848540899] ++ [239,7,1,1187573959258,0,2,207,2142894138868,111,2502848540899,255,8,1,0,0,3,239,9500591674064,223,2449021872992,127,2860398332456])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,203,207,223,239,255],27,255,-12566815546835,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2432512772029,0,10634296022736,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2430823037809,0,10632606288516,[(0, 1689734220)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,203,207,223,239,255]⟩] [⟨2,2430823037809,0,10632606288516,[(0, 1689734220)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,2429133303589,0,10629226820076,[(2, 3379468440),(1, 3379468440)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2750321338973,0,12043568716824,[(1, -638996602328)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2748631604753,0,13159588861596,[(5, 5069202660),(3, -958494903492)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,1176764466725,0,6872120309484,[(3, 3757106510592)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1496262767889,0,8150113514140,[(11, -1277993204656),(7, 5009475347456)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1562747379715,0,8480846839050,[(5, 3562721877774)],[21,23,31,53,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1561057645495,0,8474087902170,[(21, 6758936880),(7, 4750295837032)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,308688808631,0,2212243717850,[(23, 6261844184320),(15, 5937869796290)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,2444193604849,0,12648434842422,[(5, 918383202372)],[37,39,47,53,55,63,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2442503870629,0,13762765252974,[(37, 6758936880),(7, 1224510936496)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1190135033765,0,7500921068654,[(39, 6261844184320),(15, 1530638670620)],[47,63,111,127,239,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1256619645591,0,7898139005390,[(37, 4750295837032),(21, 1224510936496)],[53,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1254929911371,0,7889690334290,[(53, 8448671100),(39, 5937869796290),(23, 1530638670620)],[55,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2561074507,0,375477313106,[(55, 7514213021184),(47, 7125443755548),(31, 1836766404744)],[63,127,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1531753183775,0,10479822663619,[(11, -1419954868200)],[75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,1851251484939,0,12077314169439,[(75, -1597491505820),(15, -1774943585250)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,663677525681,0,4951870413891,[(79, 7125443755548),(31, -2129932302300)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1545123750815,0,11173416047262,[(79, 1836766404744),(47, -2129932302300)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,357549791557,0,2860398332456,[(111, 8313017714806),(95, 2142894138868),(63, -2484921019350)],[127,255]⟩])) (HAppend.hAppend (List.replicate 75 (default : Site)) (HAppend.hAppend [⟨22,1174203392218,0,8845049780814,[(75, 1787748957785)],[203,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1493701693382,0,10762039587798,[(203, -1916989806984),(79, 2145298749342)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,306127734124,0,2449021872992,[(207, 8313017714806),(95, 2502848540899)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1187573959258,0,9500591674064,[(207, 2142894138868),(111, 2502848540899)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 9500591674064),(223, 2449021872992),(127, 2860398332456)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(26, 110, 134237183864172),(25, 25, -169982302831399),(24, 25, -42172600186969),(23, 9, -83585845939753),(22, 2, -16873691487996),(21, 60, -123972151741220),(20, 16, -145728080795842),(19, 16, -73449490334854),(18, 7, -77895266083183),(17, 2, -20449189403566),(16, 28, -2511381727508),(15, 10, -70529674737002),(14, 2, -15952332976212),(13, 9, -61520788825167),(12, 4, -48844983173820),(11, 1, -12285739212571),(10, 9, -26262939819807),(9, 4, -35623289796810),(8, 1, -9641400537169),(7, 5, -45376375741727),(6, 2, -17609279667166),(5, 3, -40239535707617),(4, 1, -13204122414943),(3, 2, -25123492688350),(2, 1, -12565125812615),(1, 1, -12565125812615),(0, 1, -12566815546835)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,3,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06855

namespace NOTTKernel.R06855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06855

namespace NOTTKernel.R06855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06855

namespace NOTTKernel.R06855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06855

namespace NOTTKernel.R06855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06855

namespace NOTTKernel.R06855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06855

namespace NOTTKernel.R06855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,75],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06855
