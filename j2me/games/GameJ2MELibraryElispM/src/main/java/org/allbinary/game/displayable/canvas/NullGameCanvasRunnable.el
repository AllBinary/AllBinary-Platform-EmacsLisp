;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass NullGameCanvasRunnable (JObject)
  ((f_gameStateFactory :initform nil)))

(JR.registerInterfaces (quote NullGameCanvasRunnable) (quote (GameCanvasRunnableInterface )))

(defvar NullGameCanvasRunnable.jcell_NULL_GAME_CANVAS_RUNNABLE :jnone)
(defun NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE ()
  (when (eq NullGameCanvasRunnable.jcell_NULL_GAME_CANVAS_RUNNABLE :jnone) (setq NullGameCanvasRunnable.jcell_NULL_GAME_CANVAS_RUNNABLE nil) (setq NullGameCanvasRunnable.jcell_NULL_GAME_CANVAS_RUNNABLE (NullGameCanvasRunnable.jnew_0)))
  NullGameCanvasRunnable.jcell_NULL_GAME_CANVAS_RUNNABLE)
(defun NullGameCanvasRunnable.jset_NULL_GAME_CANVAS_RUNNABLE (value) (setq NullGameCanvasRunnable.jcell_NULL_GAME_CANVAS_RUNNABLE value))
(gv-define-simple-setter NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE NullGameCanvasRunnable.jset_NULL_GAME_CANVAS_RUNNABLE)

(defun NullGameCanvasRunnable.jnew_0 ()
  (let ((this (make-instance 'NullGameCanvasRunnable)))
    (NullGameCanvasRunnable.jinit_0 this)
    this))

(defun NullGameCanvasRunnable.jinit_0 (this)
    (setf (slot-value this 'f_gameStateFactory) (GameStateFactory.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_getTitle_0) (cl-defgeneric jm_getTitle_0 (this)))
(cl-defmethod jm_getTitle_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_isInitialized_0) (cl-defgeneric jm_isInitialized_0 (this)))
(cl-defmethod jm_isInitialized_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isPaused_0) (cl-defgeneric jm_isPaused_0 (this)))
(cl-defmethod jm_isPaused_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_unPause_0) (cl-defgeneric jm_unPause_0 (this)))
(cl-defmethod jm_unPause_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_pause_0) (cl-defgeneric jm_pause_0 (this)))
(cl-defmethod jm_pause_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isHighScoreSubmitted_0) (cl-defgeneric jm_isHighScoreSubmitted_0 (this)))
(cl-defmethod jm_isHighScoreSubmitted_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setHighScoreSubmitted_1) (cl-defgeneric jm_setHighScoreSubmitted_1 (this p1)))
(cl-defmethod jm_setHighScoreSubmitted_1 ((this NullGameCanvasRunnable) l_highScoreSubmitted)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processGameOver_0) (cl-defgeneric jm_processGameOver_0 (this)))
(cl-defmethod jm_processGameOver_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isGameOver_0) (cl-defgeneric jm_isGameOver_0 (this)))
(cl-defmethod jm_isGameOver_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this NullGameCanvasRunnable) l_cmdListener)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getCurrentStateHashtable_0) (cl-defgeneric jm_getCurrentStateHashtable_0 (this)))
(cl-defmethod jm_getCurrentStateHashtable_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE)))))

    
(unless (fboundp 'jm_getLoadStateHashtable_0) (cl-defgeneric jm_getLoadStateHashtable_0 (this)))
(cl-defmethod jm_getLoadStateHashtable_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE)))))

    
(unless (fboundp 'jm_setLoadStateHashtable_1) (cl-defgeneric jm_setLoadStateHashtable_1 (this p1)))
(cl-defmethod jm_setLoadStateHashtable_1 ((this NullGameCanvasRunnable) l_hashtable)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_setGameState_1) (cl-defgeneric jm_setGameState_1 (this p1)))
(cl-defmethod jm_setGameState_1 ((this NullGameCanvasRunnable) l_gameState)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getGameState_0) (cl-defgeneric jm_getGameState_0 (this)))
(cl-defmethod jm_getGameState_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_gameStateFactory) 'f_NO_GAME_STATE)))))

    
(unless (fboundp 'jm_itemStateChanged_1) (cl-defgeneric jm_itemStateChanged_1 (this p1)))
(cl-defmethod jm_itemStateChanged_1 ((this NullGameCanvasRunnable) l_item)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this NullGameCanvasRunnable) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this NullGameCanvasRunnable) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this NullGameCanvasRunnable) l_isRunning)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setThread_1) (cl-defgeneric jm_setThread_1 (this p1)))
(cl-defmethod jm_setThread_1 ((this NullGameCanvasRunnable) l_thread)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this NullGameCanvasRunnable))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullGameCanvasRunnable" "GameCanvasRunnableInterface")


(JR.classPackage "NullGameCanvasRunnable" "org.allbinary.game.displayable.canvas")

