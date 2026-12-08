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
;;;; package org.allbinary.graphics.form

(defclass TempHorizontalFormProcessor (Processor)
  ((f_scrollCurrentSelectionForm :initform nil)))

    
(defun TempHorizontalFormProcessor.jnew_1 (l_scrollCurrentSelectionForm)
  (let ((this (make-instance 'TempHorizontalFormProcessor)))
    (TempHorizontalFormProcessor.jinit_1 this l_scrollCurrentSelectionForm)
    this))

(defun TempHorizontalFormProcessor.jinit_1 (this l_scrollCurrentSelectionForm)
  (JR.superInit "Processor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scrollCurrentSelectionForm) l_scrollCurrentSelectionForm)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this TempHorizontalFormProcessor))
  (let ()
    (cl-block jreturn
        (jm_processTempHorizontalForm_0 (JR.lexicalField this 'f_scrollCurrentSelectionForm))
        (setf (slot-value (JR.lexicalField this 'f_scrollCurrentSelectionForm) 'f_processor) (Processor.jm_getInstance_0)))))
(JR.inheritStatics "TempHorizontalFormProcessor" "Processor")


(JR.classPackage "TempHorizontalFormProcessor" "org.allbinary.graphics.form")

