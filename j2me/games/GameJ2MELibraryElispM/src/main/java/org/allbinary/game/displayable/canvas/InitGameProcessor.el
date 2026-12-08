;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2026 AllBinary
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

(defclass InitGameProcessor (Processor)
  ((f_gameCanvas :initform nil)))

    
(defun InitGameProcessor.jnew_1 (l_gameCanvas)
  (let ((this (make-instance 'InitGameProcessor)))
    (InitGameProcessor.jinit_1 this l_gameCanvas)
    this))

(defun InitGameProcessor.jinit_1 (this l_gameCanvas)
  (JR.superInit "Processor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_gameCanvas) l_gameCanvas)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this InitGameProcessor))
  (let ()
    (cl-block jreturn
        (if (jm_isInGame_0 (ProgressCanvasFactory.jm_getInstance_0))
            (progn
            (jm_setProcessGameProcessorInit_0 (JR.lexicalField this 'f_gameCanvas)))))))
(JR.inheritStatics "InitGameProcessor" "Processor")


(JR.classPackage "InitGameProcessor" "org.allbinary.game.displayable.canvas")

