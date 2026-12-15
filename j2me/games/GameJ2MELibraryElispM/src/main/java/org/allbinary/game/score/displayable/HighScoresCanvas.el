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
;;;; package org.allbinary.game.score.displayable

(defclass HighScoresCanvas (GameCommandCanvas)
  ((f_paintable :initform nil)
   (f_highScoreCommandsFactory :initform nil)
   (f_waitPaintable :initform nil)
   (f_highScoresPaintable :initform nil)
   (f_highScoresFactoryInterface :initform nil)
   (f_colorFillPaintable :initform nil)
   (f_highScoresHelper :initform nil)
   (f_gameInfo :initform nil)
   (f_highScoresCanvasInputProcessor :initform nil)
   (f_currentCommand :initform nil)
   (f_hasPainted :initform nil)))

(JR.registerInterfaces (quote HighScoresCanvas) (quote (HighScoresResultsListener )))

(defvar HighScoresCanvas.jcell_NAME :jnone)
(defun HighScoresCanvas.jstatic_NAME ()
  (when (eq HighScoresCanvas.jcell_NAME :jnone) (setq HighScoresCanvas.jcell_NAME nil) (setq HighScoresCanvas.jcell_NAME "HighScoresCanvas"))
  HighScoresCanvas.jcell_NAME)
(defun HighScoresCanvas.jset_NAME (value) (setq HighScoresCanvas.jcell_NAME value))
(gv-define-simple-setter HighScoresCanvas.jstatic_NAME HighScoresCanvas.jset_NAME)

    
(defun HighScoresCanvas.jnew_6 (l_commandListener l_allBinaryGameLayerManager l_gameInfo l_paintable l_highScoresFactoryInterface l_highScoresCanvasInputProcessorFactoryInterface)
  (let ((this (make-instance 'HighScoresCanvas)))
    (HighScoresCanvas.jinit_6 this l_commandListener l_allBinaryGameLayerManager l_gameInfo l_paintable l_highScoresFactoryInterface l_highScoresCanvasInputProcessorFactoryInterface)
    this))

(defun HighScoresCanvas.jinit_6 (this l_commandListener l_allBinaryGameLayerManager l_gameInfo l_paintable l_highScoresFactoryInterface l_highScoresCanvasInputProcessorFactoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "GameCommandCanvas" 4 this l_commandListener (HighScoresCanvas.jstatic_NAME) (jm_getBackgroundBasicColor_0 l_allBinaryGameLayerManager) (jm_getForegroundBasicColor_0 l_allBinaryGameLayerManager))
    (setf (slot-value this 'f_paintable) (NullPaintable.jm_getInstance_0))
    (setf (slot-value this 'f_highScoreCommandsFactory) (HighScoreCommandsFactory.jm_getInstance_0))
    (setf (slot-value this 'f_waitPaintable) (SimpleTextPaintable.jnew_2 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PLEASE_WAIT_FOR_SERVER) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))
    
    
    
    (setf (slot-value this 'f_highScoresHelper) (HighScoresHelperBase.jnew_0))
    
    
    (setf (slot-value this 'f_currentCommand) (aref (slot-value (JR.lexicalField this 'f_highScoreCommandsFactory) 'f_HIGH_SCORE_COMMANDS) 0))
    (setf (slot-value this 'f_hasPainted) nil) nil)
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_highScoresPaintable) l_paintable)
        (setf (JR.lexicalField this 'f_highScoresFactoryInterface) l_highScoresFactoryInterface)
        (setf (JR.lexicalField this 'f_highScoresCanvasInputProcessor) (jm_getInstance_1 l_highScoresCanvasInputProcessorFactoryInterface this))
        (setf (JR.lexicalField this 'f_gameInfo) l_gameInfo)
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_waitPaintable) (jm_getForegroundBasicColor_0 l_allBinaryGameLayerManager))
        (jm_setBasicColorP_1 (jm_getHighScoresPaintable_0 this) (jm_getForegroundBasicColor_0 l_allBinaryGameLayerManager))
        (setf (JR.lexicalField this 'f_colorFillPaintable) (jm_getInstance_2 (ColorFillPaintableFactory.jm_getInstance_0) (jm_getBackgroundBasicColor_0 l_allBinaryGameLayerManager) nil))
        (if (= (length (jm_getHighScoresArray_0 (JR.lexicalField this 'f_highScoresHelper))) (length (slot-value (NoHighScoresFactory.jm_getInstance_0) 'f_NO_HIGH_SCORES)))
            (progn
            (jm_setPaintable_1 this (JR.lexicalField this 'f_waitPaintable)))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Show HighScores that are already loaded" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
            (jm_updateCommand_1 this (JR.lexicalField this 'f_currentCommand))
            (jm_setPaintable_1 this (jm_getHighScoresPaintable_0 this))))
        (jm_runTask_1 (SecondaryThreadPool.jm_getInstance_0) (HighScoreRunnable.jnew_1 this))))
  this)

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this HighScoresCanvas) l_cmdListener)
  (let ()
    (cl-block jreturn
        (jm_removeAllCommands_0 this)
        (jm_addCommand_1 this (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_CLOSE_AND_SHOW_GAME_CANVAS))
        (jm_setCommandListener_1 this l_cmdListener))))

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this HighScoresCanvas))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote GameCommandCanvas) (function jm_open_0) this)
        (jm_open_0 (JR.lexicalField this 'f_highScoresCanvasInputProcessor)))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this HighScoresCanvas))
  (let ()
    (cl-block jreturn
        (JR.superCall (quote GameCommandCanvas) (function jm_close_0) this)
        (jm_close_0 (JR.lexicalField this 'f_highScoresCanvasInputProcessor)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this HighScoresCanvas) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_colorFillPaintable) l_graphics)
        (jm_paint_1 (JR.lexicalField this 'f_paintable) l_graphics)
        (if (not (eq (JR.lexicalField this 'f_waitPaintable) (JR.lexicalField this 'f_paintable)))
            (progn
            (jm_paint_1 (JR.lexicalField this 'f_highScoresCanvasInputProcessor) l_graphics)))
        (JR.superCall (quote GameCommandCanvas) (function jm_paint_1) this l_graphics)
        (setf (JR.lexicalField this 'f_hasPainted) t)))))

    
(unless (fboundp 'jm_executeUpdate_0) (cl-defgeneric jm_executeUpdate_0 (this)))
(cl-defmethod jm_executeUpdate_0 ((this HighScoresCanvas))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_fetchHighScores_2 (JR.lexicalField this 'f_highScoresFactoryInterface) (jm_getGameInfo_0 this) this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getHighScoresPaintable_0) (cl-defgeneric jm_getHighScoresPaintable_0 (this)))
(cl-defmethod jm_getHighScoresPaintable_0 ((this HighScoresCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_highScoresPaintable)))))

    
(unless (fboundp 'jm_setHighScoresArray_1) (cl-defgeneric jm_setHighScoresArray_1 (this p1)))
(cl-defmethod jm_setHighScoresArray_1 ((this HighScoresCanvas) l_highScoresArray)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null l_highScoresArray))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START)) (length l_highScoresArray))) this "setHighScoresArray"))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "setHighScoresArray")))
            (jm_setHighScoresArray_1 (JR.lexicalField this 'f_highScoresHelper) l_highScoresArray)
            (jm_updateCommand_1 this (JR.lexicalField this 'f_currentCommand))
            (jm_setPaintable_1 this (jm_getHighScoresPaintable_0 this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateCommand_1) (cl-defgeneric jm_updateCommand_1 (this p1)))
(cl-defmethod jm_updateCommand_1 ((this HighScoresCanvas) l_command)
  (let (l_gameCommandsFactory l_index l_nextIndex l_highScoresArray)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START)) (jm_toString_1 (JR.lexicalField this 'f_stringUtil) l_command))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_UPDATE))
        (setf l_gameCommandsFactory (GameCommandsFactory.jm_getInstance_0))
        (if (jm_isHighScoreCommand_1 (JR.lexicalField this 'f_highScoreCommandsFactory) l_command)
            (progn
            (setf l_index (jm_getIndex_1 (JR.lexicalField this 'f_highScoreCommandsFactory) l_command))
            (setf l_nextIndex (JR.i32 (+ l_index 1)))
            (setf l_highScoresArray (jm_getHighScoresArray_0 (JR.lexicalField this 'f_highScoresHelper)))
            (if (>= l_nextIndex (length l_highScoresArray))
                (progn
                (setf l_nextIndex 0)))
            (if (> (length l_highScoresArray) 0)
                (progn
                (jm_setHighScores_1 (jm_getHighScoresPaintable_0 this) (aref l_highScoresArray l_index)))
                (progn
                (jm_setHighScores_1 (jm_getHighScoresPaintable_0 this) (NullHighScoresSingletonFactory.jm_getInstance_0))))
            (if (/= l_index l_nextIndex)
                (progn
                (jm_removeAllCommands_0 this)
                (jm_addCommand_1 this (slot-value l_gameCommandsFactory 'f_CLOSE_AND_SHOW_GAME_CANVAS))
                (jm_addCommand_1 this (aref (slot-value (JR.lexicalField this 'f_highScoreCommandsFactory) 'f_HIGH_SCORE_COMMANDS) l_nextIndex))))))
        (setf (JR.lexicalField this 'f_currentCommand) l_command)
        (jm_close_0 this)
        (JR.superCall (quote GameCommandCanvas) (function jm_initMenu_0) this)
        (jm_open_0 this)
        (jm_onChangeRepaint_1 (JR.lexicalField this 'f_repaintBehavior) this))))

    
(unless (fboundp 'jm_getGameInfo_0) (cl-defgeneric jm_getGameInfo_0 (this)))
(cl-defmethod jm_getGameInfo_0 ((this HighScoresCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameInfo)))))

    
(unless (fboundp 'jm_setPaintable_1) (cl-defgeneric jm_setPaintable_1 (this p1)))
(cl-defmethod jm_setPaintable_1 ((this HighScoresCanvas) l_paintable)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_paintable) l_paintable)
        (jm_onChangeRepaint_1 (JR.lexicalField this 'f_repaintBehavior) this))))
(JR.inheritStatics "HighScoresCanvas" "GameCommandCanvas")
(JR.inheritStatics "HighScoresCanvas" "HighScoresResultsListener")


(JR.classPackage "HighScoresCanvas" "org.allbinary.game.score.displayable")

