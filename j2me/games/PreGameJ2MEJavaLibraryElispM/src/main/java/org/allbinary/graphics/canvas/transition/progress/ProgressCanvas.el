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
;;;; package org.allbinary.graphics.canvas.transition.progress

(defclass ProgressCanvas (RunnableCanvas)
  ((f_hasPainted :initform nil)
   (f_backgroundBasicColor :initform nil)
   (f_GAUGE_PAINTABLE :initform nil)
   (f_maxValue :initform 0.0)
   (f_gauge :initform nil)
   (f_TEXT :initform nil)
   (f_updateMyFontProcessor :initform nil)
   (f_myFontProcessor :initform nil)
   (f_allbinaryMidlet :initform nil)
   (f_value :initform 0.0)
   (f_text :initform nil)
   (f_background :initform nil)
   (f_paintable :initform nil)
   (f_inProgress :initform nil)
   (f_IN_GAME_PROCESSOR :initform nil)
   (f_inGameProcessor :initform nil)
   (f_progressEndListener :initform nil)
   (f_backgroundLabel :initform nil)
   (f_START_BACKGROUND :initform nil)
   (f_ADD_PORTION :initform nil)
   (f_ADD_EARLY_PORTION :initform nil)))

(JR.registerInterfaces (quote ProgressCanvas) (quote (PaintableInterface UpdateMyFontInterface )))

    
(defun ProgressCanvas.jnew_3 (l_title l_backgroundBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'ProgressCanvas)))
    (ProgressCanvas.jinit_3 this l_title l_backgroundBasicColor l_foregroundBasicColor)
    this))

(defun ProgressCanvas.jinit_3 (this l_title l_backgroundBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RunnableCanvas" 3 this (NullCommandListener.jstatic_NULL_COMMAND_LISTENER) (slot-value (CanvasStrings.jm_getInstance_0) 'f_EMPTY_CHILD_NAME_LIST) nil)
    
    
    (setf (slot-value this 'f_GAUGE_PAINTABLE) (ProgressPaintable.jnew_1 this))
    (setf (slot-value this 'f_maxValue) 100.0)
    
    (setf (slot-value this 'f_TEXT) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_LOADING))
    (setf (slot-value this 'f_updateMyFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
    (setf (slot-value this 'f_allbinaryMidlet) (AllBinaryMidlet.jm_getNullInstance_0))
    
    (setf (slot-value this 'f_text) (JR.lexicalField this 'f_TEXT))
    (setf (slot-value this 'f_background) t)
    (setf (slot-value this 'f_paintable) (JR.lexicalField this 'f_GAUGE_PAINTABLE))
    (setf (slot-value this 'f_inProgress) nil)
    (setf (slot-value this 'f_IN_GAME_PROCESSOR) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_canvas_transition_progress_ProgressCanvas_1))) (setf (slot-value janon 'f_pathFindingThreadPool) (PathFindingThreadPool.jm_getInstance_0)) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (let ((JR.anonymousSelf janonSelf)) 
  (let ()
    (cl-block jreturn
            (jm_runAPriorityTask_0 (JR.lexicalField this 'f_pathFindingThreadPool)))))))) (JR.superInit "Processor" 0 janon ) janon))
    (setf (slot-value this 'f_inGameProcessor) (Processor.jm_getInstance_0))
    (setf (slot-value this 'f_progressEndListener) (ProgressEndListener.jstatic_instance))
    (setf (slot-value this 'f_backgroundLabel) "Background AI Game Loading...")
    (setf (slot-value this 'f_START_BACKGROUND) "startBackground")
    (setf (slot-value this 'f_ADD_PORTION) "addPortion")
    (setf (slot-value this 'f_ADD_EARLY_PORTION) "addEarlyPortion") nil)
        (setf (JR.lexicalField this 'f_backgroundBasicColor) l_backgroundBasicColor)
        (setf (JR.lexicalField this 'f_gauge) (ABCustomGaugeItem.jnew_5 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (JR.i32 (JR.lexicalField this 'f_maxValue)) 0 l_backgroundBasicColor l_foregroundBasicColor))))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this ProgressCanvas) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (jm_setHeight_1 (JR.lexicalField this 'f_gauge) (JR.i32 (+ (jm_getHeight_0 l_font) 2)))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this ProgressCanvas) l_gameMidlet)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allbinaryMidlet) l_gameMidlet))))

    
(unless (fboundp 'jm_update_1) (cl-defgeneric jm_update_1 (this p1)))
(cl-defmethod jm_update_1 ((this ProgressCanvas) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this ProgressCanvas) l_cmdListener)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getMaxValue_0) (cl-defgeneric jm_getMaxValue_0 (this)))
(cl-defmethod jm_getMaxValue_0 ((this ProgressCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_maxValue)))))

    
(unless (fboundp 'jm_start_0) (cl-defgeneric jm_start_0 (this)))
(cl-defmethod jm_start_0 ((this ProgressCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_METHOD_NAME))
        (jm_setBackground_1 this t)
        (jm_setHeight_1 (JR.lexicalField this 'f_gauge) 30)
        (jm_setLabel_1 (JR.lexicalField this 'f_gauge) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PLEASE_WAIT))
        (jm_setText_1 this (JR.lexicalField this 'f_TEXT))
        (jm_setValue_1 this 0)
        (setf (JR.lexicalField this 'f_inGameProcessor) (Processor.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_paintable) (JR.lexicalField this 'f_GAUGE_PAINTABLE))
        (setf (JR.lexicalField this 'f_inProgress) t))))

    
(unless (fboundp 'jm_startBackground_1) (cl-defgeneric jm_startBackground_1 (this p1)))
(cl-defmethod jm_startBackground_1 ((this ProgressCanvas) l_background)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (JR.lexicalField this 'f_START_BACKGROUND))
        (jm_setBackground_1 this l_background)
        (setf (JR.lexicalField this 'f_myFontProcessor) (JR.lexicalField this 'f_updateMyFontProcessor))
        (jm_setLabel_1 (JR.lexicalField this 'f_gauge) (JR.lexicalField this 'f_backgroundLabel))
        (jm_setText_1 this (JR.lexicalField this 'f_TEXT))
        (jm_setValue_1 this 0)
        (setf (JR.lexicalField this 'f_inGameProcessor) (Processor.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_paintable) (JR.lexicalField this 'f_GAUGE_PAINTABLE)))))

    
(unless (fboundp 'jm_endActual_0) (cl-defgeneric jm_endActual_0 (this)))
(cl-defmethod jm_endActual_0 ((this ProgressCanvas))
  (let ()
    (cl-block jreturn
        (jm_commandAction_2 (JR.lexicalField this 'f_allbinaryMidlet) (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_SHOW_GAME_CANVAS) (NullCanvas.jstatic_NULL_CANVAS))
        (setf (JR.lexicalField this 'f_inProgress) nil)
        (jm_inGame_0 this))))

    
(unless (fboundp 'jm_inGame_0) (cl-defgeneric jm_inGame_0 (this)))
(cl-defmethod jm_inGame_0 ((this ProgressCanvas))
  (let ()
    (cl-block jreturn
        (jm_onEndEvent_0 (JR.lexicalField this 'f_progressEndListener))
        (setf (JR.lexicalField this 'f_inGameProcessor) (JR.lexicalField this 'f_IN_GAME_PROCESSOR)))))

    
(unless (fboundp 'jm_end_0) (cl-defgeneric jm_end_0 (this)))
(cl-defmethod jm_end_0 ((this ProgressCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_METHOD_NAME))
        (jm_setValue_1 (JR.lexicalField this 'f_gauge) (jm_getMaxValue_0 this))
        (jm_endActual_0 this)
        (setf (JR.lexicalField this 'f_paintable) (NullPaintable.jm_getInstance_0)))))

    
(unless (fboundp 'jm_endFromInitialLazyLoadingComplete_0) (cl-defgeneric jm_endFromInitialLazyLoadingComplete_0 (this)))
(cl-defmethod jm_endFromInitialLazyLoadingComplete_0 ((this ProgressCanvas))
  (let ()
    (cl-block jreturn
        (jm_onEndEvent_0 (JR.lexicalField this 'f_progressEndListener))
        (jm_setValue_1 (JR.lexicalField this 'f_gauge) (jm_getMaxValue_0 this))
        (setf (JR.lexicalField this 'f_inGameProcessor) (JR.lexicalField this 'f_IN_GAME_PROCESSOR)))))

    
(unless (fboundp 'jm_isInGame_0) (cl-defgeneric jm_isInGame_0 (this)))
(cl-defmethod jm_isInGame_0 ((this ProgressCanvas))
  (let ()
    (cl-block jreturn
        (if (eq (JR.lexicalField this 'f_inGameProcessor) (JR.lexicalField this 'f_IN_GAME_PROCESSOR))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_endIfPaintedSinceStart_0) (cl-defgeneric jm_endIfPaintedSinceStart_0 (this)))
(cl-defmethod jm_endIfPaintedSinceStart_0 ((this ProgressCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_addEarlyPortion_3) (cl-defgeneric jm_addEarlyPortion_3 (this p1 p2 p3)))
(cl-defmethod jm_addEarlyPortion_3 ((this ProgressCanvas) l_value l_text l_index)
  (let ()
    (cl-block jreturn
        (jm_setText_1 this (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_text) (JR.toString (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) l_index)))))
        (jm_setValue_1 (JR.lexicalField this 'f_gauge) (+ (jm_getValue_0 (JR.lexicalField this 'f_gauge)) (/ (jm_getMaxValue_0 this) (float l_value)))))))

    
(unless (fboundp 'jm_addPortion_3) (cl-defgeneric jm_addPortion_3 (this p1 p2 p3)))
(cl-defmethod jm_addPortion_3 ((this ProgressCanvas) l_value l_text l_index)
  (let ()
    (cl-block jreturn
        (jm_setText_1 this (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_text) (JR.toString (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) l_index)))))
        (PreLogUtil.jm_put_3 (JR.lexicalField this 'f_text) this (JR.lexicalField this 'f_ADD_PORTION))
        (jm_setValue_1 (JR.lexicalField this 'f_gauge) (+ (jm_getValue_0 (JR.lexicalField this 'f_gauge)) (/ (jm_getMaxValue_0 this) (float l_value)))))))

    
(unless (fboundp 'jm_addNormalPortion_2) (cl-defgeneric jm_addNormalPortion_2 (this p1 p2)))
(cl-defmethod jm_addNormalPortion_2 ((this ProgressCanvas) l_value l_text)
  (let ()
    (cl-block jreturn
        (if (not (eq (JR.lexicalField this 'f_text) l_text))
            (progn
            (PreLogUtil.jm_put_3 l_text this (JR.lexicalField this 'f_ADD_PORTION))))
        (jm_setText_1 this l_text)
        (jm_setValue_1 (JR.lexicalField this 'f_gauge) (+ (jm_getValue_0 (JR.lexicalField this 'f_gauge)) (/ (jm_getMaxValue_0 this) (float l_value)))))))

    
(unless (fboundp 'jm_setValue_1) (cl-defgeneric jm_setValue_1 (this p1)))
(cl-defmethod jm_setValue_1 ((this ProgressCanvas) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_value) (float l_value))
        (jm_setValue_1 (JR.lexicalField this 'f_gauge) (float l_value)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this ProgressCanvas) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_paintable) l_graphics))))

    
(unless (fboundp 'jm_paint2_1) (cl-defgeneric jm_paint2_1 (this p1)))
(cl-defmethod jm_paint2_1 ((this ProgressCanvas) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (jm_setColor_1 l_graphics (jm_intValue_0 (JR.lexicalField this 'f_backgroundBasicColor)))
        (jm_fillRect_4 l_graphics 0 0 (jm_getLastWidth_0 (JR.lexicalField this 'f_displayInfo)) (jm_getLastHeight_0 (JR.lexicalField this 'f_displayInfo)))
        (jm_paintXY_3 (JR.lexicalField this 'f_gauge) l_graphics 0 0)
        (setf (JR.lexicalField this 'f_hasPainted) t))))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this ProgressCanvas) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getValue_0) (cl-defgeneric jm_getValue_0 (this)))
(cl-defmethod jm_getValue_0 ((this ProgressCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_value)))))

    
(unless (fboundp 'jm_setText_1) (cl-defgeneric jm_setText_1 (this p1)))
(cl-defmethod jm_setText_1 ((this ProgressCanvas) l_text)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_text) l_text))))

    
(unless (fboundp 'jm_getText_0) (cl-defgeneric jm_getText_0 (this)))
(cl-defmethod jm_getText_0 ((this ProgressCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_text)))))

    
(unless (fboundp 'jm_setBackground_1) (cl-defgeneric jm_setBackground_1 (this p1)))
(cl-defmethod jm_setBackground_1 ((this ProgressCanvas) l_background)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_background) l_background))))

    
(unless (fboundp 'jm_isBackground_0) (cl-defgeneric jm_isBackground_0 (this)))
(cl-defmethod jm_isBackground_0 ((this ProgressCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_background)))))
(JR.inheritStatics "ProgressCanvas" "RunnableCanvas")
(JR.inheritStatics "ProgressCanvas" "PaintableInterface")
(JR.inheritStatics "ProgressCanvas" "UpdateMyFontInterface")


(JR.classPackage "ProgressCanvas" "org.allbinary.graphics.canvas.transition.progress")

(defclass JAnonymous_org_allbinary_graphics_canvas_transition_progress_ProgressCanvas_1 (Processor) ((jcallbacks :initform []) (f_pathFindingThreadPool :initform nil)))
(JR.defmethod jm_process_0 ((this JAnonymous_org_allbinary_graphics_canvas_transition_progress_ProgressCanvas_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

