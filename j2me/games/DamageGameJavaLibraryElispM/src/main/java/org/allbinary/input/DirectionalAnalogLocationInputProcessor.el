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
;;;; package org.allbinary.input

(defclass DirectionalAnalogLocationInputProcessor (AnalogLocationInputProcessor)
  ((f_logUtil :initform nil)
   (f_inputProcessorArray :initform nil)
   (f_gameKeyFactory :initform nil)
   (f_leftGameKeyEvent :initform nil)
   (f_rightGameKeyEvent :initform nil)
   (f_upGameKeyEvent :initform nil)
   (f_downGameKeyEvent :initform nil)
   (f_leftTriggerGameKeyEvent :initform nil)
   (f_rightTriggerGameKeyEvent :initform nil)))

(JR.registerInterfaces (quote DirectionalAnalogLocationInputProcessor) (quote (GameKeyEventSourceInterface )))

    
(defun DirectionalAnalogLocationInputProcessor.jnew_1 (l_inputProcessorArray)
  (let ((this (make-instance 'DirectionalAnalogLocationInputProcessor)))
    (DirectionalAnalogLocationInputProcessor.jinit_1 this l_inputProcessorArray)
    this))

(defun DirectionalAnalogLocationInputProcessor.jinit_1 (this l_inputProcessorArray)
  (JR.superInit "AnalogLocationInputProcessor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_gameKeyFactory) (GameKeyFactory.jm_getInstance_0))
    (setf (slot-value this 'f_leftGameKeyEvent) (GameKeyEvent.jstatic_NONE))
    (setf (slot-value this 'f_rightGameKeyEvent) (GameKeyEvent.jstatic_NONE))
    (setf (slot-value this 'f_upGameKeyEvent) (GameKeyEvent.jstatic_NONE))
    (setf (slot-value this 'f_downGameKeyEvent) (GameKeyEvent.jstatic_NONE))
    (setf (slot-value this 'f_leftTriggerGameKeyEvent) (GameKeyEvent.jstatic_NONE))
    (setf (slot-value this 'f_rightTriggerGameKeyEvent) (GameKeyEvent.jstatic_NONE))
  (let (l_commonStrings)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputProcessorArray) l_inputProcessorArray)
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_leftGameKeyEvent) (jm_getInstanceForInput_2 (GameKeyEventFactory.jm_getInstance_0) this (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_LEFT)))
            (setf (JR.lexicalField this 'f_rightGameKeyEvent) (jm_getInstanceForInput_2 (GameKeyEventFactory.jm_getInstance_0) this (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_RIGHT)))
            (setf (JR.lexicalField this 'f_upGameKeyEvent) (jm_getInstanceForInput_2 (GameKeyEventFactory.jm_getInstance_0) this (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_UP)))
            (setf (JR.lexicalField this 'f_downGameKeyEvent) (jm_getInstanceForInput_2 (GameKeyEventFactory.jm_getInstance_0) this (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_DOWN)))
            (setf (JR.lexicalField this 'f_leftTriggerGameKeyEvent) (jm_getInstanceForInput_2 (GameKeyEventFactory.jm_getInstance_0) this (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM0)))
            (setf (JR.lexicalField this 'f_rightTriggerGameKeyEvent) (jm_getInstanceForInput_2 (GameKeyEventFactory.jm_getInstance_0) this (slot-value (JR.lexicalField this 'f_gameKeyFactory) 'f_KEY_NUM5)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_process_2) (cl-defgeneric jm_process_2 (this p1 p2)))
(cl-defmethod jm_process_2 ((this DirectionalAnalogLocationInputProcessor) l_allbinaryLayerManager l_analogLocationInput)
  (if (or (and l_allbinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allbinaryLayerManager 'AllBinaryLayerManager))) (and l_analogLocationInput (with-no-warnings (cl-next-method-p)) (cl-find-class 'AnalogLocationInput) (not (JR.instanceOf l_analogLocationInput 'AnalogLocationInput)))) (cl-call-next-method)
  (let (l_customGPoint l_x l_y l_leftTrigger l_rightTrigger l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_customGPoint nil)
            (setf l_customGPoint (jm_getCustomGPoint_0 l_analogLocationInput))
            (setf l_x (jm_getX_0 l_customGPoint))
            (setf l_y (jm_getY_0 l_customGPoint))
            (setf l_leftTrigger (jm_getLeftTrigger_0 l_analogLocationInput))
            (setf l_rightTrigger (jm_getRightTrigger_0 l_analogLocationInput))
            (if (< l_x 0)
                (progn
                (jm_processAnalog_3 (aref (JR.lexicalField this 'f_inputProcessorArray) (jm_getKey_0 (JR.lexicalField this 'f_leftGameKeyEvent))) l_allbinaryLayerManager (JR.lexicalField this 'f_leftGameKeyEvent) l_x))
                (if (> l_x 0)
                (progn
                (jm_processAnalog_3 (aref (JR.lexicalField this 'f_inputProcessorArray) (jm_getKey_0 (JR.lexicalField this 'f_rightGameKeyEvent))) l_allbinaryLayerManager (JR.lexicalField this 'f_rightGameKeyEvent) l_x))))
            (if (< l_y 0)
                (progn
                (jm_processAnalog_3 (aref (JR.lexicalField this 'f_inputProcessorArray) (jm_getKey_0 (JR.lexicalField this 'f_downGameKeyEvent))) l_allbinaryLayerManager (JR.lexicalField this 'f_downGameKeyEvent) l_y))
                (if (> l_y 0)
                (progn
                (jm_processAnalog_3 (aref (JR.lexicalField this 'f_inputProcessorArray) (jm_getKey_0 (JR.lexicalField this 'f_upGameKeyEvent))) l_allbinaryLayerManager (JR.lexicalField this 'f_upGameKeyEvent) l_y))))
            (if (> l_leftTrigger 0)
                (progn
                (jm_processAnalog_3 (aref (JR.lexicalField this 'f_inputProcessorArray) (jm_getKey_0 (JR.lexicalField this 'f_leftTriggerGameKeyEvent))) l_allbinaryLayerManager (JR.lexicalField this 'f_leftTriggerGameKeyEvent) l_leftTrigger)))
            (if (> l_rightTrigger 0)
                (progn
                (jm_processAnalog_3 (aref (JR.lexicalField this 'f_inputProcessorArray) (jm_getKey_0 (JR.lexicalField this 'f_rightTriggerGameKeyEvent))) l_allbinaryLayerManager (JR.lexicalField this 'f_rightTriggerGameKeyEvent) l_rightTrigger)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Unable to process analog input" this (slot-value l_commonStrings 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))

    
(unless (fboundp 'jm_getSourceId_0) (cl-defgeneric jm_getSourceId_0 (this)))
(cl-defmethod jm_getSourceId_0 ((this DirectionalAnalogLocationInputProcessor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))
(JR.inheritStatics "DirectionalAnalogLocationInputProcessor" "AnalogLocationInputProcessor")
(JR.inheritStatics "DirectionalAnalogLocationInputProcessor" "GameKeyEventSourceInterface")


(JR.classPackage "DirectionalAnalogLocationInputProcessor" "org.allbinary.input")

