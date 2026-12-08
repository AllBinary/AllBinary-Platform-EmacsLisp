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
;;;; package org.allbinary.game.displayable.canvas

(defclass GameCanvasRunnableInterface (JObject)
  ())

(JR.registerInterfaces (quote GameCanvasRunnableInterface) (quote (RunnableInterface PaintableInterface ItemStateListener GameStateCompositeInterface )))

(defun GameCanvasRunnableInterface.jnew_0 ()
  (let ((this (make-instance 'GameCanvasRunnableInterface)))
    (GameCanvasRunnableInterface.jinit_0 this)
    this))

(defun GameCanvasRunnableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getTitle_0) (cl-defgeneric jm_getTitle_0 (this)))
(cl-defmethod jm_getTitle_0 ((this GameCanvasRunnableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getTitle")))

    
(unless (fboundp 'jm_isInitialized_0) (cl-defgeneric jm_isInitialized_0 (this)))
(cl-defmethod jm_isInitialized_0 ((this GameCanvasRunnableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isInitialized")))

    
(unless (fboundp 'jm_isPaused_0) (cl-defgeneric jm_isPaused_0 (this)))
(cl-defmethod jm_isPaused_0 ((this GameCanvasRunnableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isPaused")))

    
(unless (fboundp 'jm_unPause_0) (cl-defgeneric jm_unPause_0 (this)))
(cl-defmethod jm_unPause_0 ((this GameCanvasRunnableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "unPause")))

    
(unless (fboundp 'jm_pause_0) (cl-defgeneric jm_pause_0 (this)))
(cl-defmethod jm_pause_0 ((this GameCanvasRunnableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "pause")))

    
(unless (fboundp 'jm_isHighScoreSubmitted_0) (cl-defgeneric jm_isHighScoreSubmitted_0 (this)))
(cl-defmethod jm_isHighScoreSubmitted_0 ((this GameCanvasRunnableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isHighScoreSubmitted")))

    
(unless (fboundp 'jm_setHighScoreSubmitted_1) (cl-defgeneric jm_setHighScoreSubmitted_1 (this p1)))
(cl-defmethod jm_setHighScoreSubmitted_1 ((this GameCanvasRunnableInterface) l_highScoreSubmitted)
  (JR.throw (JR.newException "AbstractMethodError" "setHighScoreSubmitted")))

    
(unless (fboundp 'jm_processGameOver_0) (cl-defgeneric jm_processGameOver_0 (this)))
(cl-defmethod jm_processGameOver_0 ((this GameCanvasRunnableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "processGameOver")))

    
(unless (fboundp 'jm_isGameOver_0) (cl-defgeneric jm_isGameOver_0 (this)))
(cl-defmethod jm_isGameOver_0 ((this GameCanvasRunnableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isGameOver")))

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this GameCanvasRunnableInterface) l_cmdListener)
  (JR.throw (JR.newException "AbstractMethodError" "initCommands")))

    
(unless (fboundp 'jm_getCurrentStateHashtable_0) (cl-defgeneric jm_getCurrentStateHashtable_0 (this)))
(cl-defmethod jm_getCurrentStateHashtable_0 ((this GameCanvasRunnableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getCurrentStateHashtable")))

    
(unless (fboundp 'jm_getLoadStateHashtable_0) (cl-defgeneric jm_getLoadStateHashtable_0 (this)))
(cl-defmethod jm_getLoadStateHashtable_0 ((this GameCanvasRunnableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLoadStateHashtable")))

    
(unless (fboundp 'jm_setLoadStateHashtable_1) (cl-defgeneric jm_setLoadStateHashtable_1 (this p1)))
(cl-defmethod jm_setLoadStateHashtable_1 ((this GameCanvasRunnableInterface) l_hashtable)
  (JR.throw (JR.newException "AbstractMethodError" "setLoadStateHashtable")))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this GameCanvasRunnableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getType")))
(JR.inheritStatics "GameCanvasRunnableInterface" "RunnableInterface")
(JR.inheritStatics "GameCanvasRunnableInterface" "PaintableInterface")
(JR.inheritStatics "GameCanvasRunnableInterface" "ItemStateListener")
(JR.inheritStatics "GameCanvasRunnableInterface" "GameStateCompositeInterface")


(JR.classPackage "GameCanvasRunnableInterface" "org.allbinary.game.displayable.canvas")

