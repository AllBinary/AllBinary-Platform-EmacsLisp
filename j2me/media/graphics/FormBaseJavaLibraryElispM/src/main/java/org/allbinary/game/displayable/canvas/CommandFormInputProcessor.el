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

;In general allow scrolling of the menu and selection the center item
(defclass CommandFormInputProcessor (BasicMenuInputProcessor)
  ((f_MOTION_GESTURE_SOURCE_ID :initform 0)
   (f_CLICK_DELAY :initform 0)
   (f_clickTimeHelper :initform nil)
   (f_DOUBLE_CLICK_DELAY :initform 0)
   (f_doubleClickTimeHelper :initform nil)
   (f_isSingleKeyProcessing :initform nil)
   (f_form :initform nil)
   (f_hasPressed :initform nil)
   (f_PROCESS_COMMAND :initform nil)
   (f_NAME_LABEL :initform nil)))

    
(defun CommandFormInputProcessor.jnew_4 (l_gameKeyEventList l_playerInputId l_gameCanvas l_form)
  (let ((this (make-instance 'CommandFormInputProcessor)))
    (CommandFormInputProcessor.jinit_4 this l_gameKeyEventList l_playerInputId l_gameCanvas l_form)
    this))

(defun CommandFormInputProcessor.jinit_4 (this l_gameKeyEventList l_playerInputId l_gameCanvas l_form)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "BasicMenuInputProcessor" 3 this l_gameKeyEventList l_playerInputId l_gameCanvas)
    (setf (slot-value this 'f_MOTION_GESTURE_SOURCE_ID) (slot-value (GameKeyEventFactory.jm_getInstance_0) 'f_MOTION_GESTURE_SOURCE_ID))
    (setf (slot-value this 'f_CLICK_DELAY) 150)
    (setf (slot-value this 'f_clickTimeHelper) (TimeDelayHelper.jnew_1 (JR.lexicalField this 'f_CLICK_DELAY)))
    (setf (slot-value this 'f_DOUBLE_CLICK_DELAY) 1200)
    (setf (slot-value this 'f_doubleClickTimeHelper) (TimeDelayHelper.jnew_1 (JR.lexicalField this 'f_DOUBLE_CLICK_DELAY)))
    (setf (slot-value this 'f_isSingleKeyProcessing) (jm_isSingleKeyProcessing_0 (InputFeatureFactory.jm_getInstance_0)))
    
    (setf (slot-value this 'f_hasPressed) nil)
    (setf (slot-value this 'f_PROCESS_COMMAND) "processCommand")
    (setf (slot-value this 'f_NAME_LABEL) " ScrollSelectionForm: ") nil)
        (setf (JR.lexicalField this 'f_form) l_form)))
  this)

    
(unless (fboundp 'jm_processInput_1) (cl-defgeneric jm_processInput_1 (this p1)))
(cl-defmethod jm_processInput_1 ((this CommandFormInputProcessor) l_key)
  (let ()
    (cl-block jreturn
        (if (or (or (or (= l_key (Canvas.jstatic_LEFT)) (= l_key (Canvas.jstatic_RIGHT))) (= l_key (Canvas.jstatic_UP))) (= l_key (Canvas.jstatic_DOWN)))
            (progn
            (jm_add_1 (PrimaryPlayerQueueFactory.jm_getInstance_0) (SelectSound.jm_getInstance_0))
            (jm_processInputKey_1 (JR.lexicalField this 'f_form) l_key)
            (cl-return-from jreturn 1))
            (if (= l_key (Canvas.jstatic_FIRE))
            (progn
            (jm_add_1 (PrimaryPlayerQueueFactory.jm_getInstance_0) (SelectSound.jm_getInstance_0))
            (cl-return-from jreturn (jm_processCommand_0 this)))))
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_processCommand_0) (cl-defgeneric jm_processCommand_0 (this)))
(cl-defmethod jm_processCommand_0 ((this CommandFormInputProcessor))
  (let (l_commandCurrentSelectionForm l_command l_features l_openGLFeatureFactory)
    (cl-block jreturn
        (setf l_commandCurrentSelectionForm (JR.lexicalField this 'f_form))
        (setf l_command (jm_getSelectedCommand_0 l_commandCurrentSelectionForm))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_command) this (JR.lexicalField this 'f_PROCESS_COMMAND))
        (setf l_features (Features.jm_getInstance_0))
        (setf l_openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (if (and (and (SWTUtil.jstatic_isSWT) (jm_isFeature_1 l_features (slot-value l_openGLFeatureFactory 'f_OPENGL))) (not (eq l_command (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_EXIT_COMMAND))))
            (progn
            (jm_run_0 (CommandRunnable.jnew_2 this l_command)))
            (progn
            (jm_runTask_1 (PrimaryThreadPool.jm_getInstance_0) (CommandRunnable.jnew_2 this l_command))))
        (if (eq l_command (slot-value (GameCommandsFactory.jm_getInstance_0) 'f_QUIT_COMMAND))
            (progn
            (cl-return-from jreturn (JR.i32 (- 1))))
            (progn
            (cl-return-from jreturn 1))))))

    
(unless (fboundp 'jm_processInputList_0) (cl-defgeneric jm_processInputList_0 (this)))
(cl-defmethod jm_processInputList_0 ((this CommandFormInputProcessor))
  (let (l_motionInputsIndex l_list l_size l_key l_gameKeyEvent l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_motionInputsIndex (jm_processMotionInputs_0 this))
            (setf l_list (jm_getGameKeyEventList_0 this))
            (setf l_size (jm_size_0 l_list))
            (setf l_key 0)
            (setf l_gameKeyEvent nil)
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_gameKeyEvent (aref (slot-value l_list 'f_objectArray) l_index))
                (setf l_key (jm_getKey_0 l_gameKeyEvent))
                (if (/= (jm_getSourceId_0 l_gameKeyEvent) (JR.lexicalField this 'f_MOTION_GESTURE_SOURCE_ID))
                    (progn
                    (if (= (jm_processInput_1 this l_key) 1)
                        (progn
                        (cl-return-from jbreak))))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_clear_0 this)
            (if (or (> l_size 0) (>= l_motionInputsIndex 0))
                (progn
                (cl-return-from jreturn 1))
                (progn
                (cl-return-from jreturn (JR.i32 (- 1)))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_PROCESS_INPUT) l_e)
            (cl-return-from jreturn (JR.i32 (- 1))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_processMotionInputs_0) (cl-defgeneric jm_processMotionInputs_0 (this)))
(cl-defmethod jm_processMotionInputs_0 ((this CommandFormInputProcessor))
  (let (l_lastIndex l_motionGestureEvent)
    (cl-block jreturn
        (setf l_lastIndex (JR.i32 (- (jm_size_0 (JR.lexicalField this 'f_motionGestureEventList)) 1)))
        (if (>= l_lastIndex 0)
            (progn
            (setf l_motionGestureEvent (aref (slot-value (JR.lexicalField this 'f_motionGestureEventList) 'f_objectArray) l_lastIndex))
            (jm_processMotionInput_1 this l_motionGestureEvent)))
        (jm_clear_0 (JR.lexicalField this 'f_motionGestureEventList))
        (cl-return-from jreturn l_lastIndex))))

    
(unless (fboundp 'jm_processMotionInput_1) (cl-defgeneric jm_processMotionInput_1 (this p1)))
(cl-defmethod jm_processMotionInput_1 ((this CommandFormInputProcessor) l_motionGestureEvent)
  (let (l_touchMotionGestureFactory l_motionGestureInput l_point l_index)
    (cl-block jreturn
        (setf l_touchMotionGestureFactory (TouchMotionGestureFactory.jm_getInstance_0))
        (setf l_motionGestureInput (jm_getMotionGesture_0 l_motionGestureEvent))
        (if (eq l_motionGestureInput (slot-value l_touchMotionGestureFactory 'f_RELEASED))
            (progn
            (setf l_point (jm_getCurrentPoint_0 l_motionGestureEvent))
            (if (jm_isInForm_1 (JR.lexicalField this 'f_form) l_point)
                (progn
                (setf l_index (jm_getSelectedIndexForPoint_1 (JR.lexicalField this 'f_form) l_point))
                (if (/= l_index (JR.i32 (- 1)))
                    (progn
                    (jm_add_1 (PrimaryPlayerQueueFactory.jm_getInstance_0) (SelectSound.jm_getInstance_0))
                    (if (= l_index (jm_getSelectedIndex_0 (JR.lexicalField this 'f_form)))
                        (progn
                        (if (jm_isTimeTNT_0 (JR.lexicalField this 'f_clickTimeHelper))
                            (progn
                            (jm_processCommand_0 this))))
                        (progn
                        (jm_setSelectedIndex_1 (JR.lexicalField this 'f_form) l_index))))
                    (progn
                    nil))))
            (if (JR.lexicalField this 'f_hasPressed)
                (progn
                (if (not (jm_isTimeTNT_0 (JR.lexicalField this 'f_doubleClickTimeHelper)))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Double Press" this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_PROCESS_MOTION_INPUT))
                    (jm_processCommand_0 this)))
                (setf (slot-value (JR.lexicalField this 'f_doubleClickTimeHelper) 'f_delay) (JR.lexicalField this 'f_DOUBLE_CLICK_DELAY))
                (jm_setStartTimeTNT_0 (JR.lexicalField this 'f_doubleClickTimeHelper))))
            (setf (JR.lexicalField this 'f_hasPressed) nil))
            (if (eq l_motionGestureInput (slot-value l_touchMotionGestureFactory 'f_PRESSED))
            (progn
            (setf (slot-value (JR.lexicalField this 'f_doubleClickTimeHelper) 'f_delay) 0)
            (setf (JR.lexicalField this 'f_hasPressed) t)))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this CommandFormInputProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) (JR.superCall (quote BasicMenuInputProcessor) (function jm_toString_0) this)) (JR.lexicalField this 'f_NAME_LABEL)) (jm_toString_0 (JR.lexicalField this 'f_form))))))))
(JR.inheritStatics "CommandFormInputProcessor" "BasicMenuInputProcessor")


(JR.classPackage "CommandFormInputProcessor" "org.allbinary.game.displayable.canvas")

