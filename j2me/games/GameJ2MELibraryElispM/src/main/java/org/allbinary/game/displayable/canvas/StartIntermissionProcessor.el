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

(defclass StartIntermissionProcessor (Processor)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_gameCanvas :initform nil)
   (f_WAIT :initform 0)))

    
(defun StartIntermissionProcessor.jnew_1 (l_gameCanvas)
  (let ((this (make-instance 'StartIntermissionProcessor)))
    (StartIntermissionProcessor.jinit_1 this l_gameCanvas)
    this))

(defun StartIntermissionProcessor.jinit_1 (this l_gameCanvas)
  (JR.superInit "Processor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    (setf (slot-value this 'f_WAIT) 5000)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameCanvas) l_gameCanvas)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this StartIntermissionProcessor))
  (let ()
    (cl-block jreturn
        (if (jm_isElapsedTNT_1 (jm_getTimeDelayHelper_0 (jm_getStartIntermissionInterface_0 (JR.lexicalField this 'f_gameCanvas))) (JR.lexicalField this 'f_WAIT))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Intermission End" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_PROCESS))
            (jm_setEnabled_1 (jm_getStartIntermissionInterface_0 (JR.lexicalField this 'f_gameCanvas)) nil))))))
(JR.inheritStatics "StartIntermissionProcessor" "Processor")


(JR.classPackage "StartIntermissionProcessor" "org.allbinary.game.displayable.canvas")

