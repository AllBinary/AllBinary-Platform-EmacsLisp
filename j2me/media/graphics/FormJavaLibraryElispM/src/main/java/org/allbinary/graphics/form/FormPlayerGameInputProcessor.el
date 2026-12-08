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

(defclass FormPlayerGameInputProcessor (Processor)
  ((f_playerGameInputCompositeInterface :initform nil)))

    
(defun FormPlayerGameInputProcessor.jnew_1 (l_playerGameInputCompositeInterface)
  (let ((this (make-instance 'FormPlayerGameInputProcessor)))
    (FormPlayerGameInputProcessor.jinit_1 this l_playerGameInputCompositeInterface)
    this))

(defun FormPlayerGameInputProcessor.jinit_1 (this l_playerGameInputCompositeInterface)
  (JR.superInit "Processor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_playerGameInputCompositeInterface) l_playerGameInputCompositeInterface)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this FormPlayerGameInputProcessor))
  (let ()
    (cl-block jreturn
        (jm_update_0 (jm_getPlayerGameInput_0 (JR.lexicalField this 'f_playerGameInputCompositeInterface))))))
(JR.inheritStatics "FormPlayerGameInputProcessor" "Processor")


(JR.classPackage "FormPlayerGameInputProcessor" "org.allbinary.graphics.form")

