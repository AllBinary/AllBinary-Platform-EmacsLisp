;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.midlet

(defclass DemoGameMidlet (GameMidlet)
  ())

    
(defun DemoGameMidlet.jnew_1 (l_clientInformationFactory)
  (let ((this (make-instance 'DemoGameMidlet)))
    (DemoGameMidlet.jinit_1 this l_clientInformationFactory)
    this))

(defun DemoGameMidlet.jinit_1 (this l_clientInformationFactory)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameMidlet" 1 this l_clientInformationFactory) nil)))
  this)

    
(unless (fboundp 'jm_isContinue_0) (cl-defgeneric jm_isContinue_0 (this)))
(cl-defmethod jm_isContinue_0 ((this DemoGameMidlet))
  (let (l_hashtable)
    (cl-block jreturn
        (setf l_hashtable (jm_getStartStateHashtable_0 this))
        (if (and (not (null l_hashtable)) (> (jm_size_0 l_hashtable) 0))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getHighestLevel_0) (cl-defgeneric jm_getHighestLevel_0 (this)))
(cl-defmethod jm_getHighestLevel_0 ((this DemoGameMidlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 1))))

    
(unless (fboundp 'jm_createDemoGameCanvasRunnableInterface_0) (cl-defgeneric jm_createDemoGameCanvasRunnableInterface_0 (this)))
(cl-defmethod jm_createDemoGameCanvasRunnableInterface_0 ((this DemoGameMidlet))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CREATE))
        (cl-return-from jreturn (NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE)))))

    
(unless (fboundp 'jm_createGameCanvasRunnable_1) (cl-defgeneric jm_createGameCanvasRunnable_1 (this p1)))
(cl-defmethod jm_createGameCanvasRunnable_1 ((this DemoGameMidlet) l_allBinaryGameLayerManager)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "Exception" (slot-value (JR.lexicalField this 'f_commonStrings) 'f_NOT_IMPLEMENTED))))))

    
(unless (fboundp 'jm_createGameCanvasRunnableInterface_0) (cl-defgeneric jm_createGameCanvasRunnableInterface_0 (this)))
(cl-defmethod jm_createGameCanvasRunnableInterface_0 ((this DemoGameMidlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createGameCanvasRunnable_1 this (jm_createGameLayerManager_0 this))))))

    
(unless (fboundp 'jm_demoSetup_0) (cl-defgeneric jm_demoSetup_0 (this)))
(cl-defmethod jm_demoSetup_0 ((this DemoGameMidlet))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_postDemoSetup_0) (cl-defgeneric jm_postDemoSetup_0 (this)))
(cl-defmethod jm_postDemoSetup_0 ((this DemoGameMidlet))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setDemo_0) (cl-defgeneric jm_setDemo_0 (this)))
(cl-defmethod jm_setDemo_0 ((this DemoGameMidlet))
  (let (l_progressCanvas)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "setDemo")
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (jm_start_0 l_progressCanvas)
        (jm_runTask_1 (PrimaryThreadPool.jm_getInstance_0) (DemoRunnable.jnew_1 this)))))

    
(unless (fboundp 'jm_createGame_0) (cl-defgeneric jm_createGame_0 (this)))
(cl-defmethod jm_createGame_0 ((this DemoGameMidlet))
  (let (l_CREATE_GAME l_progressCanvas l_hashtable)
    (cl-block jreturn
        (setf l_CREATE_GAME "createGame")
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this l_CREATE_GAME)
        (setf l_progressCanvas (ProgressCanvasFactory.jm_getInstance_0))
        (jm_start_0 l_progressCanvas)
        (setf l_hashtable (jm_getStartStateHashtable_0 this))
        (jm_setStartStateHashtable_1 this (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE))
        (jm_runTask_1 (PrimaryThreadPool.jm_getInstance_0) (CreateGameRunnable.jnew_2 this l_hashtable))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this l_CREATE_GAME))))

    
(unless (fboundp 'jm_isReady_0) (cl-defgeneric jm_isReady_0 (this)))
(cl-defmethod jm_isReady_0 ((this DemoGameMidlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))
(JR.inheritStatics "DemoGameMidlet" "GameMidlet")


(JR.classPackage "DemoGameMidlet" "org.allbinary.game.midlet")

