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
;;;; package org.allbinary.input.automation.actions.script.condition.processors.input

(defclass MouseInputAutomationProcessor (JObject)
  ())

    
(defun MouseInputAutomationProcessor.jnew_0 ()
  (let ((this (make-instance 'MouseInputAutomationProcessor)))
    (MouseInputAutomationProcessor.jinit_0 this)
    this))

(defun MouseInputAutomationProcessor.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun MouseInputAutomationProcessor.jm_process_1 (l_mouseActionScriptInputInterface)
  (let (l_logUtil l_commonStrings l_inputRobotInterface)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (jm_putF_3 l_logUtil (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Start - Processing Mouse Input at: ") (JR.toString (jm_getPoint_0 l_mouseActionScriptInputInterface))) " clicks: ") (jm_getButtonClicks_0 l_mouseActionScriptInputInterface))) "MouseInputAutomationProcessor" (slot-value l_commonStrings 'f_PROCESS))
        (setf l_inputRobotInterface (jm_getInputRobotInterface_0 l_mouseActionScriptInputInterface))
        (if (and (/= (slot-value (jm_getPoint_0 l_mouseActionScriptInputInterface) 'f_x) (JR.i32 (- 1))) (/= (slot-value (jm_getPoint_0 l_mouseActionScriptInputInterface) 'f_y) (JR.i32 (- 1))))
            (progn
            (jm_mouseMove_1 l_inputRobotInterface (jm_getPoint_0 l_mouseActionScriptInputInterface))))
        (Thread.jm_sleep_1 (jm_getTime_0 l_mouseActionScriptInputInterface))
        (if (/= (jm_getButtonClicks_0 l_mouseActionScriptInputInterface) 0)
            (progn
            (jm_mousePress_1 l_inputRobotInterface (jm_getButtonClicks_0 l_mouseActionScriptInputInterface))
            (Thread.jm_sleep_1 (jm_getTime_0 l_mouseActionScriptInputInterface))
            (jm_mouseRelease_1 l_inputRobotInterface (jm_getButtonClicks_0 l_mouseActionScriptInputInterface))))
        (Thread.jm_sleep_1 (jm_getTime_0 l_mouseActionScriptInputInterface)))))


(JR.classPackage "MouseInputAutomationProcessor" "org.allbinary.input.automation.actions.script.condition.processors.input")

