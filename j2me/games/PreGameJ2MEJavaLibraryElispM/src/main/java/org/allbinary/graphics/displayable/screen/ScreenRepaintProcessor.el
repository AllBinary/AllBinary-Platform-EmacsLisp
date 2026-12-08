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
;;;; package org.allbinary.graphics.displayable.screen

(defclass ScreenRepaintProcessor (Processor)
  ((f_displayable :initform nil)))

    
(defun ScreenRepaintProcessor.jnew_1 (l_displayable)
  (let ((this (make-instance 'ScreenRepaintProcessor)))
    (ScreenRepaintProcessor.jinit_1 this l_displayable)
    this))

(defun ScreenRepaintProcessor.jinit_1 (this l_displayable)
  (JR.superInit "Processor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_displayable) l_displayable)))
  this)

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this ScreenRepaintProcessor))
  (let ()
    (cl-block jreturn
        (ScreenRepaintUtil.jm_repaint_1 (JR.lexicalField this 'f_displayable)))))
(JR.inheritStatics "ScreenRepaintProcessor" "Processor")


(JR.classPackage "ScreenRepaintProcessor" "org.allbinary.graphics.displayable.screen")

