0x22a6dd37c:  pacibsp
0x22a6dd380:  stp	x20, x19, [sp, #-32]!
0x22a6dd384:  stp	x29, x30, [sp, #16]
0x22a6dd388:  add	x29, sp, #16                    ; =16
0x22a6dd38c:  mov	x19, x0
0x22a6dd390:  adrp	x8, #1170444288 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6dd394:  ldr	x8, [x8, #496]
0x22a6dd398:  cmn	x8, #1                          ; =1
0x22a6dd39c:  b.ne	#1488 ; -> 0x22a6dd96c _Filter8tapH_chroma_neon64+0x5bb38
0x22a6dd3a0:  adrp	x8, #1170444288 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6dd3a4:  ldr	w9, [x8, #508]
0x22a6dd3a8:  cmp	w9, #13                         ; =13
0x22a6dd3ac:  b.lo	#120 ; -> 0x22a6dd424 _Filter8tapH_chroma_neon64+0x5b5f0
0x22a6dd3b0:  mov	w0, #30256
0x22a6dd3b4:  movk	w0, #9784, lsl #16
0x22a6dd3b8:  mov	w8, #26159
0x22a6dd3bc:  movk	w8, #12152, lsl #16
0x22a6dd3c0:  cmp	w19, w8
0x22a6dd3c4:  b.le	#292 ; -> 0x22a6dd4e8 _Filter8tapH_chroma_neon64+0x5b6b4
0x22a6dd3c8:  mov	w8, #26994
0x22a6dd3cc:  movk	w8, #26724, lsl #16
0x22a6dd3d0:  cmp	w19, w8
0x22a6dd3d4:  b.le	#428 ; -> 0x22a6dd580 _Filter8tapH_chroma_neon64+0x5b74c
0x22a6dd3d8:  mov	w8, #13363
0x22a6dd3dc:  movk	w8, #30822, lsl #16
0x22a6dd3e0:  cmp	w19, w8
0x22a6dd3e4:  b.le	#652 ; -> 0x22a6dd670 _Filter8tapH_chroma_neon64+0x5b83c
0x22a6dd3e8:  mov	w8, #30255
0x22a6dd3ec:  movk	w8, #31800, lsl #16
0x22a6dd3f0:  cmp	w19, w8
0x22a6dd3f4:  b.le	#1064 ; -> 0x22a6dd81c _Filter8tapH_chroma_neon64+0x5b9e8
0x22a6dd3f8:  mov	w8, #30256
0x22a6dd3fc:  movk	w8, #31800, lsl #16
0x22a6dd400:  cmp	w19, w8
0x22a6dd404:  b.eq	#1372 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd408:  mov	w8, #26160
0x22a6dd40c:  movk	w8, #31864, lsl #16
0x22a6dd410:  cmp	w19, w8
0x22a6dd414:  b.eq	#1188 ; -> 0x22a6dd8b8 _Filter8tapH_chroma_neon64+0x5ba84
0x22a6dd418:  mov	w8, #30256
0x22a6dd41c:  movk	w8, #31864, lsl #16
0x22a6dd420:  b	#720 ; -> 0x22a6dd6f0 _Filter8tapH_chroma_neon64+0x5b8bc
0x22a6dd424:  ldr	w8, [x8, #508]
0x22a6dd428:  cmp	w8, #11                         ; =11
0x22a6dd42c:  b.lo	#104 ; -> 0x22a6dd494 _Filter8tapH_chroma_neon64+0x5b660
0x22a6dd430:  mov	w8, #26160
0x22a6dd434:  movk	w8, #23864, lsl #16
0x22a6dd438:  orr	w9, w8, #0x1000
0x22a6dd43c:  mov	w10, #30255
0x22a6dd440:  movk	w10, #23416, lsl #16
0x22a6dd444:  cmp	w19, w10
0x22a6dd448:  b.le	#372 ; -> 0x22a6dd5bc _Filter8tapH_chroma_neon64+0x5b788
0x22a6dd44c:  mov	w10, #30255
0x22a6dd450:  movk	w10, #23864, lsl #16
0x22a6dd454:  cmp	w19, w10
0x22a6dd458:  b.le	#728 ; -> 0x22a6dd730 _Filter8tapH_chroma_neon64+0x5b8fc
0x22a6dd45c:  mov	w8, #12847
0x22a6dd460:  movk	w8, #30772, lsl #16
0x22a6dd464:  cmp	w19, w8
0x22a6dd468:  b.gt	#480 ; -> 0x22a6dd648 _Filter8tapH_chroma_neon64+0x5b814
0x22a6dd46c:  mov	w8, #30256
0x22a6dd470:  movk	w8, #23864, lsl #16
0x22a6dd474:  mov	x0, x9
0x22a6dd478:  cmp	w19, w8
0x22a6dd47c:  b.eq	#1252 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd480:  mov	w8, #30260
0x22a6dd484:  movk	w8, #23864, lsl #16
0x22a6dd488:  cmp	w19, w8
0x22a6dd48c:  b.ne	#1136 ; -> 0x22a6dd8fc _Filter8tapH_chroma_neon64+0x5bac8
0x22a6dd490:  b	#860 ; -> 0x22a6dd7ec _Filter8tapH_chroma_neon64+0x5b9b8
0x22a6dd494:  mov	w8, #30255
0x22a6dd498:  movk	w8, #23416, lsl #16
0x22a6dd49c:  cmp	w19, w8
0x22a6dd4a0:  b.le	#356 ; -> 0x22a6dd604 _Filter8tapH_chroma_neon64+0x5b7d0
0x22a6dd4a4:  mov	w8, #26994
0x22a6dd4a8:  movk	w8, #26724, lsl #16
0x22a6dd4ac:  cmp	w19, w8
0x22a6dd4b0:  b.gt	#392 ; -> 0x22a6dd638 _Filter8tapH_chroma_neon64+0x5b804
0x22a6dd4b4:  mov	w8, #30256
0x22a6dd4b8:  movk	w8, #23416, lsl #16
0x22a6dd4bc:  cmp	w19, w8
0x22a6dd4c0:  b.eq	#688 ; -> 0x22a6dd770 _Filter8tapH_chroma_neon64+0x5b93c
0x22a6dd4c4:  mov	w8, #26160
0x22a6dd4c8:  movk	w8, #23864, lsl #16
0x22a6dd4cc:  cmp	w19, w8
0x22a6dd4d0:  b.eq	#788 ; -> 0x22a6dd7e4 _Filter8tapH_chroma_neon64+0x5b9b0
0x22a6dd4d4:  mov	w8, #26160
0x22a6dd4d8:  movk	w8, #23928, lsl #16
0x22a6dd4dc:  cmp	w19, w8
0x22a6dd4e0:  b.ne	#1052 ; -> 0x22a6dd8fc _Filter8tapH_chroma_neon64+0x5bac8
0x22a6dd4e4:  b	#384 ; -> 0x22a6dd664 _Filter8tapH_chroma_neon64+0x5b830
0x22a6dd4e8:  mov	w8, #30255
0x22a6dd4ec:  movk	w8, #9848, lsl #16
0x22a6dd4f0:  cmp	w19, w8
0x22a6dd4f4:  b.gt	#72 ; -> 0x22a6dd53c _Filter8tapH_chroma_neon64+0x5b708
0x22a6dd4f8:  mov	w8, #12343
0x22a6dd4fc:  movk	w8, #9804, lsl #16
0x22a6dd500:  cmp	w19, w8
0x22a6dd504:  b.gt	#408 ; -> 0x22a6dd69c _Filter8tapH_chroma_neon64+0x5b868
0x22a6dd508:  mov	w8, #30255
0x22a6dd50c:  movk	w8, #9784, lsl #16
0x22a6dd510:  cmp	w19, w8
0x22a6dd514:  b.gt	#812 ; -> 0x22a6dd840 _Filter8tapH_chroma_neon64+0x5ba0c
0x22a6dd518:  mov	w8, #26160
0x22a6dd51c:  movk	w8, #9784, lsl #16
0x22a6dd520:  cmp	w19, w8
0x22a6dd524:  b.eq	#992 ; -> 0x22a6dd904 _Filter8tapH_chroma_neon64+0x5bad0
0x22a6dd528:  mov	w8, #26164
0x22a6dd52c:  movk	w8, #9784, lsl #16
0x22a6dd530:  cmp	w19, w8
0x22a6dd534:  b.ne	#968 ; -> 0x22a6dd8fc _Filter8tapH_chroma_neon64+0x5bac8
0x22a6dd538:  b	#1052 ; -> 0x22a6dd954 _Filter8tapH_chroma_neon64+0x5bb20
0x22a6dd53c:  mov	w8, #26159
0x22a6dd540:  movk	w8, #11640, lsl #16
0x22a6dd544:  cmp	w19, w8
0x22a6dd548:  b.gt	#384 ; -> 0x22a6dd6c8 _Filter8tapH_chroma_neon64+0x5b894
0x22a6dd54c:  mov	w8, #26159
0x22a6dd550:  movk	w8, #11576, lsl #16
0x22a6dd554:  cmp	w19, w8
0x22a6dd558:  b.gt	#788 ; -> 0x22a6dd86c _Filter8tapH_chroma_neon64+0x5ba38
0x22a6dd55c:  mov	w8, #30256
0x22a6dd560:  movk	w8, #9848, lsl #16
0x22a6dd564:  cmp	w19, w8
0x22a6dd568:  b.eq	#400 ; -> 0x22a6dd6f8 _Filter8tapH_chroma_neon64+0x5b8c4
0x22a6dd56c:  mov	w8, #30260
0x22a6dd570:  movk	w8, #9848, lsl #16
0x22a6dd574:  cmp	w19, w8
0x22a6dd578:  b.ne	#900 ; -> 0x22a6dd8fc _Filter8tapH_chroma_neon64+0x5bac8
0x22a6dd57c:  b	#960 ; -> 0x22a6dd93c _Filter8tapH_chroma_neon64+0x5bb08
0x22a6dd580:  mov	w8, #13413
0x22a6dd584:  movk	w8, #13364, lsl #16
0x22a6dd588:  cmp	w19, w8
0x22a6dd58c:  b.gt	#376 ; -> 0x22a6dd704 _Filter8tapH_chroma_neon64+0x5b8d0
0x22a6dd590:  mov	w8, #12389
0x22a6dd594:  movk	w8, #13362, lsl #16
0x22a6dd598:  cmp	w19, w8
0x22a6dd59c:  b.gt	#832 ; -> 0x22a6dd8dc _Filter8tapH_chroma_neon64+0x5baa8
0x22a6dd5a0:  mov	w8, #26160
0x22a6dd5a4:  movk	w8, #12152, lsl #16
0x22a6dd5a8:  cmp	w19, w8
0x22a6dd5ac:  b.eq	#780 ; -> 0x22a6dd8b8 _Filter8tapH_chroma_neon64+0x5ba84
0x22a6dd5b0:  mov	w8, #30256
0x22a6dd5b4:  movk	w8, #12152, lsl #16
0x22a6dd5b8:  b	#312 ; -> 0x22a6dd6f0 _Filter8tapH_chroma_neon64+0x5b8bc
0x22a6dd5bc:  mov	w10, #13429
0x22a6dd5c0:  movk	w10, #13364, lsl #16
0x22a6dd5c4:  cmp	w19, w10
0x22a6dd5c8:  b.gt	#440 ; -> 0x22a6dd780 _Filter8tapH_chroma_neon64+0x5b94c
0x22a6dd5cc:  mov	w10, #12390
0x22a6dd5d0:  movk	w10, #13362, lsl #16
0x22a6dd5d4:  mov	w0, #26160
0x22a6dd5d8:  movk	w0, #23864, lsl #16
0x22a6dd5dc:  cmp	w19, w10
0x22a6dd5e0:  b.eq	#896 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd5e4:  mov	w10, #12406
0x22a6dd5e8:  movk	w10, #13362, lsl #16
0x22a6dd5ec:  mov	x0, x9
0x22a6dd5f0:  cmp	w19, w10
0x22a6dd5f4:  b.eq	#876 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd5f8:  mov	w9, #13414
0x22a6dd5fc:  movk	w9, #13364, lsl #16
0x22a6dd600:  b	#352 ; -> 0x22a6dd760 _Filter8tapH_chroma_neon64+0x5b92c
0x22a6dd604:  mov	w8, #12343
0x22a6dd608:  movk	w8, #19504, lsl #16
0x22a6dd60c:  cmp	w19, w8
0x22a6dd610:  b.le	#436 ; -> 0x22a6dd7c4 _Filter8tapH_chroma_neon64+0x5b990
0x22a6dd614:  mov	w8, #12344
0x22a6dd618:  movk	w8, #19504, lsl #16
0x22a6dd61c:  cmp	w19, w8
0x22a6dd620:  b.eq	#452 ; -> 0x22a6dd7e4 _Filter8tapH_chroma_neon64+0x5b9b0
0x22a6dd624:  mov	w8, #12592
0x22a6dd628:  movk	w8, #19504, lsl #16
0x22a6dd62c:  cmp	w19, w8
0x22a6dd630:  b.eq	#52 ; -> 0x22a6dd664 _Filter8tapH_chroma_neon64+0x5b830
0x22a6dd634:  b	#372 ; -> 0x22a6dd7a8 _Filter8tapH_chroma_neon64+0x5b974
0x22a6dd638:  mov	w8, #26995
0x22a6dd63c:  movk	w8, #26724, lsl #16
0x22a6dd640:  cmp	w19, w8
0x22a6dd644:  b.eq	#32 ; -> 0x22a6dd664 _Filter8tapH_chroma_neon64+0x5b830
0x22a6dd648:  mov	w8, #12848
0x22a6dd64c:  movk	w8, #30772, lsl #16
0x22a6dd650:  cmp	w19, w8
0x22a6dd654:  b.eq	#284 ; -> 0x22a6dd770 _Filter8tapH_chroma_neon64+0x5b93c
0x22a6dd658:  mov	w8, #12848
0x22a6dd65c:  movk	w8, #30822, lsl #16
0x22a6dd660:  b	#336 ; -> 0x22a6dd7b0 _Filter8tapH_chroma_neon64+0x5b97c
0x22a6dd664:  mov	w0, #26160
0x22a6dd668:  movk	w0, #23928, lsl #16
0x22a6dd66c:  b	#756 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd670:  mov	w8, #13363
0x22a6dd674:  movk	w8, #30772, lsl #16
0x22a6dd678:  cmp	w19, w8
0x22a6dd67c:  b.gt	#380 ; -> 0x22a6dd7f8 _Filter8tapH_chroma_neon64+0x5b9c4
0x22a6dd680:  mov	w8, #26995
0x22a6dd684:  movk	w8, #26724, lsl #16
0x22a6dd688:  cmp	w19, w8
0x22a6dd68c:  b.eq	#672 ; -> 0x22a6dd92c _Filter8tapH_chroma_neon64+0x5baf8
0x22a6dd690:  mov	w8, #12848
0x22a6dd694:  movk	w8, #30772, lsl #16
0x22a6dd698:  b	#88 ; -> 0x22a6dd6f0 _Filter8tapH_chroma_neon64+0x5b8bc
0x22a6dd69c:  mov	w8, #26159
0x22a6dd6a0:  movk	w8, #9848, lsl #16
0x22a6dd6a4:  cmp	w19, w8
0x22a6dd6a8:  b.gt	#480 ; -> 0x22a6dd888 _Filter8tapH_chroma_neon64+0x5ba54
0x22a6dd6ac:  mov	w8, #12344
0x22a6dd6b0:  movk	w8, #9804, lsl #16
0x22a6dd6b4:  cmp	w19, w8
0x22a6dd6b8:  b.eq	#656 ; -> 0x22a6dd948 _Filter8tapH_chroma_neon64+0x5bb14
0x22a6dd6bc:  mov	w8, #12592
0x22a6dd6c0:  movk	w8, #9804, lsl #16
0x22a6dd6c4:  b	#608 ; -> 0x22a6dd924 _Filter8tapH_chroma_neon64+0x5baf0
0x22a6dd6c8:  mov	w8, #26159
0x22a6dd6cc:  movk	w8, #12088, lsl #16
0x22a6dd6d0:  cmp	w19, w8
0x22a6dd6d4:  b.gt	#492 ; -> 0x22a6dd8c0 _Filter8tapH_chroma_neon64+0x5ba8c
0x22a6dd6d8:  mov	w8, #26160
0x22a6dd6dc:  movk	w8, #11640, lsl #16
0x22a6dd6e0:  cmp	w19, w8
0x22a6dd6e4:  b.eq	#468 ; -> 0x22a6dd8b8 _Filter8tapH_chroma_neon64+0x5ba84
0x22a6dd6e8:  mov	w8, #30256
0x22a6dd6ec:  movk	w8, #11640, lsl #16
0x22a6dd6f0:  cmp	w19, w8
0x22a6dd6f4:  b.ne	#520 ; -> 0x22a6dd8fc _Filter8tapH_chroma_neon64+0x5bac8
0x22a6dd6f8:  mov	w8, #26160
0x22a6dd6fc:  movk	w8, #9848, lsl #16
0x22a6dd700:  b	#120 ; -> 0x22a6dd778 _Filter8tapH_chroma_neon64+0x5b944
0x22a6dd704:  mov	w8, #12343
0x22a6dd708:  movk	w8, #19504, lsl #16
0x22a6dd70c:  cmp	w19, w8
0x22a6dd710:  b.gt	#508 ; -> 0x22a6dd90c _Filter8tapH_chroma_neon64+0x5bad8
0x22a6dd714:  mov	w8, #13414
0x22a6dd718:  movk	w8, #13364, lsl #16
0x22a6dd71c:  cmp	w19, w8
0x22a6dd720:  b.eq	#564 ; -> 0x22a6dd954 _Filter8tapH_chroma_neon64+0x5bb20
0x22a6dd724:  mov	w8, #13430
0x22a6dd728:  movk	w8, #13364, lsl #16
0x22a6dd72c:  b	#300 ; -> 0x22a6dd858 _Filter8tapH_chroma_neon64+0x5ba24
0x22a6dd730:  mov	w9, #30256
0x22a6dd734:  movk	w9, #23416, lsl #16
0x22a6dd738:  cmp	w19, w9
0x22a6dd73c:  b.eq	#52 ; -> 0x22a6dd770 _Filter8tapH_chroma_neon64+0x5b93c
0x22a6dd740:  mov	w9, #26160
0x22a6dd744:  movk	w9, #23864, lsl #16
0x22a6dd748:  mov	w0, #26160
0x22a6dd74c:  movk	w0, #23864, lsl #16
0x22a6dd750:  cmp	w19, w9
0x22a6dd754:  b.eq	#524 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd758:  mov	w9, #26164
0x22a6dd75c:  movk	w9, #23864, lsl #16
0x22a6dd760:  cmp	w19, w9
0x22a6dd764:  b.ne	#408 ; -> 0x22a6dd8fc _Filter8tapH_chroma_neon64+0x5bac8
0x22a6dd768:  add	w0, w8, #4                      ; =4
0x22a6dd76c:  b	#500 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd770:  mov	w8, #26160
0x22a6dd774:  movk	w8, #23416, lsl #16
0x22a6dd778:  orr	w0, w8, #0x1000
0x22a6dd77c:  b	#484 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd780:  mov	w8, #13430
0x22a6dd784:  movk	w8, #13364, lsl #16
0x22a6dd788:  cmp	w19, w8
0x22a6dd78c:  b.eq	#96 ; -> 0x22a6dd7ec _Filter8tapH_chroma_neon64+0x5b9b8
0x22a6dd790:  mov	w8, #12344
0x22a6dd794:  movk	w8, #19504, lsl #16
0x22a6dd798:  mov	w0, #26160
0x22a6dd79c:  movk	w0, #23864, lsl #16
0x22a6dd7a0:  cmp	w19, w8
0x22a6dd7a4:  b.eq	#444 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd7a8:  mov	w8, #26160
0x22a6dd7ac:  movk	w8, #23416, lsl #16
0x22a6dd7b0:  cmp	w19, w8
0x22a6dd7b4:  b.ne	#328 ; -> 0x22a6dd8fc _Filter8tapH_chroma_neon64+0x5bac8
0x22a6dd7b8:  mov	w0, #26160
0x22a6dd7bc:  movk	w0, #23416, lsl #16
0x22a6dd7c0:  b	#416 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd7c4:  mov	w8, #12390
0x22a6dd7c8:  movk	w8, #13362, lsl #16
0x22a6dd7cc:  cmp	w19, w8
0x22a6dd7d0:  b.eq	#396 ; -> 0x22a6dd95c _Filter8tapH_chroma_neon64+0x5bb28
0x22a6dd7d4:  mov	w8, #12406
0x22a6dd7d8:  movk	w8, #13362, lsl #16
0x22a6dd7dc:  mov	x0, x19
0x22a6dd7e0:  b	#276 ; -> 0x22a6dd8f4 _Filter8tapH_chroma_neon64+0x5bac0
0x22a6dd7e4:  mov	w0, #26160
0x22a6dd7e8:  b	#8 ; -> 0x22a6dd7f0 _Filter8tapH_chroma_neon64+0x5b9bc
0x22a6dd7ec:  mov	w0, #30260
0x22a6dd7f0:  movk	w0, #23864, lsl #16
0x22a6dd7f4:  b	#364 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd7f8:  mov	w8, #13364
0x22a6dd7fc:  movk	w8, #30772, lsl #16
0x22a6dd800:  cmp	w19, w8
0x22a6dd804:  b.eq	#312 ; -> 0x22a6dd93c _Filter8tapH_chroma_neon64+0x5bb08
0x22a6dd808:  mov	w8, #12848
0x22a6dd80c:  movk	w8, #30822, lsl #16
0x22a6dd810:  cmp	w19, w8
0x22a6dd814:  b.ne	#232 ; -> 0x22a6dd8fc _Filter8tapH_chroma_neon64+0x5bac8
0x22a6dd818:  b	#160 ; -> 0x22a6dd8b8 _Filter8tapH_chroma_neon64+0x5ba84
0x22a6dd81c:  mov	w8, #13364
0x22a6dd820:  movk	w8, #30822, lsl #16
0x22a6dd824:  cmp	w19, w8
0x22a6dd828:  b.eq	#128 ; -> 0x22a6dd8a8 _Filter8tapH_chroma_neon64+0x5ba74
0x22a6dd82c:  mov	w8, #26160
0x22a6dd830:  movk	w8, #31800, lsl #16
0x22a6dd834:  cmp	w19, w8
0x22a6dd838:  b.ne	#196 ; -> 0x22a6dd8fc _Filter8tapH_chroma_neon64+0x5bac8
0x22a6dd83c:  b	#200 ; -> 0x22a6dd904 _Filter8tapH_chroma_neon64+0x5bad0
0x22a6dd840:  mov	w8, #30256
0x22a6dd844:  movk	w8, #9784, lsl #16
0x22a6dd848:  cmp	w19, w8
0x22a6dd84c:  b.eq	#276 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd850:  mov	w8, #30260
0x22a6dd854:  movk	w8, #9784, lsl #16
0x22a6dd858:  cmp	w19, w8
0x22a6dd85c:  b.ne	#160 ; -> 0x22a6dd8fc _Filter8tapH_chroma_neon64+0x5bac8
0x22a6dd860:  mov	w0, #30260
0x22a6dd864:  movk	w0, #9784, lsl #16
0x22a6dd868:  b	#248 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd86c:  mov	w8, #26160
0x22a6dd870:  movk	w8, #11576, lsl #16
0x22a6dd874:  cmp	w19, w8
0x22a6dd878:  b.eq	#140 ; -> 0x22a6dd904 _Filter8tapH_chroma_neon64+0x5bad0
0x22a6dd87c:  mov	w8, #30256
0x22a6dd880:  movk	w8, #11576, lsl #16
0x22a6dd884:  b	#112 ; -> 0x22a6dd8f4 _Filter8tapH_chroma_neon64+0x5bac0
0x22a6dd888:  mov	w8, #26160
0x22a6dd88c:  movk	w8, #9848, lsl #16
0x22a6dd890:  cmp	w19, w8
0x22a6dd894:  b.eq	#36 ; -> 0x22a6dd8b8 _Filter8tapH_chroma_neon64+0x5ba84
0x22a6dd898:  mov	w8, #26164
0x22a6dd89c:  movk	w8, #9848, lsl #16
0x22a6dd8a0:  cmp	w19, w8
0x22a6dd8a4:  b.ne	#88 ; -> 0x22a6dd8fc _Filter8tapH_chroma_neon64+0x5bac8
0x22a6dd8a8:  mov	w8, #26160
0x22a6dd8ac:  movk	w8, #9848, lsl #16
0x22a6dd8b0:  orr	w0, w8, #0x4
0x22a6dd8b4:  b	#172 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd8b8:  mov	w0, #26160
0x22a6dd8bc:  b	#132 ; -> 0x22a6dd940 _Filter8tapH_chroma_neon64+0x5bb0c
0x22a6dd8c0:  mov	w8, #26160
0x22a6dd8c4:  movk	w8, #12088, lsl #16
0x22a6dd8c8:  cmp	w19, w8
0x22a6dd8cc:  b.eq	#56 ; -> 0x22a6dd904 _Filter8tapH_chroma_neon64+0x5bad0
0x22a6dd8d0:  mov	w8, #30256
0x22a6dd8d4:  movk	w8, #12088, lsl #16
0x22a6dd8d8:  b	#28 ; -> 0x22a6dd8f4 _Filter8tapH_chroma_neon64+0x5bac0
0x22a6dd8dc:  mov	w8, #12390
0x22a6dd8e0:  movk	w8, #13362, lsl #16
0x22a6dd8e4:  cmp	w19, w8
0x22a6dd8e8:  b.eq	#28 ; -> 0x22a6dd904 _Filter8tapH_chroma_neon64+0x5bad0
0x22a6dd8ec:  mov	w8, #12406
0x22a6dd8f0:  movk	w8, #13362, lsl #16
0x22a6dd8f4:  cmp	w19, w8
0x22a6dd8f8:  b.eq	#104 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd8fc:  mov	w0, #0
0x22a6dd900:  b	#96 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd904:  sub	w0, w0, #1, lsl #12             ; =4096
0x22a6dd908:  b	#88 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd90c:  mov	w8, #12344
0x22a6dd910:  movk	w8, #19504, lsl #16
0x22a6dd914:  cmp	w19, w8
0x22a6dd918:  b.eq	#48 ; -> 0x22a6dd948 _Filter8tapH_chroma_neon64+0x5bb14
0x22a6dd91c:  mov	w8, #12592
0x22a6dd920:  movk	w8, #19504, lsl #16
0x22a6dd924:  cmp	w19, w8
0x22a6dd928:  b.ne	#-44 ; -> 0x22a6dd8fc _Filter8tapH_chroma_neon64+0x5bac8
0x22a6dd92c:  mov	w8, #12344
0x22a6dd930:  movk	w8, #9804, lsl #16
0x22a6dd934:  add	w0, w8, #248                    ; =248
0x22a6dd938:  b	#40 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd93c:  mov	w0, #30260
0x22a6dd940:  movk	w0, #9848, lsl #16
0x22a6dd944:  b	#28 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd948:  mov	w0, #12344
0x22a6dd94c:  movk	w0, #9804, lsl #16
0x22a6dd950:  b	#16 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd954:  sub	w0, w0, #4092                   ; =4092
0x22a6dd958:  b	#8 ; -> 0x22a6dd960 _Filter8tapH_chroma_neon64+0x5bb2c
0x22a6dd95c:  mov	x0, x19
0x22a6dd960:  ldp	x29, x30, [sp, #16]
0x22a6dd964:  ldp	x20, x19, [sp], #32
0x22a6dd968:  retab
0x22a6dd96c:  adrp	x0, #1170444288 ; @ 0x270316000 LRPBufferFillMetal+0x908
0x22a6dd970:  add	x0, x0, #496                    ; =496
0x22a6dd974:  adrp	x16, #-221184 ; @ 0x22a6a7000 _Filter8tapH_chroma_neon64+0x251cc
0x22a6dd978:  add	x16, x16, #3064                 ; =3064
0x22a6dd97c:  paciza	x16
0x22a6dd980:  mov	x2, x16
0x22a6dd984:  mov	x1, #0
0x22a6dd988:  bl	#94389048 ; -> 0x2300e1cc0 _atof_stub+0x30
0x22a6dd98c:  b	#-1516 ; -> 0x22a6dd3a0 _Filter8tapH_chroma_neon64+0x5b56c
