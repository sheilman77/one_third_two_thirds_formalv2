import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08109
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,11,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026130114513,[],[[17300790753650000,7,4,5],[182741162937700000,4,5,6],[32212546476290000,7,6,7],[18303149754340000000,1,8],[1393843018252000000000,5,7,8],[29033460570000000,1,0],[29033460570000000,1,1],[29033460570000000,1,2],[29033460570000000,1,3],[29033460570000000,1,4],[29033460570000000,1,5],[29033460570000000,1,6],[29033460570000000,1,7]]⟩
def wire : List Int := ((([9,7,-16737954806195,34,0,0,0,1853541743886,0,0,1,1,0,1850638397829,0,1,0,2903346057,2,1,0,1850638397829,0,1,0,2903346057,3,2,1,1847735051772,0,2,2,5806692114,1,5806692114,5,2,1,2410781772573,0,1,1,-1120286749488,7,3,1,2407878426516] ++ [0,2,5,8710038171,3,-1680430124232,11,3,1,4172353133255,0,1,3,-6973854244449,15,4,1,4732496507999,0,2,11,-2240573498976,7,-9298472325932,21,3,1,247788196970,0,1,5,6488980726809,23,4,1,244884850913,0,2,21,11613384228,7,8651974302412,31,5,1,2569502932396,0,2]) ++ ([23,-11623090407415,15,10814967878015,37,3,1,2177510305886,0,1,5,699814400061,39,4,1,2174606959829,0,2,37,11613384228,7,933085866748,47,5,1,4499225041312,0,2,39,-11623090407415,15,1166357333435,53,4,1,14516730283,0,2,37,8651974302412,21,933085866748,55,5,1,11613384226,0,3] ++ [53,14516730285,39,10814967878015,23,1166357333435,63,6,1,2336231465709,0,3,55,-13947708488898,47,12977961453618,31,1399628800122,75,4,1,1841928359660,0,1,11,9321699094380,79,5,1,2402071734404,0,2,75,-2800716873720,15,11652123867975,95,6,1,239078158801,0,2,79,12977961453618,31,13982548641570,111,6])) ++ (([1,2168800267717,0,2,79,1399628800122,47,13982548641570,127,7,1,5806692114,0,3,111,15140955029221,95,1632900266809,63,16312973415165,139,4,1,4603018398323,0,1,11,-1722661060272,143,5,1,5163161773067,0,2,139,-2800716873720,15,-2153326325340,159,6,1,3000168197464,0,2,143,12977961453618,31,-2583991590408] ++ [175,6,1,4929890306380,0,2,143,1399628800122,47,-2583991590408,191,7,1,2766896730777,0,3,175,15140955029221,159,1632900266809,63,-3014656855476,203,5,1,2272593624728,0,2,139,11652123867975,75,-2153326325340,207,6,1,2832736999472,0,3,203,-3360860248464,143,13982548641570,79,-2583991590408,223,7,1,669743423869]) ++ ([0,3,207,15140955029221,159,16312973415165,95,-3014656855476,239,7,1,2599465532785,0,3,207,1632900266809,175,16312973415165,111,-3014656855476,255,8,1,436471957182,0,4,239,17303948604824,223,1866171733496,191,18643398188760,127,-3445322120544,479,8,1,233271466687,0,1,223,3491775657456,511,9,1,0,0,2] ++ [479,2099443200183,255,3928247614638])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,479,511],34,511,-16737954806195,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1853541743886,0,9167390340772,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,479,511]⟩] [⟨1,1850638397829,0,9164486994715,[(0, 2903346057)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,479,511]⟩]) (HAppend.hAppend [⟨2,1850638397829,0,10991898624090,[(0, 2903346057)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,479,511]⟩] [⟨3,1847735051772,0,10986091931976,[(2, 5806692114),(1, 5806692114)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2410781772573,0,10284773744203,[(1, -1120286749488)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2407878426516,0,12666522056208,[(5, 8710038171),(3, -1680430124232)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4172353133255,0,21614769435181,[(3, -6973854244449)],[11,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4732496507999,0,26745911082496,[(11, -2240573498976),(7, -9298472325932)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,247788196970,0,3795793017394,[(5, 6488980726809)],[21,23,31,53,55,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,244884850913,0,4014547753796,[(21, 11613384228),(7, 8651974302412)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2569502932396,0,16098374402473,[(23, -11623090407415),(15, 10814967878015)],[31,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2177510305886,0,11514681453058,[(5, 699814400061)],[37,39,47,53,55,63,111,127,175,191,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,2174606959829,0,13663158298376,[(37, 11613384228),(7, 933085866748)],[39,47,55,63,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4499225041312,0,29606429164885,[(39, -11623090407415),(15, 1166357333435)],[47,63,111,127,175,191,239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,14516730283,0,2862707150646,[(37, 8651974302412),(21, 933085866748)],[53,55,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,11613384226,0,2848190420361,[(53, 14516730285),(39, 10814967878015),(23, 1166357333435)],[55,63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2336231465709,0,16795898909259,[(55, -13947708488898),(47, 12977961453618),(31, 1399628800122)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨17,1841928359660,0,12293070340801,[(11, 9321699094380)],[75,79,95,111,127,203,207,223,239,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2402071734404,0,15093787214521,[(75, -2800716873720),(15, 11652123867975)],[79,95,111,127,207,223,239,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,239078158801,0,2115825760903,[(79, 12977961453618),(31, 13982548641570)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2168800267717,0,15623880523315,[(79, 1399628800122),(47, 13982548641570)],[111,127,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5806692114,0,482925494094,[(111, 15140955029221),(95, 1632900266809),(63, 16312973415165)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,4603018398323,0,29023437506371,[(11, -1722661060272)],[139,143,159,175,191,203,207,223,239,255,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,5163161773067,0,34714722528430,[(139, -2800716873720),(15, -2153326325340)],[143,159,175,191,207,223,239,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,3000168197464,0,21904192272804,[(143, 12977961453618),(31, -2583991590408)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4929890306380,0,37545169634627,[(143, 1399628800122),(47, -2583991590408)],[175,191,239,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2766896730777,0,22571645803398,[(175, 15140955029221),(159, 1632900266809),(63, -3014656855476)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨27,2272593624728,0,17371313638396,[(139, 11652123867975),(75, -2153326325340)],[203,207,223,239,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,2832736999472,0,20732173886860,[(203, -3360860248464),(143, 13982548641570),(79, -2583991590408)],[207,223,239,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,669743423869,0,5591218857639,[(207, 15140955029221),(159, 16312973415165),(95, -3014656855476)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,2599465532785,0,21232196219462,[(207, 1632900266809),(175, 16312973415165),(111, -3014656855476)],[239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,436471957182,0,3928247614638,[(239, 17303948604824),(223, 1866171733496),(191, 18643398188760),(127, -3445322120544)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨32,233271466687,0,2099443200183,[(223, 3491775657456)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 2099443200183),(255, 3928247614638)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,479]⟩
def initial : Sparse.Cells := [(33, 270, 772249287071898),(32, 50, -8396236407754),(31, 220, -188541111749858),(30, 50, -742604430866194),(29, 50, -182985019280554),(28, 18, -306490946208831),(27, 4, -60616724896406),(26, 60, -1077472778458690),(25, 16, -459246793889315),(24, 16, -301009580958203),(23, 7, -201668325476291),(22, 2, -50851520145490),(21, 60, -55869464153380),(20, 16, -219031960525634),(19, 16, -60794747594522),(18, 7, -110552354200412),(17, 2, -28762799836186),(16, 28, -501187696394324),(15, 10, -80057916745232),(14, 2, -18936821123222),(13, 9, -244119945700206),(12, 4, -69010630781060),(11, 1, -17155523809565),(10, 9, -166931061343566),(9, 4, -40064799147320),(8, 1, -11366357482817),(7, 5, -134448739956661),(6, 2, -47406198024946),(5, 3, -54665977955967),(4, 1, -17855338209626),(3, 2, -33458489536048),(2, 1, -16735051460138),(1, 1, -16735051460138),(0, 1, -16737954806195)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,20,[]⟩,⟨5,58,[]⟩,⟨7,10,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨21,43,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨37,12,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,11,[]⟩]
def batchB012 : List Choice := [⟨55,3,[]⟩,⟨63,0,[]⟩,⟨75,5,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB012))⟩
end NOTTKernel.R08109

namespace NOTTKernel.R08109
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08109

namespace NOTTKernel.R08109
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08109

namespace NOTTKernel.R08109
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08109

namespace NOTTKernel.R08109
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08109

namespace NOTTKernel.R08109
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08109

namespace NOTTKernel.R08109
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08109

namespace NOTTKernel.R08109
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB012))
end NOTTKernel.R08109

namespace NOTTKernel.R08109
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,11,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08109
