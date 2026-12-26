import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001419995824,[],[[860824542777700000,0,0,1],[14069763743000000,0,4,5],[95233968959200000,0,6,7],[14935862260050000000,25,7,20,173],[1774994780000000,1,0],[1774994780000000,1,1],[1774994780000000,1,2],[1774994780000000,1,3],[1774994780000000,1,4],[1774994780000000,1,5],[1774994780000000,1,6],[1774994780000000,1,7]]⟩
def wire : List Int := (([8,1,-5829543411796,22,0,0,0,300137241025,0,0,1,1,1,299959741547,0,1,0,177499478,2,1,1,299959741547,0,1,0,8608422927255,3,2,1,299782242069,0,2,2,354998956,1,354998956,5,2,1,299782242069,0,1,1,354998956,7,3,1,299604742591] ++ [0,2,5,532498434,3,532498434,11,3,1,299604742591,0,1,3,532498434,15,4,1,299427243113,0,2,11,709997912,7,709997912,21,3,1,299604742591,0,1,5,532498434,23,4,1,299427243113,0,2,21,709997912,7,709997912,31,5,1,299249743635,0,2]) ++ ([23,887497390,15,887497390,43,4,1,299427243113,0,1,11,141407635342,47,5,1,299249743635,0,2,43,887497390,15,141585134820,63,6,1,299072244157,0,2,47,1064996868,31,1064996868,79,5,1,299249743635,0,1,15,887497390,95,6,1,299072244157,0,2,79,1064996868] ++ ([31,1064996868,111,6,1,299072244157,0,2,79,141762634298,47,1064996868,127,7,1,298894744679,0,3,111,1242496346,95,1242496346,63,1242496346,175,6,1,354998956,0,1,47,2745708157666,191,7,1,177499478,0,2,175,1242496346,63,3044602902345,239,7,1,177499478,0,2] ++ [175,1242496346,111,2092263212753,255,8,1,0,0,3,239,1419995824,191,1419995824,127,2391157957432])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255],22,255,-5829543411796,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,300137241025,0,2238108335045,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255]⟩] [⟨1,299959741547,0,2237930835567,[(0, 177499478)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,299959741547,0,2237930835567,[(0, 8608422927255)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨3,299782242069,0,2237575836611,[(2, 354998956),(1, 354998956)],[3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,299782242069,0,2237575836611,[(1, 354998956)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,299604742591,0,2237043338177,[(5, 532498434),(3, 532498434)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,299604742591,0,2237043338177,[(3, 532498434)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,299427243113,0,2236333340265,[(11, 709997912),(7, 709997912)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,299604742591,0,2395062945948,[(5, 532498434)],[21,23,31,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,299427243113,0,2394352948036,[(21, 709997912),(7, 709997912)],[23,31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,299249743635,0,2393465450646,[(23, 887497390),(15, 887497390)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,299427243113,0,2095635702835,[(11, 141407635342)],[43,47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,299249743635,0,2094748205445,[(43, 887497390),(15, 141585134820)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,299072244157,0,2392400453778,[(47, 1064996868),(31, 1064996868)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,299249743635,0,2235445842875,[(15, 887497390)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,299072244157,0,2392400453778,[(79, 1064996868),(31, 1064996868)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,299072244157,0,2093683208577,[(79, 141762634298),(47, 1064996868)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,298894744679,0,2391157957432,[(111, 1242496346),(95, 1242496346),(63, 1242496346)],[127,255]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨18,354998956,0,2662492170,[(47, 2745708157666)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,177499478,0,1419995824,[(175, 1242496346),(63, 3044602902345)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨20,177499478,0,1419995824,[(175, 1242496346),(111, 2092263212753)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 1419995824),(191, 1419995824),(127, 2391157957432)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(21, 84, 14823501825185),(20, 19, 5177074154028),(19, 23, 13385055588107),(18, 7, 5241410411621),(17, 42, -104226901953702),(16, 12, -25180192285051),(15, 14, -38520195779727),(14, 5, -11917913742576),(13, 16, -40578698735456),(12, 7, -13978546692041),(11, 2, -2765896131395),(10, 9, -26617191993303),(9, 4, -14702828240287),(8, 1, -5828478414928),(7, 5, -11922351229526),(6, 2, -3048711402079),(5, 3, -8877189817007),(4, 1, -5829010913362),(3, 2, -3049776398947),(2, 1, 2778879515459),(1, 1, -5829365912318),(0, 1, -5829543411796)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,128,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,52,[]⟩,⟨7,6,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨21,15,[]⟩,⟨23,5,[]⟩,⟨31,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]
def batchB012 : List Choice := [⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB012))⟩
end NOTTKernel.R07007

namespace NOTTKernel.R07007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07007

namespace NOTTKernel.R07007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07007

namespace NOTTKernel.R07007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07007

namespace NOTTKernel.R07007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 20, 1044645433743181771269505893142671765209560025120403006808609573305326683296530188895765208348255845274218571429972364373376613493586945094316376641098664212283109257177980652119823172543795205821271551648350266712944647891444888507115130761196102761283659322963539990113890704753912186021787732749632952255066027275482742689151381790228807595969705198493588063807009607629004575834762757466307805585656363861107657460814583403236988735834731200041476360199704977482200669963752284221073901332220779640212140256724760367494034851616547658657726750653706315554433370688926333825510477127926399818804388628328391111429619105533023047076118592520139328453475788026881413529809186837)] 16 5942078505730716630085421189406673657106868905973761)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 16, 20916939578573854436721700374440630747695700295105840850283914002994280382024874512974336291710037109279022362383957575899091967566644016933652803619056461720242701442302489150304371278523824692595318231768489624642782873051490329361085947542653870316696183066560136843342687723427977530736986332500665006342153840218830068563600688690197181735355554302345899122263537997171608889951244470370508402534048061104504977420588162701227282996195165067032340817928360358572691366315446446371902098787928533008514665144577867690073628292159042719451956047893)] 4 1091387455567),(Sparse.frame 127 [(2251799813685248, 20, 1044645433743181771269505893142671765209560025120403006808609573305326683296530188895765208348255845274218571429972364373376613493586945094316376641098664212283109257177980652119823172543795205821271551648350266712944647891444888507115130761196102761283659322963539990113890704753912186021787732749632952255066027275482742689151381790228807595969705198493588063807009607629004575834762757466307805585656363861107657460814583403236988735834731200041476360199704977482200669963752284221073901332220779640212140256724760367494034851616547658657726750653706315554433370688926333825510477127926399818804388628328391111429619105533023047076118592520139328453475788026881413529809186837)] 13 691748981565553302653764978680605261715463)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 128 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 32 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07007

namespace NOTTKernel.R07007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07007

namespace NOTTKernel.R07007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07007

namespace NOTTKernel.R07007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07007

namespace NOTTKernel.R07007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB012))
end NOTTKernel.R07007

namespace NOTTKernel.R07007
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07007
