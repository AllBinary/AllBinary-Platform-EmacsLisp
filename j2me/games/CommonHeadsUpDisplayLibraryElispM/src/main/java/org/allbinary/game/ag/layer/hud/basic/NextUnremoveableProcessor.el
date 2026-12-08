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
;;;; package org.allbinary.game.ag.layer.hud.basic

(defclass NextUnremoveableProcessor (Processor)
  ((f_updateMeasurementProcessor :initform nil)))

    
(defun NextUnremoveableProcessor.jnew_1 (l_updateMeasurementProcessor)
  (let ((this (make-instance 'NextUnremoveableProcessor)))
    (NextUnremoveableProcessor.jinit_1 this l_updateMeasurementProcessor)
    this))

(defun NextUnremoveableProcessor.jinit_1 (this l_updateMeasurementProcessor)
  (JR.superInit "Processor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_updateMeasurementProcessor) l_updateMeasurementProcessor)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this NextUnremoveableProcessor))
  (let ()
    (cl-block jreturn
        (jm_setNextUnremoveableProcess_0 (JR.lexicalField this 'f_updateMeasurementProcessor)))))
(JR.inheritStatics "NextUnremoveableProcessor" "Processor")


(JR.classPackage "NextUnremoveableProcessor" "org.allbinary.game.ag.layer.hud.basic")

