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
;;;; package org.allbinary.logic.system.os.windows

(defclass WindowsOS (GenericOperatingSystem)
  ())

    
(defun WindowsOS.jnew_0 ()
  (let ((this (make-instance 'WindowsOS)))
    (WindowsOS.jinit_0 this)
    this))

(defun WindowsOS.jinit_0 (this)
  (JR.superInit "GenericOperatingSystem" 0 this)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scalable) t)))
  this)

    
(unless (fboundp 'jm_isAutoHide_0) (cl-defgeneric jm_isAutoHide_0 (this)))
(cl-defmethod jm_isAutoHide_0 ((this WindowsOS))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))
(JR.inheritStatics "WindowsOS" "GenericOperatingSystem")


(JR.classPackage "WindowsOS" "org.allbinary.logic.system.os.windows")

