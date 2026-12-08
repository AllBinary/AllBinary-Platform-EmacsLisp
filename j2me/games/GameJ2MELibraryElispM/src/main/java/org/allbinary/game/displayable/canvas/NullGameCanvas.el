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

(defclass NullGameCanvas (AllBinaryGameCanvas)
  ((f_runningNull :initform nil)))

(defvar NullGameCanvas.jcell_instance :jnone)
(defun NullGameCanvas.jstatic_instance ()
  (when (eq NullGameCanvas.jcell_instance :jnone) (setq NullGameCanvas.jcell_instance nil) (setq NullGameCanvas.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  NullGameCanvas.jcell_instance)
(defun NullGameCanvas.jset_instance (value) (setq NullGameCanvas.jcell_instance value))
(gv-define-simple-setter NullGameCanvas.jstatic_instance NullGameCanvas.jset_instance)

(defvar NullGameCanvas.jcell_NO_GAME :jnone)
(defun NullGameCanvas.jstatic_NO_GAME ()
  (when (eq NullGameCanvas.jcell_NO_GAME :jnone) (setq NullGameCanvas.jcell_NO_GAME nil) (setq NullGameCanvas.jcell_NO_GAME "No Background Game"))
  NullGameCanvas.jcell_NO_GAME)
(defun NullGameCanvas.jset_NO_GAME (value) (setq NullGameCanvas.jcell_NO_GAME value))
(gv-define-simple-setter NullGameCanvas.jstatic_NO_GAME NullGameCanvas.jset_NO_GAME)

(defvar NullGameCanvas.jcell_TYPE :jnone)
(defun NullGameCanvas.jstatic_TYPE ()
  (when (eq NullGameCanvas.jcell_TYPE :jnone) (setq NullGameCanvas.jcell_TYPE 0) (setq NullGameCanvas.jcell_TYPE 1))
  NullGameCanvas.jcell_TYPE)
(defun NullGameCanvas.jset_TYPE (value) (setq NullGameCanvas.jcell_TYPE value))
(gv-define-simple-setter NullGameCanvas.jstatic_TYPE NullGameCanvas.jset_TYPE)

    
(defun NullGameCanvas.jm_createNull_0 ()
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (NullGameCanvas.jnew_1 (AllBinaryGameLayerManager.jm_getNullInstance_0)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (LogUtil.jm_getInstance_0) (slot-value (CommonStrings.jm_getInstance_0) 'f_EXCEPTION) "NullGameCanvas" (slot-value (CommonStrings.jm_getInstance_0) 'f_GET_INSTANCE) l_e)
            (JR.throw (JR.newException "RuntimeException")))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun NullGameCanvas.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (NullGameCanvas.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (NullGameCanvas.jstatic_instance) (NullGameCanvas.jm_createNull_0))))
        (cl-return-from jreturn (NullGameCanvas.jstatic_instance)))))

    
(defun NullGameCanvas.jm_createCanvas_1 (l_gameLayerManager)
  (let (l_nullGameCanvas)
    (cl-block jreturn
        (setf l_nullGameCanvas (NullGameCanvas.jnew_1 l_gameLayerManager))
        (jm_setInitialized_1 l_nullGameCanvas t)
        (jm_setTitle_1 l_nullGameCanvas (NullGameCanvas.jstatic_NO_GAME))
        (cl-return-from jreturn l_nullGameCanvas))))

    
(defun NullGameCanvas.jnew_1 (l_gameLayerManager)
  (let ((this (make-instance 'NullGameCanvas)))
    (NullGameCanvas.jinit_1 this l_gameLayerManager)
    this))

(defun NullGameCanvas.jinit_1 (this l_gameLayerManager)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryGameCanvas" 5 this (NullCommandListener.jstatic_NULL_COMMAND_LISTENER) l_gameLayerManager (NoHighScoresFactory.jm_getInstance_0) (BasicBuildGameInitializerFactory.jstatic_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY) nil)
    (setf (slot-value this 'f_runningNull) t) nil)
        (JR.superCall (quote AllBinaryGameCanvas) (function jm_setWait_1) this 1200)))
  this)

    
(unless (fboundp 'jm_isGameOver_0) (cl-defgeneric jm_isGameOver_0 (this)))
(cl-defmethod jm_isGameOver_0 ((this NullGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setRunning_1) (cl-defgeneric jm_setRunning_1 (this p1)))
(cl-defmethod jm_setRunning_1 ((this NullGameCanvas) l_running)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_runningNull) l_running))))

    
(unless (fboundp 'jm_isRunning_0) (cl-defgeneric jm_isRunning_0 (this)))
(cl-defmethod jm_isRunning_0 ((this NullGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_runningNull)))))

    
(unless (fboundp 'jm_pause_0) (cl-defgeneric jm_pause_0 (this)))
(cl-defmethod jm_pause_0 ((this NullGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_setPaused_1 this t))))

    
(unless (fboundp 'jm_unPause_0) (cl-defgeneric jm_unPause_0 (this)))
(cl-defmethod jm_unPause_0 ((this NullGameCanvas))
  (let ()
    (cl-block jreturn
        (jm_setPaused_1 this nil))))

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this NullGameCanvas) l_cmdListener)
  (let ()
    (cl-block jreturn
        (jm_removeAllCommands_0 this)
        (jm_setCommandListener_1 this l_cmdListener))))

    
(unless (fboundp 'jm_buildGameInit_1) (cl-defgeneric jm_buildGameInit_1 (this p1)))
(cl-defmethod jm_buildGameInit_1 ((this NullGameCanvas) l_isProgress)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_draw_1) (cl-defgeneric jm_draw_1 (this p1)))
(cl-defmethod jm_draw_1 ((this NullGameCanvas) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this NullGameCanvas))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this NullGameCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullGameCanvas.jstatic_TYPE)))))
(JR.inheritStatics "NullGameCanvas" "AllBinaryGameCanvas")


(JR.classPackage "NullGameCanvas" "org.allbinary.game.displayable.canvas")

