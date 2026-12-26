import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,47,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041654811745,[],[[191934456459500000,4,6,7],[40403277177030000,7,7,8],[40403277177030000000,25,8,100,943],[46283124160000000,1,0],[46283124160000000,1,1],[46283124160000000,1,2],[46283124160000000,1,3],[46283124160000000,1,4],[46283124160000000,1,5],[46283124160000000,1,6],[46283124160000000,1,7],[46283124160000000,1,8]]⟩
def wire : List Int := (([9,1,-34589546183154,33,0,0,0,4081982529444,0,0,1,1,1,4077354217028,0,1,0,4628312416,2,1,1,4077354217028,0,1,0,4628312416,3,2,1,5076949358848,0,2,2,-1999190283640,1,-1999190283640,5,2,1,4072725904612,0,1,1,9256624832,7,3,1,5072321046432] ++ ([0,2,5,-2998785425460,3,13884937248,11,3,1,5072321046432,0,1,3,13884937248,15,4,1,5067692734016,0,2,11,18513249664,7,18513249664,21,3,1,4068097592196,0,1,5,13884937248,23,4,1,5207421018319,0,2,21,-4557293704492,7,-540399887548,31,5,1,5202792705903,0,2] ++ [23,23141562080,15,-675499859435,47,5,1,5202792705903,0,1,15,-675499859435,63,6,1,5337892677790,0,2,47,-810599831322,31,-810599831322,87,5,1,3143719857006,0,1,23,10318505806565,95,6,1,3139091544590,0,2,87,27769874496,31,12382206967878,127,7,1,3274191516477,0,2,95,-945699803209])) ++ (([63,14445908129191,175,6,1,1933229501842,0,1,47,19617379224366,191,7,1,2068329473729,0,2,175,-945699803209,63,22886942428427,255,8,1,4628312416,0,2,191,16509609290504,127,26156505632488,259,3,1,5072321046432,0,1,3,13884937248,263,4,1,5067692734016,0,2,259,18513249664,7,18513249664] ++ [267,4,1,5067692734016,0,2,259,18513249664,11,18513249664,271,5,1,5063064421600,0,3,267,23141562080,263,23141562080,15,23141562080,279,5,1,5202792705903,0,2,263,-675499859435,23,23141562080,287,6,1,5198164393487,0,3,279,27769874496,271,-810599831322,31,27769874496,303,6,1,5198164393487]) ++ ([0,2,271,-810599831322,47,27769874496,319,7,1,5333264365374,0,3,303,-945699803209,287,-945699803209,63,32398186912,343,6,1,3139091544590,0,2,279,12382206967878,87,27769874496,351,7,1,3134463232174,0,3,343,32398186912,287,14445908129191,95,32398186912,383,8,1,3269563204061,0,3,351,-1080799775096] ++ [319,16509609290504,127,37026499328,431,7,1,1928601189426,0,2,303,22886942428427,175,32398186912,447,8,1,2063701161313,0,3,431,-1080799775096,319,26156505632488,191,37026499328,511,9,1,0,0,3,447,18573310451817,383,29426068836549,255,41654811744])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,259,263,267,271,279,287,303,319,343,351,383,431,447,511],33,511,-34589546183154,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4081982529444,0,31069212492088,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,259,263,267,271,279,287,303,319,343,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,4077354217028,0,31064584179672,[(0, 4628312416)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,259,263,267,271,279,287,303,319,343,351,383,431,447,511]⟩] [⟨2,4077354217028,0,32580651567242,[(0, 4628312416)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,259,263,267,271,279,287,303,319,343,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5076949358848,0,34579841850882,[(2, -1999190283640),(1, -1999190283640)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,259,263,267,271,279,287,303,319,343,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4072725904612,0,31055327554840,[(1, 9256624832)],[5,7,15,21,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5072321046432,0,34565956913634,[(5, -2998785425460),(3, 13884937248)],[7,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,5072321046432,0,34565956913634,[(3, 13884937248)],[11,15,31,47,63,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5067692734016,0,34547443663970,[(11, 18513249664),(7, 18513249664)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,4068097592196,0,31041442617592,[(5, 13884937248)],[21,23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5207421018319,0,35598736322084,[(21, -4557293704492),(7, -540399887548)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,5202792705903,0,37634667608901,[(23, 23141562080),(15, -675499859435)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,5202792705903,0,35222943523405,[(15, -675499859435)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,5337892677790,0,39438206530675,[(47, -810599831322),(31, -810599831322)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3143719857006,0,25280230515519,[(23, 10318505806565)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3139091544590,0,25252460641023,[(87, 27769874496),(31, 12382206967878)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,3274191516477,0,26198160444232,[(95, -945699803209),(63, 14445908129191)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨16,1933229501842,0,15605564299039,[(47, 19617379224366)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2068329473729,0,16551264102248,[(175, -945699803209),(63, 22886942428427)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,4628312416,0,41654811744,[(191, 16509609290504),(127, 26156505632488)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,5072321046432,0,39610508085570,[(3, 13884937248)],[259,263,267,271,279,287,303,319,343,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,5067692734016,0,39591994835906,[(259, 18513249664),(7, 18513249664)],[263,271,279,287,303,319,343,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,5067692734016,0,39591994835906,[(259, 18513249664),(11, 18513249664)],[267,271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,5063064421600,0,39568853273826,[(267, 23141562080),(263, 23141562080),(15, 23141562080)],[271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,5202792705903,0,40759874216243,[(263, -675499859435),(23, 23141562080)],[279,287,319,343,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,5198164393487,0,42791177190644,[(279, 27769874496),(271, -810599831322),(31, 27769874496)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,5198164393487,0,40379453105148,[(271, -810599831322),(47, 27769874496)],[303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,5333264365374,0,44729816084305,[(303, -945699803209),(287, -945699803209),(63, 32398186912)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨27,3139091544590,0,28377667248365,[(279, 12382206967878),(87, 27769874496)],[343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,3134463232174,0,28345269061453,[(343, 32398186912),(287, 14445908129191),(95, 32398186912)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,3269563204061,0,29426068836549,[(351, -1080799775096),(319, 16509609290504),(127, 37026499328)],[383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨30,1928601189426,0,17492510676721,[(303, 22886942428427),(175, 32398186912)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,2063701161313,0,18573310451817,[(431, -1080799775096),(319, 26156505632488),(191, 37026499328)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨32,0,0,0,[(447, 18573310451817),(383, 29426068836549),(255, 41654811744)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,259,263,267,271,279,287,303,319,343,351,383,431,447]⟩
def initial : Sparse.Cells := [(32, 304, 1365168657834671),(31, 108, -1499006313528067),(30, 24, -365797704830883),(29, 150, -3582945022568508),(28, 58, -1412417402667544),(27, 13, -337133066468115),(26, 65, -2497789562859764),(25, 19, -711758225438645),(24, 32, -1201262682725138),(23, 9, -338502869121841),(22, 14, -513408404583876),(21, 4, -146206839869864),(20, 5, -183762773291566),(19, 2, -73140446434260),(18, 46, 25376018312436),(17, 19, -310356220834068),(16, 5, -89053376466911),(15, 27, -684175989450248),(14, 13, -337133066468115),(13, 4, -110181139555160),(12, 14, -536991539349090),(11, 5, -187140272588741),(10, 9, -338502869121841),(9, 4, -151455162781420),(8, 1, -34561776308658),(7, 5, -183762773291566),(6, 2, -73140446434260),(5, 3, -110714893105626),(4, 1, -34575661245906),(3, 2, -73168216308756),(2, 1, -34584917870738),(1, 1, -34584917870738),(0, 1, -34589546183154)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07217

namespace NOTTKernel.R07217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07217

namespace NOTTKernel.R07217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07217

namespace NOTTKernel.R07217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07217

namespace NOTTKernel.R07217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07217

namespace NOTTKernel.R07217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07217

namespace NOTTKernel.R07217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,47,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07217
